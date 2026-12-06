#!/bin/sh
# NOTE: This is a 2.6-centric script.  If you use 2.4.x, you'll have to
#       modify it to not use /sys

case "$1" in
button/power)
	logger "Power Button pressed: $2"
	;;
button/sleep)
	logger "Sleep Button pressed: $2"
	;;
ac_adapter)
	logger "AC Adaptor event: $2"
	;;
battery)
	logger "Battery event: $2"
	case "$2" in
	BAT0)
		case "$4" in
		00000000) #echo "offline" >/dev/tty5
			;;
		00000001) #echo "online"  >/dev/tty5
			;;
		esac
		;;
	CPU0)
		;;
	*) logger "ACPI action undefined: $2" ;;
	esac
	;;
button/lid)
	logger "Lid Button ($3) pressed: $2"
	;;
*)
	logger "ACPI group/action undefined: $1 / $2"
	;;
esac
