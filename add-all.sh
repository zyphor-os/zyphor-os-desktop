#!/usr/bin/env bash
# commit-each.sh
# Scans the repo for changed files (shown in red), then stages and commits
# them ONE BY ONE, each with its own message:
#
#   modified file <filename>
#   added file <filename>        (new / untracked files)
#   deleted file <filename>
#   renamed file <old> -> <new>
#
# Usage: bash commit-each.sh [-y] [-n]
#   -y   don't ask for confirmation
#   -n   dry run: list what would be committed, change nothing
#   -h   help
set -uo pipefail

ASSUME_YES=0
DRY_RUN=0
while getopts "ynh" opt; do
  case "$opt" in
    y) ASSUME_YES=1 ;;
    n) DRY_RUN=1 ;;
    h|*) sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  esac
done

if [ -t 1 ]; then
  RED=$'\033[31m'; GRN=$'\033[32m'; DIM=$'\033[2m'; RST=$'\033[0m'
else
  RED=""; GRN=""; DIM=""; RST=""
fi

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Not inside a git repository." >&2; exit 1; }
cd "$ROOT" || exit 1

# ---------------------------------------------------------------- scan
LABELS=(); PATHS=(); OLDS=(); MSGS=()
skipped=0

while IFS= read -r -d '' entry; do
  xy="${entry:0:2}"
  path="${entry:3}"
  old=""

  # renames/copies carry the original path as the next NUL-separated entry
  if [[ "$xy" == *R* || "$xy" == *C* ]]; then
    IFS= read -r -d '' old
  fi

  case "$xy" in
    DD|AU|UD|UA|DU|AA|UU)
      echo "${DIM}skipping unresolved merge conflict: $path${RST}" >&2
      skipped=$((skipped + 1)); continue ;;
  esac

  if   [[ "$xy" == "??" ]];            then label="added";    msg="added file $path"
  elif [[ "$xy" == *D* ]];             then label="deleted";  msg="deleted file $path"
  elif [[ "$xy" == *R* ]];             then label="renamed";  msg="renamed file $old -> $path"
  elif [[ "$xy" == *A* || "$xy" == *C* ]]; then label="added"; msg="added file $path"
  else                                      label="modified"; msg="modified file $path"
  fi

  LABELS+=("$label"); PATHS+=("$path"); OLDS+=("$old"); MSGS+=("$msg")
done < <(git status --porcelain -z --untracked-files=all)

total=${#PATHS[@]}
if [ "$total" -eq 0 ]; then
  echo "Nothing to commit, working tree clean."
  exit 0
fi

echo "Changed files ($total):"
for i in "${!PATHS[@]}"; do
  if [ -n "${OLDS[$i]}" ]; then shown="${OLDS[$i]} -> ${PATHS[$i]}"; else shown="${PATHS[$i]}"; fi
  printf '%s  %-9s %s%s\n' "$RED" "${LABELS[$i]}" "$shown" "$RST"
done
echo

if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run: nothing was staged or committed."
  exit 0
fi

if [ "$ASSUME_YES" -ne 1 ]; then
  read -r -p "Stage and commit these $total file(s) one by one? [y/N] " ans
  case "$ans" in y|Y|yes|YES) ;; *) echo "Cancelled."; exit 0 ;; esac
fi

# ---------------------------------------------------------------- add + commit one by one
ok=0; failed=0
for i in "${!PATHS[@]}"; do
  n=$((i + 1))
  paths=("${PATHS[$i]}")
  [ -n "${OLDS[$i]}" ] && paths+=("${OLDS[$i]}")

  printf '[%d/%d] %s ... ' "$n" "$total" "${MSGS[$i]}"
  # for a rename the old path is already staged (git mv), so only add the new one
  if git add -A -- "${PATHS[$i]}" >/dev/null 2>&1 \
     && git commit -q -m "${MSGS[$i]}" -- "${paths[@]}" >/dev/null 2>&1; then
    echo "${GRN}done${RST}"
    ok=$((ok + 1))
  else
    echo "${RED}failed${RST}"
    failed=$((failed + 1))
  fi
done

echo
echo "Committed: $ok   Failed: $failed   Skipped (conflicts): $skipped"
[ "$failed" -eq 0 ]