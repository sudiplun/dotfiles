-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
hl.unbind("SUPER + SHIFT + B")
hl.unbind("SUPER + SHIFT + C")
hl.unbind("SUPER + SHIFT + E")
hl.unbind("SUPER + SHIFT + X")

for i = 1, 5 do
	local key = i % 10 -- 10 maps to key 0
	-- on uk keyboard MOD5 = alt gr on the right side
	hl.bind("MOD5 + " .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind("MOD5 + " .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- toggle microphone
o.bind("CTRL + M", "Mute microphone", { launch = "pamixer --default-source -m" })
o.bind("CTRL + SHIFT + M", "UnMute microphone", { launch = "pamixer --default-source -u" })

-- extra apps
o.bind("SUPER + SHIFT + E", "Gmail", "xdg-open https://mail.google.com")
o.bind("SUPER + SHIFT + X", "Password Manager", "keepassxc")
o.bind("SUPER + SHIFT + B", "Google Chrome", "google-chrome-stable")
o.bind("SUPER + SHIFT + L", "Ladybird browser", "ladybird")
o.bind("SUPER + SHIFT + C", "Zapfast", "zapfast")

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = "flea --gui" })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.
o.bind("SUPER + CTRL + M", "Makase", { panel = "io.github.itsthecsguy.makase" }) -- makase:18f011f83610eab85e61.0
for _, keys in ipairs({ "SUPER + SHIFT + M", "SHIFT + SUPER + M" }) do hl.unbind(keys) end -- makase:18f01200a7559e2d60a3.0
o.bind("SUPER + SHIFT + M", "Metrolist", { launch = "metrolist" }) -- makase:18f022692bef72c8a35c.0
