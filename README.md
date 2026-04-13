# DMTools Jira + Codex starter

This repository contains a minimal starter setup for working with Jira through `dmtools` and delegating ticket analysis to the local `codex` CLI.

## What is included

- `dmtools.env.example` - template for Jira credentials
- `agents/jira_codex_comment.json` - safe Jira agent that reads a ticket and posts a comment-ready summary
- `agents/jira_codex_plan.json` - Jira agent that prepares an implementation plan using the local workspace
- `agents/prompts/` - reusable prompts for Codex
- `scripts/run-codex-agent.sh` - wrapper that executes `codex exec` and writes `output/response.md`

## Quick start

1. Create a local secret file:

```bash
cp dmtools.env.example dmtools.env
```

2. Fill in your Jira values in `dmtools.env`.

3. Verify Jira connectivity:

```bash
source ~/.zshrc
dmtools jira_get_ticket PROJ-123
```

4. Run a safe comment agent for one ticket:

```bash
~/.dmtools/bin/dmtools run agents/jira_codex_comment.json --inputTicketId PROJ-123
```

5. Run a planning agent against one ticket:

```bash
~/.dmtools/bin/dmtools run agents/jira_codex_plan.json --inputTicketId PROJ-123
```

## Notes

- Real secrets belong only in `dmtools.env`, not in git.
- The project workspace is currently empty, so the planning agent will mostly produce a gap analysis until application code is added.
- The wrapper expects the local `codex` CLI to be installed, which is already true on this machine.

