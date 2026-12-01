local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- WSL como terminal por defecto
config.default_domain = 'WSL:Ubuntu'

config.font = wezterm.font 'JetBrainsMono Nerd Font'
config.font_size = 11

-- Sin pestañas ni barra: usarás tmux
config.enable_tab_bar = false
config.window_decorations = 'RESIZE'

-- Apariencia
config.window_padding = { left = 12, right = 12, top = 8, bottom = 8 }
config.default_cursor_style = 'SteadyBlock'
config.audible_bell = 'Disabled'

-- Fondo negro puro (el resto de colores son los de WezTerm por defecto)
config.colors = {
  foreground = '#d0d0d0',
  background = '#000000',
  cursor_bg = '#d0d0d0',
  cursor_fg = '#000000',
}

-- Tamaño inicial de la ventana (columnas x filas)
config.initial_cols = 120
config.initial_rows = 32

-- Más historial al subir con el scroll
config.scrollback_lines = 10000

-- Alt llega intacto a las aplicaciones (GlazeWM / tmux)
config.send_composed_key_when_left_alt_is_pressed = false

-- Mostrar/ocultar la barra de título (para poder mover la ventana)
wezterm.on('toggle-titlebar', function(window, pane)
  local overrides = window:get_config_overrides() or {}
  if overrides.window_decorations == 'TITLE | RESIZE' then
    overrides.window_decorations = 'RESIZE'
  else
    overrides.window_decorations = 'TITLE | RESIZE'
  end
  window:set_config_overrides(overrides)
end)

config.disable_default_key_bindings = true
config.keys = {
  -- Ctrl+V: pegar
  { key = 'v', mods = 'CTRL', action = wezterm.action.PasteFrom 'Clipboard' },
  -- Ctrl+Shift+C: copiar
  { key = 'C', mods = 'CTRL|SHIFT', action = wezterm.action.CopyTo 'Clipboard' },
  -- Ctrl+Shift+V: envía un Ctrl+V real (modo visual de bloque en Neovim)
  { key = 'V', mods = 'CTRL|SHIFT', action = wezterm.action.SendKey { key = 'v', mods = 'CTRL' } },

  { key = 'R', mods = 'CTRL|SHIFT', action = wezterm.action.ReloadConfiguration },
  { key = 'B', mods = 'CTRL|SHIFT', action = wezterm.action.EmitEvent 'toggle-titlebar' },
  { key = '+', mods = 'CTRL|SHIFT', action = wezterm.action.IncreaseFontSize },
  { key = '_', mods = 'CTRL|SHIFT', action = wezterm.action.DecreaseFontSize },
  { key = '0', mods = 'CTRL|SHIFT', action = wezterm.action.ResetFontSize },
}

-- Mover la ventana: Ctrl+Shift + arrastrar con clic izquierdo
config.mouse_bindings = {
  {
    event = { Drag = { streak = 1, button = 'Left' } },
    mods = 'CTRL|SHIFT',
    action = wezterm.action.StartWindowDrag,
  },
}

return config