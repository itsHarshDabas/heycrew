# HeyCrew build plan

30 December 2026 · Harsh Dabas

## What we’re building

HeyCrew is your AI dev squad in your pocket, running on your own machine. You chat with a crew of agents from your phone, a Lead plans the work, you approve it, and the crew does it on your PC.

| Part | What it is | State |
| --- | --- | --- |
| HeyCrew app | Flutter app: chat, plan and approval cards, log | New |
| HeyCrew hub | Serverpod server with Postgres, on Serverpod Cloud | New |
| HeyCrew Gateway | Add-on for [HeyAgent](https://github.com/itsHarshDabas/HeyAgent) that connects your PC to the hub | New |
| HeyAgent | Runs the agents on your PC | Exists, **not changed or refactored** |

Hackathon: [Beyond the Backend, a Serverpod challenge](https://docs.google.com/document/d/1e9gZhUhP08RsFYHw8xUclW23U7jfpGX9sv0ngjVhPh4/edit). Deadline **4 January 2027, 11:59 PM IST**. Finalists are announced on 5 January.

- Deployment on Serverpod Cloud with a live URL is compulsory.
- Joining the [Serverpod Discord](https://serverpod.dev/to/beyondthebackend-discord) is compulsory.
- Submit: project name and short description, problem statement, solution overview, technologies (how Serverpod is used), live URL, GitHub repo URL.
- Judged on innovation, problem solving, technical implementation, execution and real-world value.
- The rules say nothing about existing projects. Ask on Discord, and say up front that HeyAgent and HeyRemote already existed; the app, hub and gateway are the new work.

## How it works

Your phone never talks to your PC directly: both sides connect out to the hub, so no port opens at home.

```mermaid
flowchart TB
    APP["HeyCrew app (Flutter)<br/>Chat, plan and approval cards, log"]:::new
    HUB["HeyCrew hub (Serverpod Cloud + Postgres)<br/>Login and pairing, live stream, approvals<br/>Audit log, demo crew for judges"]:::new
    subgraph PC["Your PC"]
        GW["HeyCrew Gateway (add-on)<br/>Allowed commands only, plan gate, forwards events"]:::new
        HA["HeyAgent (unchanged)<br/>Runs agents, team messages, approvals"]
        CREW["The crew takes turns in your project folder<br/>Lead Engineer, Reviewer, then Designer and more"]
    end
    APP <-->|chat and approvals| HUB
    GW -->|"connects out, no open ports"| HUB
    GW <-->|"local control channel, token stays here"| HA
    HA --> CREW
    classDef new stroke:#3b82f6,stroke-width:3px
```

Blue outline = new to build.

1. You type an idea in the app. The hub saves it and passes it to the gateway.
2. The gateway sets the crew to read-only and sends the idea to the Lead, which replies with a plan.
3. The app shows the plan with **Approve**, **Change** and **No**. No answer means no.
4. On approve, the gateway switches the crew to ask-for-approval and tells the Lead to go, naming the teammates.
5. The Lead hands work over with `@name:` messages. A risky tool call raises HeyAgent’s own approval, which shows up on the phone.
6. Every message, step and approval streams to the hub and is saved as the log.

### What HeyAgent already gives us

Checked in its code on 30 December. HeyAgent has no plugin loader, so the gateway is a separate program that attaches from outside, the way HeyRemote does.

| Need | Already there |
| --- | --- |
| A way in | Local control channel: JSON lines on 127.0.0.1, token in `control.json` (`control.py`) |
| Live feed | Events: `transcript`, `activity`, `team_message`, `approval`, `approval_result`, `state`, `error` |
| Control | Commands: `text`, `stop`, `approval_decide`, `set_permission`, `set_model`, `models`, `snapshot` |
| Roles | Per-agent config: `type`, `prompt`, `model`, `permission`, `workdir` |
| Teamwork | `team.py`: only the agent you talk to can message others, 6 messages and 20 minutes per request by default |

### Gateway rules

- Forward only an allowed list of commands. Never `approval_request` or `shutdown`, and never set approve-all.
- Skip events marked `replay`, or the log gets duplicates.
- Don’t send `text` while an approval is open: HeyAgent reads it as the answer to that approval.
- HeyAgent runs one agent turn at a time, so the crew works in turns, not in parallel.
- The HeyAgent token never leaves the PC. A pairing code links the gateway to your account.
- This is **not** end-to-end encrypted: the hub can read the chat and the commands. Don’t claim otherwise.

## The crew

Each role is one agent section in HeyAgent’s `config.toml`, so a role costs configuration, not code.

| Role | Job | Brain | Permission |
| --- | --- | --- | --- |
| Lead Engineer | Plans, hands out work, talks to you | Claude, strongest model | Read-only while planning, then ask |
| Reviewer | Reads the changes | A different model from the builders | Read-only |
| Designer | Look, copy, UI review | Your pick | Ask |
| Backend Dev | Server and data | Claude mid or Codex | Ask |
| Frontend Dev | Screens | Claude mid or Codex | Ask |
| Tester | Runs tests | Cheap or local, via OpenCode | Ask |
| Security | Checks risky changes | Claude, strongest model | Read-only |
| Scout | Reads the codebase and reports | Cheap or local | Read-only |

Build Lead and Reviewer first, then Designer. The Lead wakes only 2 or 3 roles per task to save usage.

```toml
[agents.lead]
type = "claude-code"
label = "Lead"
wake_words = ["lead"]
workdir = "~/projects/demo"
permission = "read-only"
prompt = "You are the Lead Engineer of HeyCrew. Plan first. After approval, hand work to teammates and report back. Work on a new git branch. Keep replies short and plain."
```

A role’s `prompt` replaces HeyAgent’s voice-call instructions, so it also has to say how to reply. From the phone you change a role’s model and permission. Its instructions are edited on the PC for now.

## Scope

Must is frozen: nothing new goes into it before 4 January.

**Must**

- App: crew list with a model picker, chat with live steps, plan card, approval cards, log.
- Hub: login and pairing, live streaming, tasks and approvals, audit log, a fake demo crew so judges can try it, deployed on Serverpod Cloud.
- Gateway: attaches to HeyAgent, relays events and allowed commands, holds the plan gate.
- Crew: Lead and Reviewer working end to end.

**Stretch**

- Designer and more roles.
- A local or OpenCode brain.
- Voice replies from the phone.

**Later**

- Creating and editing roles from the phone.
- Agents working in parallel, each in its own git worktree.
- Cortex Council style voting.
- End-to-end encryption.
- Hosted cloud crews. Don’t call this one “Duet”, that is Anthropic’s product name.

## Plan to 4 January

Deploy an empty app first, then push one message from phone to PC and back before building anything else.

| Day | Goal | Done when |
| --- | --- | --- |
| Wed 30 Dec | Sleep. Join Discord. Serverpod project running. pyaptamer #673 PR. | The server starts locally |
| Thu 31 Dec | Hello world on Serverpod Cloud. Phone → hub → gateway → phone with a fake agent. | A message makes the round trip through the live URL |
| Fri 1 Jan | Gateway attaches to real HeyAgent. Live chat, plan card, approvals. | You approve a command from your phone |
| Sat 2 Jan | Lead and Reviewer end to end. Audit log. Demo mode. | One real task goes from idea to reviewed change |
| Sun 3 Jan | Feature freeze. Fix and redeploy. Projexa problem statement (30 to 45 min). | No new features after this |
| Mon 4 Jan | Demo, README, submit. | Submitted by evening, not at 11:58 |
| Tue 5 Jan | Send Projexa. | Sent |

ntia #537 happens only at a good stopping point, otherwise after 5 January.

## Open decisions and how to work

Four calls are still Harsh’s.

- **Gateway language.** Recommended: Dart, so it uses Serverpod’s generated client and counts as Serverpod use. The other option is Python, like HeyRemote, which means writing the hub protocol by hand.
- **Approval timeout.** HeyAgent’s default is 90 seconds, short for a phone. Suggested: `approval_timeout = 300` under `[general]`.
- **Three screen sketches:** crew chat, approval card, log.
- **Look and accent colour.**

How Claude should work on this:

- Harsh owns the workflow and design. Claude does the heavy lifting: Dart, Serverpod, deployment.
- Explain each core piece short and simple, so Harsh understands it well enough to present it.
- Never change or refactor HeyAgent.
- One new repo, `HeyCrew`: app, server, client and gateway. Reuse ideas from [HeyRemote](https://github.com/itsHarshDabas/HeyRemote), not its code.
- SVG icons and a favicon, no emojis or stock icons.
- Commit as Harsh, with no co-author trailers and no session links.

Starting points: [Serverpod quickstart](https://serverpod.dev/to/beyondthebackend-quickstart) and [Serverpod Cloud console](https://serverpod.dev/to/beyondthebackend-console).
