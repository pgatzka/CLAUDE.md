# Claude Code setup

My personal instructions and settings for Claude Code, with scripts
that install the same setup on a new machine (user level) or into a
single project.

## Install

Run the script for your system from the repository root. Nothing
outside `content/` is copied to a target.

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
  files go into `~/.claude/`: `CLAUDE.md`, `instructions/`,
  `skills/`, `agents/` and `settings.json`.
- Enter a project path to install into that project. `content/` is
  mirrored into it: `CLAUDE.md`, `instructions/`, `.claude/skills/`,
  `.claude/agents/` and `.claude/settings.json`. A leading `~` is
  expanded and missing directories are created.

The script never overwrites anything. A file that already exists and
is equal to the one to install is left as it is and reported as
unchanged. If an existing file differs, the script lists all conflicts,
copies nothing and exits with code 1. Move or delete the listed files,
then run it again.

## Capture conventions

With the setup installed, a project convention is captured in two
ways:

- Run `/convention` followed by a rough description, for example
  `/convention test files sit next to the code they test`. Claude Code
  asks questions until the rule is exact and shows the text before it
  saves anything.
- Claude Code offers to capture a convention after a task when you
  corrected it, stated a standing rule, or decided between options.

Each convention is saved as `.claude/conventions/<name>.md` in the
project and imported by the project's `CLAUDE.md`, so it is loaded in
every session in that project.

## Add or change instructions

Edit the files under `content/` and run the installer again for each
target. Because existing files are never overwritten, remove the
installed copies of the files you changed from the target first.

A new instruction file also needs a pointer in its parent file:

- A rule for every session goes into `content/instructions/always/` and
  gets an import line in `content/CLAUDE.md`.
- A rule for certain work goes into `content/instructions/` and gets a
  row in the table in `content/CLAUDE.md`, or in the table of the topic
  file it belongs to.

The scripts pick up new files on their own.
