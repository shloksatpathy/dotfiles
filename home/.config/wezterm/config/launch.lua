local wezterm = require("wezterm")

local M = {}

function M.setup(config)
    config.default_prog = { "pwsh.exe", "-NoLogo" }

    config.initial_cols = 100
    config.initial_rows = 26

    -- Centre the first window on the active screen
    wezterm.on("gui-startup", function(cmd)
        local _, _, window = wezterm.mux.spawn_window(cmd or {})
        local gui = window:gui_window()
        local screen = wezterm.gui.screens().active
        local dims = gui:get_dimensions()

        gui:set_position(
            math.floor(screen.x + (screen.width - dims.pixel_width) / 2),
            math.floor(screen.y + (screen.height - dims.pixel_height) / 2)
        )
    end)
end

return M
