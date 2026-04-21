-- WezTerm config
-- Location: %USERPROFILE%\.config\wezterm\wezterm.lua  (Windows)
--        or ~/.config/wezterm/wezterm.lua              (Linux/Mac)

local wezterm = require("wezterm")
local config = wezterm.config_builder()

local is_windows = wezterm.target_triple:find("windows") ~= nil

--------------------------------------------------------------------------------
-- Appearance
--------------------------------------------------------------------------------
config.color_scheme = "Tokyo Night Storm"

config.font = wezterm.font_with_fallback({
  "JetBrainsMono Nerd Font",
  "JetBrains Mono",
  "Symbols Nerd Font Mono",
})
config.font_size = 12.0
config.line_height = 1.1

config.window_decorations = "RESIZE"
config.window_padding = {
  left = 8,
  right = 8,
  top = 6,
  bottom = 2,
}

config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true

config.window_background_opacity = 0.98

config.default_cursor_style = "BlinkingBar"
config.cursor_blink_rate = 500

--------------------------------------------------------------------------------
-- Shell: launch directly into WSL2 Ubuntu on Windows
--------------------------------------------------------------------------------
if is_windows then
  config.default_prog = { "wsl.exe", "--distribution", "Ubuntu", "--cd", "~" }
end

--------------------------------------------------------------------------------
-- Keybindings
--------------------------------------------------------------------------------
config.keys = {
  { key = "r", mods = "CTRL|SHIFT", action = wezterm.action.ReloadConfiguration },
  { key = "t", mods = "CTRL|SHIFT", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
}

--------------------------------------------------------------------------------
-- Performance
--------------------------------------------------------------------------------
config.front_end = "WebGpu"
config.max_fps = 120

return config
