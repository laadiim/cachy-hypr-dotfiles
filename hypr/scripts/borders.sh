#!/usr/bin/env bash

# --- CONFIG -------------------------------------------------

# Border when only ONE window
SINGLE_BORDER="rgba(00000000)"

# Border when MULTIPLE windows
MULTI_BORDER="rgba(ffffffff)"

# Border thickness (optional tweak)
SINGLE_SIZE=0
MULTI_SIZE=2

# -----------------------------------------------------------

get_window_count() {
    ACTIVE_WS=$(hyprctl activeworkspace -j | jq '.id')

    hyprctl clients -j | jq \
        "[.[] | select(.workspace.id == $ACTIVE_WS and .mapped == true and .hidden == false)] | length"
}

apply_borders() {
    COUNT=$(get_window_count)

    if [ "$COUNT" -gt 1 ]; then
        hyprctl keyword general:col.active_border "$MULTI_BORDER" >/dev/null
        hyprctl keyword general:border_size "$MULTI_SIZE" >/dev/null
    else
        hyprctl keyword general:col.active_border "$SINGLE_BORDER" >/dev/null
        hyprctl keyword general:border_size "$SINGLE_SIZE" >/dev/null
    fi
}

# Initial run
apply_borders

# Listen to Hyprland events
SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

socat -u UNIX-CONNECT:"$SOCKET" - | while read -r _; do
    apply_borders
done
