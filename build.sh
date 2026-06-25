#!/bin/sh
# Build machin-pomo — a terminal Pomodoro timer in machin (MFL).
set -e
machin encode pomo.src > pomo.mfl
machin build pomo.mfl -o pomo
echo "built pomo ($(ls -lh pomo | awk '{print $5}'))"
