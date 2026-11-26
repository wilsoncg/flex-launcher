#!/bin/sh

case "$1" in
    jellyfin)
        app='WebApp-Jellyfin'
        desktop='WebApp-Jellyfin-flex'
        ;;
    soundcloud)
        app='WebApp-Soundcloud'
        desktop='WebApp-Soundcloud5332'
        ;;
    *)
        echo "Usage: $0 {jellyfin|soundcloud}"
        exit 1
        ;;
esac

window=$(kdotool search --class "$app" | head -n1)

if [ -n "$window" ]; then
    kdotool windowactivate "$window"
    kdotool windowstate --add FULLSCREEN "$window"
else
    gio launch /home/craig/.local/share/applications/"$desktop".desktop &

    for i in $(seq 1 20); do
        sleep 0.1
        window=$(kdotool search --class "$app" | head -n1)

        if [ -n "$window" ]; then
            kdotool windowactivate "$window"
            kdotool windowstate --add FULLSCREEN "$window"
            break
        fi
    done
fi
