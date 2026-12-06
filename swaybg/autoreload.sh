#!/bin/bash

trap 'stop' SIGINT

stop() {
	pkill --full swaybg
}

while true; do
	echo "RELOADING"
    . ~/.config/swaybg/reload.sh
    inotifywait -e create,modify ~/.config/swaybg/config.json
done