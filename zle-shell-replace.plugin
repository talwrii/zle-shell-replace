# zle-shell-replace - Create ZLE widgets that run scripts and replace the buffer
#
# Usage:
#   source zle-shell-replace.plugin.zsh
#   zle-shell-replace run-script /path/to/script.sh
#   bindkey '^X^R' run-script
#
# This creates a widget called "run-script" which, when triggered,
# passes the current line to script.sh (as $1) and replaces the
# line with the script's stdout.

zle-shell-replace() {
  local widget_name="$1"
  local script_path="$2"

  if [[ -z "$widget_name" || -z "$script_path" ]]; then
    echo "Usage: zle-shell-replace <widget-name> <script>" >&2
    return 1
  fi

  if [[ ! -x "$script_path" && ! -f "$script_path" ]]; then
    echo "zle-shell-replace: script not found: $script_path" >&2
    return 1
  fi

  # Store the script path keyed by widget name
  typeset -gA _ZLE_SHELL_REPLACE_SCRIPTS
  _ZLE_SHELL_REPLACE_SCRIPTS[$widget_name]="$script_path"

  # Define the widget function
  eval "
    _zle_shell_replace_${widget_name}() {
      local script=\"\${_ZLE_SHELL_REPLACE_SCRIPTS[$widget_name]}\"
      local output
      output=\"\$(\"\$script\" \"\$BUFFER\" 2>/dev/null)\"
      if [[ \$? -eq 0 && -n \"\$output\" ]]; then
        BUFFER=\"\$output\"
        CURSOR=\${#BUFFER}
      fi
    }
  "

  zle -N "$widget_name" "_zle_shell_replace_${widget_name}"
}