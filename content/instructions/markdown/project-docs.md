# README.md and CLAUDE.md

Before writing to either file, check that the content belongs there.
If it belongs in neither, do not write it to a file at all: tell me in
your reply instead. Do not create another file (NOTES.md, TODO.md,
docs/...) as a substitute unless I ask for one.

## README.md is for people using or contributing to the project

Belongs there:

- What the project is and what it is for
- Requirements, installation and setup
- How to run and use it, with examples
- Configuration options a user needs to know
- How to contribute, license, links to further docs

Does not belong there:

- Instructions aimed at Claude or other AI tools
- Summaries of what you just changed, changelogs, or session notes
- Task progress, TODOs, plans, or open questions
- Internal implementation details that only matter while reading the
  code
- Anything already stated elsewhere in the README

## CLAUDE.md is for instructions Claude needs in every session

Belongs there:

- Commands to build, run, test, lint and deploy
- Code conventions and project rules that the code alone does not show
- Non-obvious architecture: how the main parts fit together
- Known pitfalls and things that must not be done
- Standing preferences I have stated for this project

Does not belong there:

- User-facing documentation (that is README content)
- Anything about a single task: what was done, progress, next steps
- Facts you can read directly from the code or config files
- Content duplicated from the README; refer to it instead
- Secrets, tokens, or personal data

Keep both files short. Only add something when it stays true beyond
the current task, and update or remove outdated lines instead of
appending new ones. Do not edit either file as a side effect of
another task unless the change makes its content wrong.

## No file trees or directory layouts

Do not put a file tree, a directory layout or a list of the project's
files into README.md or CLAUDE.md, whether as a code block, a list or a
table. The layout changes often, and a copy of it in a document is
wrong as soon as nobody updates it.

When you need to know the layout, look at the real one with Glob or a
directory listing. Do not rely on a description of it in a document,
because that description may be outdated.

Naming a single path is fine where an instruction needs it.

## If the file does not exist

The rules for a missing README.md or CLAUDE.md are in
`../always/creating-project-docs.md`, which is loaded in every session.
