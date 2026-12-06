#!/bin/bash

if [ $(playerctl status) = "Playing" ]; then
	playerctl pause
fi
