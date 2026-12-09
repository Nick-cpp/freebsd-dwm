dbus-update-activation-environment DISPLAY

exec dbus-run-session -- sh -c '
	setxkbmap us,ru -option "grp:caps_toggle"
	feh --bg-scale ~/Pictures/Wallpapers/freebsd.png
	bar.sh &
	exec dwm
	'
