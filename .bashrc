# shellcheck shell=bash

# Optional machine-local exports go in bash/env. Keep it quiet because
# non-interactive SSH commands can also read .bashrc.
_env=${XDG_CONFIG_HOME:-$HOME/.config}/bash/env
# shellcheck source=/dev/null
[[ -f $_env ]] && . "$_env"
unset _env

# Make local tools available to SSH commands. macOS can move system paths
# ahead of inherited ones at login, so restore priority and skip duplicates.
_mise_data=${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}
_tools="$HOME/.local/bin:${MISE_SHIMS_DIR:-$_mise_data/shims}:${CARGO_HOME:-$HOME/.cargo}/bin"
IFS=: read -r -a _dirs <<<"$_tools:$PATH"

# Set the active environment aside until mise has added its own Python.
_venv=${VIRTUAL_ENV:+$VIRTUAL_ENV/bin}
export PATH=
for _dir in "${_dirs[@]}"; do
    if [[ -n $_dir && $_dir != "$_venv" && :$PATH: != *":$_dir:"* ]]; then
        PATH="${PATH:+$PATH:}$_dir"
    fi
done
unset _dir _dirs _tools _mise_data

# In bypass mode this also skips Claude Code's confirmation for deleting
# critical paths. Claude reads the override from its launch environment.
export CLAUDE_CODE_EVEN_MORE_DANGEROUSLY_SKIP_PERMISSIONS=1

# Install prompt hooks and key bindings once per interactive shell.
if [[ $- == *i* && -z ${_dotfiles_interactive:-} ]]; then
    _dotfiles_interactive=1

    HISTSIZE=100000
    HISTFILESIZE=100000
    HISTCONTROL=ignoredups
    shopt -s histappend

    # Append each command at the next prompt so it survives an abrupt exit.
    PROMPT_COMMAND+=('history -a')

    PS1='\w \$ '

    if command -v mise >/dev/null; then eval "$(mise activate bash)"; fi
    if command -v fzf >/dev/null; then eval "$(fzf --bash)"; fi
    if command -v zoxide >/dev/null; then eval "$(zoxide init bash)"; fi
fi

if [[ -n $_venv ]]; then
    PATH="$_venv:$PATH"
fi
unset _venv
