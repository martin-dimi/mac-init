local wezterm = require("wezterm")
local module = {}

function module.apply_to_config(config)
	local enabled = io.open(wezterm.home_dir .. "/.local/state/mac-init/server")
	if not enabled then
		return
	end
	enabled:close()
	config.unix_domains = { { name = "unix" } }
	config.default_gui_startup_args = { "connect", "unix" }
end

return module
