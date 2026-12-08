# Claude Code setup repository

This repository holds my personal Claude Code setup and the two scripts
that install it at user level or into a project. `README.md` describes
the install commands.

## The content directory is the product

- Everything under `content/` is the payload you edit here. It is not a
  set of instructions for the current session, even though Claude Code
  loads `content/CLAUDE.md` on its own once you read a file in that
  directory.
- Nothing outside `content/` is installed. This file and `README.md`
  are only about working on this repository.
- Do not change `content/.claude/settings.json`.

## Structure of the content directory

- `content/CLAUDE.md` is a short entry point and holds no rules itself.
- `content/instructions/always/` holds the rules that apply in every
  session, one topic per file. `content/CLAUDE.md` pulls each of them in
  with an `@path` import, because imports are loaded at launch and
  cannot be skipped. Use imports for nothing else.
- `content/instructions/<topic>.md` holds rules for certain work only.
  `content/CLAUDE.md` lists each of them in a pointer table: "when you
  are about to do X, read file Y first". The path stands in backticks
  as a plain path, so the file is read only when it is relevant. An `@`
  in front of it would turn it into an import.
- Nesting: a topic file may end with a pointer table of its own that
  points at more specific files in a folder of the same name, the way
  `instructions/markdown.md` points at
  `instructions/markdown/project-docs.md`.
- `content/.claude/skills/<name>/SKILL.md` holds a skill, which I run
  as `/<name>`. An instruction file refers to a skill by its name,
  never by its path, because the relative path from `instructions/` to
  the skill differs between a user level and a project install.
- `content/.claude/agents/<name>.md` holds a subagent. An agent that
  needs an MCP server declares it in its own `mcpServers` frontmatter,
  so that it works after an install without further setup.
- Every path inside `content/` is relative to the file that contains
  it, because the files are installed in different locations.
  `content/CLAUDE.md` states this rule and must keep stating it.
- Every Markdown file follows `content/instructions/markdown.md`.
- When you move a rule between files, keep its wording and change only
  headings and cross references.

## Adding an instruction file

1. Decide whether the rule applies in every session (`always/`) or only
   to certain work (a topic file, or a more specific file below an
   existing topic).
1. Create the file with one topic and one level 1 heading.
1. Add its pointer in the parent file, with a path relative to that
   parent: an import line in `content/CLAUDE.md` for a file in
   `always/`, a table row in `content/CLAUDE.md` for a new topic file,
   or a table row in `<topic>.md` for a file in `<topic>/`.

The install scripts build their file list from `content/` at run time,
so they need no change for a new file.

## Install scripts

`install.sh` and `install.ps1` must behave identically: same prompt,
same target paths, same conflict check, same messages and exit codes.
Make every change in both and test both against temporary directories,
never against the real home directory:

```bash
tmp=$(mktemp -d)
printf '%s\n' "$tmp/project" | bash install.sh
printf '%s\n' "$tmp/project" | bash install.sh
rm "$tmp/project/instructions/git.md"
printf 'x\n' >> "$tmp/project/CLAUDE.md"
printf '%s\n' "$tmp/project" | bash install.sh
printf '\n' | HOME="$tmp/home" bash install.sh
```

```powershell
$tmp = Join-Path $env:TEMP 'claude-setup-test'
"$tmp\project" | powershell -NoProfile -File install.ps1
"$tmp\project" | powershell -NoProfile -File install.ps1
Remove-Item "$tmp\project\instructions\git.md"
Add-Content "$tmp\project\CLAUDE.md" 'x'
"$tmp\project" | powershell -NoProfile -File install.ps1
$env:USERPROFILE = "$tmp\home"
'' | powershell -NoProfile -File install.ps1
```

Expected in both: the first run installs every file under `content/`,
the second run reports every file as unchanged and installs nothing,
the third run lists only the changed `CLAUDE.md` as a conflict, exits
with code 1 and does not restore the removed `git.md`, and the last
run fills `home/.claude/` with `settings.json` directly inside it. Run the PowerShell lines in a
separate shell, because they change `USERPROFILE` for that shell.
