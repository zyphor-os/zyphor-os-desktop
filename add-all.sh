#!/usr/bin/env bash
# add-all.sh
# Scans the repo for changed files (shown in red), lets you pick a commit type
# (feat / chore / fix) or type your own message, then stages and commits the
# files ONE BY ONE:
#
#   <type>: modified file <filename>
#   <type>: added file <filename>        (new / untracked files)
#   <type>: deleted file <filename>
#   <type>: renamed file <old> -> <new>
#
# Or, with the "manual" choice, the message is whatever you type, e.g.
#   chore: added something explanation
#
# Usage: bash add-all.sh [-t feat|chore|fix|ask|manual] [-y] [-n]
#   -t TYPE  preselect the type; "ask" = choose for every file,
#            "manual" = type your own message for every file
#   -y       don't ask for confirmation
#   -n       dry run: list what would be committed, change nothing
#   -h       help
set -uo pipefail

usage() { sed -n '2,/^set -/p' "$0" | sed '$d' | sed 's/^# \{0,1\}//'; }

ASSUME_YES=0
DRY_RUN=0
TYPE=""
while getopts "t:ynh" opt; do
  case "$opt" in
    t) case "$OPTARG" in feat|chore|fix|ask|manual) TYPE="$OPTARG" ;; *) echo "Invalid type: $OPTARG (use feat, chore, fix, ask or manual)" >&2; exit 1 ;; esac ;;
    y) ASSUME_YES=1 ;;
    n) DRY_RUN=1 ;;
    h) usage; exit 0 ;;
    *) usage; exit 1 ;;
  esac
done

if [ -t 1 ]; then
  RED=$'\033[31m'; GRN=$'\033[32m'; CYN=$'\033[36m'; DIM=$'\033[2m'; RST=$'\033[0m'
else
  RED=""; GRN=""; CYN=""; DIM=""; RST=""
fi

ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || { echo "Not inside a git repository." >&2; exit 1; }
cd "$ROOT" || exit 1

# ---------------------------------------------------------------- scan
LABELS=(); PATHS=(); OLDS=(); DESCS=()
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

  if   [[ "$xy" == "??" ]];                then label="added";    desc="added file $path"
  elif [[ "$xy" == *D* ]];                 then label="deleted";  desc="deleted file $path"
  elif [[ "$xy" == *R* ]];                 then label="renamed";  desc="renamed file $old -> $path"
  elif [[ "$xy" == *A* || "$xy" == *C* ]]; then label="added";    desc="added file $path"
  else                                          label="modified"; desc="modified file $path"
  fi

  LABELS+=("$label"); PATHS+=("$path"); OLDS+=("$old"); DESCS+=("$desc")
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

# ---------------------------------------------------------------- type selection
# pick MODE PROMPT -> sets CHOSEN.
#   MODE all : feat / chore / fix / ask / manual
#   MODE file: feat / chore / fix / manual / skip
CHOSEN=""
pick() {
  local mode="$1" prompt="$2" ans
  while true; do
    read -r -p "$prompt" ans || { echo; echo "Cancelled."; exit 1; }
    case "$(printf '%s' "$ans" | tr '[:upper:]' '[:lower:]')" in
      1|feat|feat:)   CHOSEN="feat";  return 0 ;;
      2|chore|chore:) CHOSEN="chore"; return 0 ;;
      3|fix|fix:)     CHOSEN="fix";   return 0 ;;
      4|a|ask)        [ "$mode" = all ] && { CHOSEN="ask"; return 0; } ;;
      5|m|manual)     CHOSEN="manual"; return 0 ;;
      s|skip)         [ "$mode" = file ] && { CHOSEN="skip"; return 0; } ;;
    esac
    echo "  Please choose a valid option."
  done
}

if [ -z "$TYPE" ]; then
  echo "Commit type:"
  echo "  ${CYN}1)${RST} feat:   a new feature"
  echo "  ${CYN}2)${RST} chore:  maintenance, config, tooling"
  echo "  ${CYN}3)${RST} fix:    a bug fix"
  echo "  ${CYN}4)${RST} ask for each file"
  echo "  ${CYN}5)${RST} manual: type my own commit message for each file"
  pick all "Select [1-5]: "
  TYPE="$CHOSEN"
  echo
fi

if [ "$ASSUME_YES" -ne 1 ]; then
  case "$TYPE" in
    ask)    what="with a type you pick per file" ;;
    manual) what="with a message you type per file" ;;
    *)      what="as \"$TYPE:\"" ;;
  esac
  read -r -p "Stage and commit $total file(s) one by one $what? [y/N] " ans
  case "$ans" in y|Y|yes|YES) ;; *) echo "Cancelled."; exit 0 ;; esac
  echo
fi

# ---------------------------------------------------------------- add + commit one by one
ok=0; failed=0; declined=0
for i in "${!PATHS[@]}"; do
  n=$((i + 1))
  paths=("${PATHS[$i]}")
  [ -n "${OLDS[$i]}" ] && paths+=("${OLDS[$i]}")

  ftype="$TYPE"
  if [ "$TYPE" = ask ]; then
    echo "${RED}[$n/$total] ${DESCS[$i]}${RST}"
    pick file "  type  1) feat  2) chore  3) fix  m) manual message  s) skip : "
    ftype="$CHOSEN"
    if [ "$ftype" = skip ]; then
      echo "  ${DIM}skipped${RST}"; declined=$((declined + 1)); continue
    fi
  elif [ "$TYPE" = manual ]; then
    echo "${RED}[$n/$total] ${DESCS[$i]}${RST}"
  fi

  if [ "$ftype" = manual ]; then
    read -r -p "  message (e.g. \"chore: added something explanation\", empty = skip): " custom \
      || { echo; echo "Cancelled."; exit 1; }
    if [ -z "${custom//[[:space:]]/}" ]; then
      echo "  ${DIM}skipped${RST}"; declined=$((declined + 1)); continue
    fi
    msg="$custom"
  else
    msg="$ftype: ${DESCS[$i]}"
  fi

  printf '[%d/%d] %s ... ' "$n" "$total" "$msg"
  # for a rename the old path is already staged (git mv), so only add the new one
  if git add -A -- "${PATHS[$i]}" >/dev/null 2>&1 \
     && git commit -q -m "$msg" -- "${paths[@]}" >/dev/null 2>&1; then
    echo "${GRN}done${RST}"
    ok=$((ok + 1))
  else
    echo "${RED}failed${RST}"
    failed=$((failed + 1))
  fi
done

echo
echo "Committed: $ok   Failed: $failed   Skipped by you: $declined   Skipped (conflicts): $skipped"
[ "$failed" -eq 0 ]
