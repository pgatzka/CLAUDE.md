# Capturing conventions

A convention is a rule for how things are done in the current project
that holds beyond the current task. Conventions are kept in
`.claude/conventions/` in the project root, one file each, and the
project's `CLAUDE.md` imports them. I capture one with `/convention`.

Watch for conventions yourself as well. Flag one when I:

- Correct how you did something, in a way that would apply again
- State a standing rule in passing, with words like "always", "never",
  "we usually" or "from now on"
- Decide between options in a way that would settle the same choice
  the next time

Do not flag:

- Something that only matters for the current task
- A pattern you merely notice in the code without me saying anything
  about it
- Something already written in the project's `CLAUDE.md` or in
  `.claude/conventions/`

When you flag one:

- Finish the task I asked for first. Do not interrupt it.
- Then ask with the AskUserQuestion tool whether to capture it. State
  the convention in one sentence as you understood it, and ask about
  each convention separately.
- If I say yes, use the `convention` skill and pass it what you
  already know.
- If I say no, do not ask again for that convention in this session.

Never write a convention file without my yes.
