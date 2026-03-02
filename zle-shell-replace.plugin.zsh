# zle-shell-replace - Create ZLE widgets that run commands and replace the buffer
#
# Usage:
#   source zle-shell-replace.plugin.zsh
#   zle-shell-replace reverse rev
#   bindkey '^B' reverse
#
# The current line is piped into the command's stdin.
# The command's stdout replaces the line.

zle-shell-replace() {
  local widget_name="$1"
  local script_path="$2"

  if [[ -z "$widget_name" || -z "$script_path" ]]; then
    echo "Usage: zle-shell-replace <widget-name> <command>" >&2
    return 1
  fi

  if ! command -v "$script_path" &>/dev/null && [[ ! -f "$script_path" ]]; then
    echo "zle-shell-replace: command not found: $script_path" >&2
    return 1
  fi

  typeset -gA _ZLE_SHELL_REPLACE_SCRIPTS
  _ZLE_SHELL_REPLACE_SCRIPTS[$widget_name]="$script_path"

  eval "
    _zle_shell_replace_${widget_name}() {
      local script=\"\${_ZLE_SHELL_REPLACE_SCRIPTS[$widget_name]}\"
      local output
      output=\"\$(echo \"\$BUFFER\" | \"\$script\" 2>/dev/null)\"
      if [[ \$? -eq 0 && -n \"\$output\" ]]; then
        BUFFER=\"\$output\"
        CURSOR=\${#BUFFER}
      fi
    }
  "

  zle -N "$widget_name" "_zle_shell_replace_${widget_name}"
}