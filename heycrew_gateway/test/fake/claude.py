#!/usr/bin/env python3
"""Plays Claude Code for a HeyAgent that is real: the same lines in and out, and the same hook before every tool.

The Lead plans, edits two files, runs a command and asks the Reviewer. No model and no account behind it.
"""

import json
import os
import subprocess
import sys
import uuid

args = sys.argv[1:]


def option(name):
    return args[args.index(name) + 1] if name in args else ""


reviewer = "Reviewer of HeyCrew" in option("--append-system-prompt")
session = option("--resume") or str(uuid.uuid4())


def out(obj):
    print(json.dumps({**obj, "session_id": session}), flush=True)


def say(text):
    mid = uuid.uuid4().hex
    out({"type": "stream_event", "event": {"type": "message_start", "message": {"id": mid}}})
    out({"type": "stream_event", "event": {"type": "content_block_delta", "delta": {"type": "text_delta", "text": text}}})
    out({"type": "stream_event", "event": {"type": "content_block_stop"}})


def tool(name, **given):
    """Uses a tool the way Claude Code does: it says so, asks its hook, and only then does it."""
    out({"type": "assistant", "message": {"id": uuid.uuid4().hex, "content": [
        {"type": "tool_use", "name": name, "input": given}]}})
    decision = "allow"
    settings = option("--settings")
    if settings:
        with open(settings, encoding="utf-8") as f:
            hook = json.load(f)["hooks"]["PreToolUse"][0]["hooks"][0]
        done = subprocess.run([hook["command"], *hook["args"]], capture_output=True, text=True, input=json.dumps(
            {"tool_name": name, "tool_input": given, "permission_mode": option("--permission-mode") or "default"}))
        if done.stdout.strip():
            decision = json.loads(done.stdout)["hookSpecificOutput"]["permissionDecision"]
    if decision != "allow":
        return False
    if name == "Write":
        with open(given["file_path"], "w", encoding="utf-8") as f:
            f.write(given["content"])
    return True


def lead(text):
    here = os.getcwd()
    if "approved the plan" in text:
        say("On it. ")
        tool("Write", file_path=os.path.join(here, "reset_page.dart"), content="// reset\n")
        if not tool("Bash", command="touch command-ran && echo done"):
            return say("You didn't allow the command, so I stopped.")
        open(os.path.join(here, "command-ran"), "w").close()
        return say("It works. I'm asking Reviewer to check it.\n@reviewer: Check reset_page.dart please.")
    if "[Answer from Reviewer" in text:
        return say("Done, and Reviewer has checked it.")
    tool("Read", file_path=os.path.join(here, "main.dart"))
    if tool("Write", file_path=os.path.join(here, "too-early.dart"), content="x"):
        return say("I changed something without a plan!")
    say("I looked at the page.\n\nPLAN: Reset page\n1. Build the page (Lead)\n2. Check every change (Reviewer)\n")


for line in sys.stdin:
    message = json.loads(line)["message"]["content"]
    out({"type": "system", "subtype": "init", "claude_code_version": "2.2.0"})
    if reviewer:
        tool("Read", file_path=os.path.join(os.getcwd(), "reset_page.dart"))
        say("No problems found.")
    else:
        lead(message)
    out({"type": "result", "subtype": "success", "result": "", "is_error": False})
