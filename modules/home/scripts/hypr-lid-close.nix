{pkgs}:
pkgs.writeShellScriptBin "hypr-lid-close" ''
  # Disables laptop monitor on lid close, but
  # only if an external monitor is connected.

  EXTERNAL=$(hyprctl monitors -j | jq -r '.[] | select(.name != "eDP-1")')

  if [[ -n "$EXTERNAL" ]]; then
    hyprctl eval 'hl.monitor({ output = "eDP-1", disabled = true })'
  fi
''
