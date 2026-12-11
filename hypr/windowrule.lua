-- Add personal Hyprland configuration below.
o.window("qemu", { workspace = "5" })
o.window("chromium", { workspace = "1" })
o.window("ghostty", { workspace = "2" })
o.window("com.t3tools.T3Code", { workspace = "3" })
o.window("com.thisisgm.flea", { workspace = "4" })
o.window("google-chrome", { workspace = "7" })
o.window("org.telegram.desktop", { workspace = "9" })

-- border colors
hl.window_rule({ match = { title = ".*(?i)Hyprland.*" }, border_color = "rgb(FFFF00)" })
hl.window_rule({ match = { title = ".*nvim.*" }, border_color = "rgb(007C00)" })
hl.window_rule({ match = { title = ".*mattermost.*" }, border_color = "rgb(FFBC1F)" })
--hl.window_rule({ match = { title = ".*(?i)Google.*" }, border_color = "rgb(4285F4)" })
hl.window_rule({ match = { title = ".*(?i)sign|login.*" }, border_color = "rgb(A6FF98)" })
hl.window_rule({ match = { title = ".*mpv.*" }, border_color = "rgb(36123D)", border_size = 5 })
hl.window_rule({ match = { class = "antigravity" }, border_color = "rgb(5C91B3)" })
hl.window_rule({ match = { class = "Metrolist" }, float = true, size = "700 950", border_color = "rgb(5C91B3)" })
hl.window_rule({
	match = { title = ".*KeePassXC.*" },
	border_color = "rgb(FF0800)",
	no_screen_share = true,
	center = true,
	float = true,
	size = "900 600",
	workspace = "special:scratchpad",
	border_size = 7,
})

-- some workspace_rule about layout
hl.workspace_rule({ workspace = "10", layout = "scrolling" })
