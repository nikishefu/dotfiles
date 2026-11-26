hl.on("hyprland.start", function()
	hl.exec_cmd([[
		wallpaper="$HOME/Pictures/wallhaven-vp23lp_3440x1440.png"
		if [ -r "$wallpaper" ]; then
			exec swaybg -i "$wallpaper" -m fill
		fi
		exec swaybg -c '#1e1e2e'
	]])
	hl.exec_cmd("waybar")
	hl.exec_cmd("udiskie")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("batsignal")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("nm-applet")
	hl.exec_cmd("clipse -listen")
	hl.exec_cmd("~/Scripts/night-mode.sh auto")
end)
