local wezterm = require("wezterm")

local M = {}

-- WebGpu picks DX12 on Windows, which ignores window_background_opacity.
-- Prefer a Vulkan adapter (integrated first, since it drives the display).
local function vulkan_adapter()
    local fallback
    for _, gpu in ipairs(wezterm.gui.enumerate_gpus()) do
        if gpu.backend == "Vulkan" then
            if gpu.device_type == "IntegratedGpu" then
                return gpu
            end
            fallback = fallback or gpu
        end
    end
    return fallback
end

function M.setup(config)
    config.color_scheme = "rose-pine-moon"

    -- The default OpenGL renderer flickers on Windows with a transparent window.
    config.front_end = "WebGpu"
    config.webgpu_preferred_adapter = vulkan_adapter()

    config.window_background_opacity = 0.8
    config.window_decorations = "RESIZE"

    config.hide_tab_bar_if_only_one_tab = true
    config.use_fancy_tab_bar = false
    config.tab_bar_at_bottom = false

    config.window_padding = {
        left = 10,
        right = 10,
        top = 10,
        bottom = 10,
    }

    config.window_close_confirmation = "NeverPrompt"

    config.enable_scroll_bar = false
end

return M
