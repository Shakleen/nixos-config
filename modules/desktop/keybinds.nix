# Hyprland keybindings, managed by Nix.
# Installed at /etc/hypr/nix-keybinds.lua and loaded from ~/.config/hypr/hyprland.lua
# via: dofile("/etc/hypr/nix-keybinds.lua")
{ ... }: {
	environment.etc."hypr/nix-keybinds.lua".text = ''
		local mod = "SUPER"

		local terminal    = "alacritty"
		local browser     = "google-chrome-stable"
		local fileManager = "luciole"
		local launcher    = "noctalia msg panel-toggle launcher"
		local lock        = "noctalia msg session lock"

		hl.bind(mod .. " + Return",        hl.dsp.exec_cmd(terminal))
		hl.bind(mod .. " + Space",         hl.dsp.exec_cmd(launcher))
		hl.bind(mod .. " + B",             hl.dsp.exec_cmd(browser))
		hl.bind(mod .. " + F",             hl.dsp.exec_cmd(fileManager))
		hl.bind(mod .. " + W",             hl.dsp.window.close())
		hl.bind(mod .. " + CTRL + SHIFT + L", hl.dsp.exec_cmd(lock))

		-- Focus movement (vim keys + arrows)
		local focus = {
			H = "left", left  = "left",
			L = "right", right = "right",
			J = "down", down  = "down",
			K = "up", up    = "up",
		}
		for key, dir in pairs(focus) do
			hl.bind(mod .. " + " .. key, hl.dsp.focus({ direction = dir }))
		end

		-- Workspace switching
		for _, key in ipairs({ "H", "left" }) do
			hl.bind(mod .. " + CTRL + " .. key, hl.dsp.focus({ workspace = "e-1" }))
		end
		for _, key in ipairs({ "L", "right" }) do
			hl.bind(mod .. " + CTRL + " .. key, hl.dsp.focus({ workspace = "e+1" }))
		end
	'';
}
