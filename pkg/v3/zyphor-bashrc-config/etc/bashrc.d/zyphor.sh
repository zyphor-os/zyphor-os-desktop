# Zyphor OS Bash configuration
# Sourced from ~/.bashrc (see DEBIAN/postinst). Interactive shells only.

# ---------------------------------
# Interactive-only guard (first, so non-interactive shells pay nothing)
# ---------------------------------
case $- in *i*) ;; *) return 2>/dev/null || exit 0 ;; esac
[ -t 0 ] && [ -t 1 ] || { return 2>/dev/null || exit 0; }

# ---------------------------------
# Git branch (only inside a repo, silent if git is missing)
# Deliberately uses only symbolic-ref/rev-parse: these never run repo-defined
# commands. Do NOT add `git status` (dirty marker) here: a hostile repo can
# execute code through core.fsmonitor.
# ---------------------------------
git_branch() {
    command -v git >/dev/null 2>&1 || return 0
    local branch
    branch=$(git symbolic-ref --short -q HEAD 2>/dev/null) \
        || branch=$(git rev-parse --short HEAD 2>/dev/null) \
        || return 0
    printf ' (%s)' "$branch"
}

# ---------------------------------
# Zyphor Prompt
# ---------------------------------
configure_prompt() {
    # Root gets a red user@host so it is obvious at a glance
    local userc='\[\e[1;36m\]'
    [ "$EUID" -eq 0 ] && userc='\[\e[1;31m\]'

    case "${PROMPT_ALTERNATIVE-}" in
        oneline)
            PS1='${debian_chroot:+($debian_chroot)}${VIRTUAL_ENV:+($(basename "$VIRTUAL_ENV"))}\u@\h:\w\[\e[1;32m\]$(git_branch)\[\e[0m\]\$ '
            ;;
        backtrack)
            PS1='\[\e[1;31m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[1;32m\]$(git_branch)\[\e[0m\]\$ '
            ;;
        *)
            # "twoline" and the default are the same prompt (chroot/venv shown when set)
            PS1='\[\e[1;34m\]┌──${debian_chroot:+($debian_chroot)─}${VIRTUAL_ENV:+($(basename "$VIRTUAL_ENV"))─}('"$userc"'\u@\h\[\e[1;34m\])-[\[\e[1;33m\]\w\[\e[1;34m\]]\[\e[1;32m\]$(git_branch)\[\e[1;34m\]\n└─\[\e[1;35m\]\$\[\e[0m\] '
            ;;
    esac
}
configure_prompt
unset -f configure_prompt

# ---------------------------------
# ble.sh (gray ghost-text suggestions). Optional: loads only if installed.
# Only files owned by the current user are trusted: a root shell that kept a
# normal user's $HOME (su without "-", sudo -E) must never source user code.
# ---------------------------------
if [ -z "${BLE_VERSION-}" ]; then
    _zy_ble=""
    for _zy_p in "$HOME/.local/share/blesh/ble.sh" /usr/share/blesh/ble.sh; do
        if [ -f "$_zy_p" ] && { [ "$_zy_p" = /usr/share/blesh/ble.sh ] || [ -O "$_zy_p" ]; }; then
            _zy_ble=$_zy_p
            break
        fi
    done

    if [ -n "$_zy_ble" ]; then
        # The user's own ble.sh settings win over the system defaults
        _zy_rc=/etc/zyphor/blerc
        for _zy_u in "$HOME/.blerc" "${XDG_CONFIG_HOME:-$HOME/.config}/blesh/init.sh"; do
            [ -f "$_zy_u" ] && [ -O "$_zy_u" ] && { _zy_rc=""; break; }
        done
        if [ -n "$_zy_rc" ] && [ -f "$_zy_rc" ]; then
            source "$_zy_ble" --noattach --rcfile "$_zy_rc"
        else
            source "$_zy_ble" --noattach
        fi
    fi
    unset _zy_ble _zy_p _zy_rc _zy_u
