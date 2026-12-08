# Git

## Keep both files small

Keep `.gitignore` and `.gitattributes` small. Do not add an entry for
something that is not in the project. Ignoring `.vscode` when there is
no `.vscode` folder, for example, makes no sense.

## The .gitattributes file

- The first line is always `* text=auto eol=lf`
- Add a further entry only for files that are present in the project
  and not ignored

## The .gitignore file

- Sort the entries alphabetically from top to bottom
- End every directory entry with `/`
- Start every entry with `/`, without exception. Write an entry that
  must match below the top level as an explicit path such as
  `/packages/app/node_modules/`, or with `/**/` such as `/**/*.log`
