#!/usr/bin/env bash
# Installs everything under content/ into a project directory or, when no
# path is entered, into the user-level ~/.claude directory.
# Keep the behaviour identical to install.ps1.
set -euo pipefail

fail() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
content_dir="$script_dir/content"
[ -d "$content_dir" ] || fail "content directory not found: $content_dir"
[ -n "${HOME:-}" ] || fail "HOME is not set"

printf 'Target path (empty for user level): '
IFS= read -r target || true
target="${target#"${target%%[![:space:]]*}"}"
target="${target%"${target##*[![:space:]]}"}"

# Resolve the directory that receives the files.
user_level=0
if [ -z "$target" ]; then
  user_level=1
  root="$HOME/.claude"
else
  case "$target" in
    "~") root="$HOME" ;;
    "~/"*) root="$HOME/${target#\~/}" ;;
    /* | [A-Za-z]:[\\/]*) root="$target" ;;
    *) root="$PWD/$target" ;;
  esac
  while [ "${#root}" -gt 1 ] && [ "${root%/}" != "$root" ]; do
    root="${root%/}"
  done
fi

# Build the file list from content/. At user level the files below
# content/.claude/ go directly into ~/.claude/.
sources=()
dests=()
while IFS= read -r rel; do
  rel="${rel#./}"
  sources+=("$content_dir/$rel")
  if [ "$user_level" -eq 1 ]; then
    rel="${rel#.claude/}"
  fi
  dests+=("$root/$rel")
done < <(cd "$content_dir" && find . -type f | LC_ALL=C sort)

[ "${#sources[@]}" -gt 0 ] || fail "no files found in $content_dir"

duplicates=$(printf '%s\n' "${dests[@]}" | LC_ALL=C sort | uniq -d)
[ -z "$duplicates" ] || fail "several files map to the same target:
$duplicates"

contains() {
  local needle="$1" item
  shift
  for item in "$@"; do
    [ "$item" = "$needle" ] && return 0
  done
  return 1
}

# Check every path before anything is written: a target file may only
# exist if it is equal to the file to install, and no file may be in the
# way of a directory that has to be created.
conflicts=()
new_dirs=()
copy_sources=()
copy_dests=()
unchanged=()
for ((i = 0; i < ${#sources[@]}; i++)); do
  dest="${dests[i]}"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ -f "$dest" ] && cmp -s "${sources[i]}" "$dest"; then
      unchanged+=("$dest")
    else
      conflicts+=("$dest")
    fi
    continue
  fi
  copy_sources+=("${sources[i]}")
  copy_dests+=("$dest")
  dir=$(dirname "$dest")
  missing=()
  while [ ! -e "$dir" ] && [ ! -L "$dir" ]; do
    missing=("$dir" ${missing[@]+"${missing[@]}"})
    parent=$(dirname "$dir")
    [ "$parent" != "$dir" ] || break
    dir="$parent"
  done
  if [ ! -d "$dir" ]; then
    contains "$dir" ${conflicts[@]+"${conflicts[@]}"} || conflicts+=("$dir")
    continue
  fi
  for dir in ${missing[@]+"${missing[@]}"}; do
    contains "$dir" ${new_dirs[@]+"${new_dirs[@]}"} || new_dirs+=("$dir")
  done
done

if [ "${#conflicts[@]}" -gt 0 ]; then
  {
    printf 'Nothing was installed. These paths are in the way:\n'
    printf '  %s\n' "${conflicts[@]}"
  } >&2
  exit 1
fi

# Copy. If anything fails on the way, remove what this run created.
written=()
created=()
finished=0
rollback() {
  local i
  [ "$finished" -eq 0 ] || return 0
  for ((i = ${#written[@]} - 1; i >= 0; i--)); do
    rm -f "${written[i]}"
  done
  for ((i = ${#created[@]} - 1; i >= 0; i--)); do
    rmdir "${created[i]}" 2>/dev/null || true
  done
  printf 'Install failed. Everything this run created was removed.\n' >&2
}
trap rollback EXIT
trap 'exit 1' INT TERM

for dir in ${new_dirs[@]+"${new_dirs[@]}"}; do
  mkdir "$dir"
  created+=("$dir")
done

for dest in ${unchanged[@]+"${unchanged[@]}"}; do
  printf 'Unchanged %s\n' "$dest"
done

for ((i = 0; i < ${#copy_sources[@]}; i++)); do
  written+=("${copy_dests[i]}")
  cp "${copy_sources[i]}" "${copy_dests[i]}"
  printf 'Installed %s\n' "${copy_dests[i]}"
done

finished=1
printf 'Done: %s files installed, %s unchanged in %s\n' \
  "${#copy_sources[@]}" "${#unchanged[@]}" "$root"
