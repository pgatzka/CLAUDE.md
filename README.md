# Claude Code setup

My personal instructions and settings for Claude Code, with scripts
that install the same setup on a new machine (user level) or into a
single project.

## Layout

```text
content/                  everything that gets installed
  CLAUDE.md               entry point that Claude Code loads
  instructions/always/    rules for every session
  instructions/           rules for certain work, read on demand
  .claude/settings.json   Claude Code settings
install.sh                installer for macOS and Linux
install.ps1               installer for Windows
CLAUDE.md                 how Claude works on this repository
```

Nothing outside `content/` is copied to a target.

## Install

Run the script for your system from the repository root.

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

macOS and Linux:

```bash
bash install.sh
```

The script asks for a target path:

- Press Enter without typing anything to install at user level. The
  files go into `~/.claude/`: `CLAUDE.md`, `instructions/` and
  `settings.json`.
- Enter a project path to install into that project. `content/` is
  mirrored into it: `CLAUDE.md`, `instructions/` and
  `.claude/settings.json`. A leading `~` is expanded and missing
  directories are created.

The script never overwrites anything. If one of the files it would
write already exists, it lists all conflicts, copies nothing and exits
with code 1. Move or delete the listed files, then run it again.

## Add or change instructions

Edit the files under `content/` and run the installer again for each
target. Because existing files are never overwritten, remove the
installed copies from the target first.

A new instruction file also needs a pointer in its parent file:

- A rule for every session goes into `content/instructions/always/` and
  gets an import line in `content/CLAUDE.md`.
- A rule for certain work goes into `content/instructions/` and gets a
  row in the table in `content/CLAUDE.md`, or in the table of the topic
  file it belongs to.

The scripts pick up new files on their own.