fi

# ---------------------------------
# History & autocomplete
# ---------------------------------
: "${HISTFILE:=$HOME/.bash_history}"
HISTSIZE=50000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups   # skip duplicates and commands starting with a space
shopt -s histappend                # append instead of overwriting on exit
shopt -s cmdhist                   # keep multi-line commands as one entry
shopt -s checkwinsize              # keep LINES/COLUMNS correct after resizes
shopt -s histverify                # show !! / !$ expansions for editing instead of running them blind

# Save each command immediately so all open terminals share history
# (guarded so re-sourcing this file doesn't add it twice)
case "$(declare -p PROMPT_COMMAND 2>/dev/null)" in
    "declare -a"*) # bash 5.1+ array form
        case " ${PROMPT_COMMAND[*]} " in
            *"history -a"*) ;;
            *) PROMPT_COMMAND=("history -a; history -n" "${PROMPT_COMMAND[@]}") ;;
        esac ;;
    *)
        case "${PROMPT_COMMAND-}" in
            *"history -a"*) ;;
            *) PROMPT_COMMAND="history -a; history -n${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
        esac ;;
esac

# Nicer tab completion
bind 'set show-all-if-ambiguous on'
bind 'set completion-ignore-case on'

# Up/Down arrows search history by what you've already typed
# (skipped when ble.sh is active, since it handles this itself)
if [ -z "${BLE_VERSION-}" ]; then
    bind '"\e[A": history-search-backward'
    bind '"\e[B": history-search-forward'
    bind '"\eOA": history-search-backward'
    bind '"\eOB": history-search-forward'
fi

# Optional: fuzzy history search with Ctrl+R (needs fzf installed)
if [ -f /usr/share/doc/fzf/examples/key-bindings.bash ]; then
    source /usr/share/doc/fzf/examples/key-bindings.bash
fi

# ---------------------------------
# Zyphor OS Information
# Opt out: touch ~/.config/zyphor/no-banner  (or export ZYPHOR_NO_BANNER=1)
# Shown once per terminal, not again in nested shells.
# ---------------------------------
zyphor_banner() {
    [ -n "${ZYPHOR_NO_BANNER-}" ] && return 0
    [ -e "${XDG_CONFIG_HOME:-$HOME/.config}/zyphor/no-banner" ] && return 0
    [ "${SHLVL:-1}" -gt 1 ] && return 0
    [ "${TERM-}" = dumb ] && return 0

    # Subshell so os-release's variables (NAME, ID, VERSION...) don't leak into your shell
    local os_name
    os_name=$( . /etc/os-release 2>/dev/null && printf '%s' "${PRETTY_NAME-}" )
    : "${os_name:=Zyphor OS}"

    if [ -z "${NO_COLOR-}" ] && command -v figlet >/dev/null 2>&1 && command -v lolcat >/dev/null 2>&1; then
        figlet -f term -- "$os_name" | lolcat
    elif [ -z "${NO_COLOR-}" ]; then
        printf '\033[36m%s\033[0m\n' "$os_name"
    else
        printf '%s\n' "$os_name"
    fi

    echo
    if [ -z "${NO_COLOR-}" ]; then
        printf '\033[2mUpdate: \033[0m\033[32msudo zyphor system upgrade\033[0m\n'
        printf '\033[2mAlt:    sudo zy system upgrade\033[0m\n'
        printf '\033[2mClean and Optimize system: \033[0m\033[32msudo zy system clean\033[0m\n'
    else
        printf 'Update: sudo zyphor system upgrade\nAlt:    sudo zy system upgrade\nClean and Optimize system: sudo zy system clean\n'
    fi
    echo
}
zyphor_banner
unset -f zyphor_banner

# ---------------------------------
# ble.sh attach (must be the very last thing)
# ---------------------------------
if [[ ${BLE_VERSION-} ]]; then ble-attach; fi
