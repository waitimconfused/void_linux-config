# !/bin/bash

COLOUR=$(
	cat ~/.config/swaybg/config.json |
		jq -r "if has(\"color\") then .color else \"#000000\" end"
)

IMAGE_SOURCE=$(
	cat ~/.config/swaybg/config.json |
		jq -r "if has(\"image\") and (.image | has(\"source\")) then (.image.source | sub(\"^~\"; env.HOME)) else null end"
)

IMAGE_MODE=$(
	cat ~/.config/swaybg/config.json |
		jq -r "if has(\"image\") and (.image | has(\"mode\")) then .image.mode else null end"
)

OUTPUT=$(
	cat ~/.config/swaybg/config.json |
		jq -r "if has(\"output\") then .output else \"*\" end"
)

echo "Colour: $COLOUR"

echo "Image:"
echo "    Source: $IMAGE_SOURCE"
echo "    Mode: $IMAGE_MODE"

echo "Output: $OUTPUT"

niri msg action do-screen-transition
swaybg --color "$COLOUR" --image "$IMAGE_SOURCE" --mode "$IMAGE_MODE" --output "$OUTPUT" &

current_tty=$(loginctl show-session "$XDG_SESSION_ID" -p TTY --value)

pkill --full "swaybg --" --older 1 --terminal $current_tty
