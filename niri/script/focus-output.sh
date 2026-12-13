#!/bin/bash

ORDERED_OUTPUTS=$(
	niri msg --json outputs |
		jq "[ to_entries[] | { name: .key, pos: .value.logical.x} ] | sort_by(.pos) | [.[].name]"
)

INDEX=$(($1 - 1))
DESIRED_OUTPUT=$(echo $ORDERED_OUTPUTS | jq ".[$1 - 1]" --raw-output)

if [[ $DESIRED_OUTPUT = "null" ]]; then
	echo "No output exists at number $1"
	exit
fi

CURRENT_OUTPUT=$(niri msg --json focused-output | jq --raw-output ".name")

if [[ $DESIRED_OUTPUT = $CURRENT_OUTPUT ]]; then
	echo "Output already focused"
	exit
fi

echo "Focusing: $DESIRED_OUTPUT"

niri msg action focus-monitor $DESIRED_OUTPUT
