#!/usr/bin/env bash
# When an external monitor is connected, move all workspaces (and their
# windows) from the laptop panel onto it and focus it. niri itself moves
# windows back to the laptop when the monitor is unplugged.
INTERNAL="eDP-1"

move_to() {
    local target="$1" id
    for id in $(niri msg --json workspaces |
        jq -r --arg o "$INTERNAL" '.[] | select(.output==$o) | .id'); do
        niri msg action move-workspace-to-monitor --reference "$id" "$target"
    done
    niri msg action focus-monitor "$target"
}

declare -A seen
while true; do
    for s in /sys/class/drm/card*-*; do
        out=${s#*-}
        [ "$out" = "$INTERNAL" ] && continue
        st=$(<"$s/status")
        if [ "$st" = connected ] && [ "${seen[$out]}" != 1 ]; then
            seen[$out]=1
            sleep 1.5 # let niri finish setting up the output
            move_to "$out"
        elif [ "$st" != connected ]; then
            seen[$out]=0
        fi
    done
    sleep 2
done
