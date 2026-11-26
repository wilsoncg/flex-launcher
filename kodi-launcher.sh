#!/bin/bash

window=$(kdotool search --class 'Kodi' | head -n1)

if [ -n "$window" ]; then
    kdotool windowactivate "$window"
else
    kodi &
fi
