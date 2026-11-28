-- Omarchy regenerates this file when the system theme changes. Read it when
-- LazyVim loads its plugin specs so Neovim follows the active Omarchy theme.
local theme_file = vim.fn.expand("~/.local/state/omarchy/current/theme/neovim.lua")
local chunk = loadfile(theme_file)

if chunk then
	return chunk()
end

-- Keep Neovim usable before Omarchy has created the current theme file.
return {}
