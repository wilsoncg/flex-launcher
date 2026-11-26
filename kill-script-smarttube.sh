#!/bin/bash

DEVICE=192.168.240.112:5555
PACKAGE=org.smarttube.stable

adb connect "$DEVICE" >/dev/null
adb -s "$DEVICE" shell am force-stop "$PACKAGE" && qdbus org.kde.plasmashell /org/kde/osdService org.kde.osdService.showText video-display "SmartTube closed"
