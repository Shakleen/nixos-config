# Hyprland keybindings, managed by Nix.
# Installed at /etc/hypr/nix-keybinds.lua and loaded from ~/.config/hypr/hyprland.lua
# via: dofile("/etc/hypr/nix-keybinds.lua")
{ ... }: {
	environment.etc."hypr/nix-keybinds.lua".text = ''
		local mod = "SUPER"

		local terminal    = "alacritty"
		local browser     = "google-chrome"
		local fileManager = "luciole"
		local launcher    = "noctalia msg panel-toggle launcher"
		local herdr       = "herdr-app"
		local lock        = "noctalia msg session lock"
		local powerMenu   = "noctalia msg panel-toggle session-panel"
		local notes       = "obsidian"

		hl.bind(mod .. " + Return",        hl.dsp.exec_cmd(terminal))
		hl.bind(mod .. " + Space",         hl.dsp.exec_cmd(launcher))
		hl.bind(mod .. " + SHIFT + B",     hl.dsp.exec_cmd(browser))
		hl.bind(mod .. " + SHIFT + F",     hl.dsp.exec_cmd(fileManager))
		hl.bind(mod .. " + CTRL + Return", hl.dsp.exec_cmd(herdr))
		hl.bind(mod .. " + W",             hl.dsp.window.close())
		hl.bind(mod .. " + CTRL + SHIFT + L", hl.dsp.exec_cmd(lock))
		hl.bind(mod .. " + F",             hl.dsp.window.fullscreen())
		hl.bind(mod .. " + Escape",        hl.dsp.exec_cmd(powerMenu))
		hl.bind(mod .. " + SHIFT + O",     hl.dsp.exec_cmd(notes))

		-- Always open apps on fixed workspaces
		hl.window_rule({ name = "browser-ws3", match = { class = "^google-chrome$" },        workspace = "3" })
		hl.window_rule({ name = "herdr-ws1",   match = { class = "^herdr-app$" },            workspace = "1" })
		hl.window_rule({ name = "files-ws4",   match = { class = "^dev\\.noctalia\\.luciole$" }, workspace = "4" })
		hl.window_rule({ name = "mpv-ws5",     match = { class = "^mpv$" },                  workspace = "5" })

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
