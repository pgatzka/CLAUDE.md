# Markdown

Every Markdown file you write or edit must follow the standard
conventions (CommonMark syntax, markdownlint default rules). If the
project has its own markdownlint or formatter config, that config wins.

- Exactly one level 1 heading per file, as the first line
- Heading levels increase by one at a time; never skip a level
- Use `#` headings, not bold text or underlines, to mark a section
- No trailing punctuation in headings, and no two sibling headings
  with the same text
- One blank line before and after every heading, list, code block and
  table; never more than one blank line in a row
- Use `-` for unordered lists and `1.` style numbers for ordered lists;
  indent nested items to align with the parent item's text
- Use fenced code blocks with a language tag (`bash`, `json`, `text`),
  and backticks for inline code, commands, file names and paths
- Write links as `[text](url)` with descriptive text; no bare URLs
- Keep lines at 80 characters or fewer, except for tables, code blocks
  and long URLs
- No trailing spaces and no hard tabs; end the file with a single
  newline

When you edit an existing Markdown file, keep its existing style where
it is consistent, and fix violations only in the parts you touch.

## More specific rules

Read the file in the right column before you start the work in the left
column.

| When you are about to | Read first |
| --- | --- |
| Write to or create `README.md` or `CLAUDE.md` | `markdown/project-docs.md` |
