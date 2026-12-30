# HeyCrew

A dev team that works on your own PC. Send an idea from your phone, approve the plan, watch it get built.

![The first screen, a plan that waits for your yes, a command that asks first, and a finished task](docs/phone.png)

Coding agents are good at building things, but you have to sit next to them: they stop at every question, or they run without asking anybody. HeyCrew puts the questions on your phone. The Lead plans, you say yes, the crew builds and the Reviewer checks. Nothing changes before you approve a plan, every command asks first, and no answer means no.

**Try it:** open the live page and tap "Try it". It plays a demo crew, without an account or a PC. Nothing in the demo runs for real.

## How it works

```mermaid
flowchart LR
    APP["App (Flutter)<br/>phone or browser"] <--> HUB["Hub (Serverpod + Postgres)<br/>accounts, live updates, questions, log"]
    subgraph PC["Your PC"]
        GW["Gateway (Dart)<br/>holds the rules"] <--> HA["HeyAgent<br/>runs the agents"]
    end
    GW -->|connects out, no open ports| HUB
```

1. You send an idea. The gateway puts the whole crew in read-only mode and gives the idea to the Lead.
2. The Lead reads the project and answers with a plan. You approve it, change it or say no.
3. After a yes, edits inside the project go ahead. Every command comes to your phone, with 4 minutes to answer.
4. The Lead asks the Reviewer to check the work. Then everybody is read-only again.

Every message, step, question and answer is in the log, with the time.

### What Serverpod does

| Part | Used for |
| --- | --- |
| Streaming endpoints | The live chat on the phone, and the line to the PC in both directions |
| Models with sealed classes | The same typed messages in the app, the hub and the gateway |
| Message channels | Passing news from a PC to every phone that is looking |
| Postgres with migrations | Accounts, PCs, tasks, questions and the log |
| Sign-in | A code by email, and guests for the demo |
| Future calls | Removing old demo visitors every day |
| Web server | The download page and the app in the browser |

## Get your own crew

You need [HeyAgent](https://github.com/itsHarshDabas/HeyAgent) on your PC, with Claude Code signed in.

1. Get the app for Android from the [newest release](https://github.com/itsHarshDabas/heycrew/releases/latest), or use it in the browser.
2. Download the gateway for your system from the same page and unpack it.
3. `heycrew setup --folder path/to/your/project` adds the Lead and the Reviewer to HeyAgent. It shows what it adds and asks first.
4. Run `heyagent start`, then `heycrew start --hub <address of the hub>`. Type the code it shows into the app.

## What it can and can't see

- The PC connects out to the hub, so nothing at home is opened up. HeyAgent's own key never leaves the PC.
- The hub can read your messages, plans and commands. It is **not** end-to-end encrypted. If that matters to you, [run the hub yourself](deploy/README.md).
- Your code and your Claude sign-in stay on the PC. The hub sees file names, commands and what the crew writes to you.
- "Approve everything" isn't possible from the phone, on purpose.

## Work on it

You need Flutter 3.44.4 and `dart install serverpod_cli@4.2.0`. The database starts by itself.

```sh
flutter pub get
cd heycrew_server && serverpod run flutter_build && dart run bin/main.dart --apply-migrations
```

Then open http://localhost:8082. Sign-in codes are printed in the terminal.

| Tests | Command |
| --- | --- |
| Hub | `cd heycrew_server && dart test` |
| App | `cd heycrew_flutter && flutter test` |
| Gateway | `cd heycrew_gateway && dart test` |
| Phone to HeyAgent and back | See the top of `heycrew_gateway/test/end_to_end_test.dart` |

## Put it online

- **Serverpod Cloud:** `cd heycrew_server && serverpod cloud launch`. The steps to deploy from GitHub are at the top of [deploy.yml](.github/workflows/deploy.yml).
- **Your own server:** [deploy/README.md](deploy/README.md), with Docker.
- **App and gateway:** set the repository variable `HEYCREW_HUB` to the address of the hub, then run the Release workflow.

## What was there before

HeyAgent existed already and wasn't changed for this. The app, the hub and the gateway were made for the "Beyond the Backend" hackathon, starting on 30 December 2026.
