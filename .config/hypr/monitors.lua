hl.monitor({
	output = "DP-1",
	mode = "3440x1440@144", -- Fits 10-bit RGB within DP 1.4 bandwidth without DSC.
	position = "0x0",
	scale = "1.07",
	bitdepth = 10,
	cm = "srgb", -- Hyprland can still switch to HDR for fullscreen content.
})

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@60",
	position = "auto-right",
	scale = "1.25",
})

hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})
