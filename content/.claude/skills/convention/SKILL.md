---
name: convention
description: >-
  Capture a project convention. Interviews the user until the rule is
  exact, writes it to .claude/conventions/<name>.md and imports it from
  the project's CLAUDE.md. Use when the user runs /convention, or after
  the user agreed to capture a convention you flagged.
argument-hint: "[what the convention is about]"
---

# Capture a convention

Starting point given by the user: $ARGUMENTS

If no starting point is given and the conversation does not show which
convention is meant, ask what the convention is about before anything
else.

A convention is a rule for how things are done in this project. It
holds beyond the current task. Conventions are stored per project,
never at user level. The project root is the root of the git
repository, or the working directory when there is none.

## 1. Check what exists

- Look at the files in `.claude/conventions/` and at the project's
  `CLAUDE.md`. If the convention is already written down there, say so
  and ask whether to change the existing text instead of adding a
  second one.
- If the convention is about something visible in the project, look at
  one or two places where it applies, so that your questions are about
  the real code and not about guesses.

## 2. Interview me

Ask with the AskUserQuestion tool until you can write down all of
these without guessing:

- The rule itself, exact enough that two people would apply it the
  same way
- Where it applies: which files, directories, languages or situations
- Exceptions, and what to do in them
- The reason for it, in one sentence

Rules for the interview:

- Do not ask what I already said or what the project already answers
- One decision per question, with concrete options taken from the
  project where possible
- Ask a follow-up only after the answer it depends on
- Bring up edge cases you can think of where the rule would be
  unclear, and ask how each should be handled
- Stop when no open point would change the text

## 3. Confirm the text

Choose a short kebab-case name that says what the convention is about,
such as `test-file-names`. Show me the path and the complete text of
the file in your reply, then ask with AskUserQuestion whether to save
it as shown. If I want changes, apply them and show the text again.
Write nothing before I confirm.

## 4. Write the file

Write `.claude/conventions/<name>.md` in the project root:

- One convention per file, with one level 1 heading that names it
- The rule first, as a direct instruction
- Then where it applies and the exceptions, if there are any
- The reason as a sentence that starts with "Why:"
- A short example of right and wrong only where the rule is hard to
  apply without one
- Nothing about how or when the convention was captured

Keep it as short as the rule allows, and follow the Markdown rules
that apply in this project.

## 5. Import it from CLAUDE.md

Use the project's `CLAUDE.md` in the project root, or
`.claude/CLAUDE.md` if the project keeps it there. If the project has
neither, ask with AskUserQuestion whether to create `CLAUDE.md` in the
project root for the import. If I say no, keep the convention file and
tell me that it is not loaded in any session until something imports
it.

In that file:

- Add a section `## Conventions` at the end if there is none yet
- Add one import line per convention to that section, sorted by name
- The line is `@` followed by the path relative to the `CLAUDE.md`
  that contains it: `@.claude/conventions/<name>.md` in a `CLAUDE.md`
  in the project root, `@conventions/<name>.md` in `.claude/CLAUDE.md`
- Do not put the line in backticks or in a code block, because an
  import is ignored there

## 6. Report

Tell me the path of the convention file and the import line you added.
Mention that the import is loaded from the next session on. Do not
commit unless I ask.
