{ pkgs, ... }:

{
  home.file.".wezterm.lua".text = ''
    local wezterm = require 'wezterm'
    local config = wezterm.config_builder()

    config.default_prog = { "${pkgs.bash}/bin/bash", "-l" }
    config.font_size = 12

    config.hide_tab_bar_if_only_one_tab = true

    config.font = wezterm.font('0xProto Nerd FontMono')

    config.font_rules = {
      {
        intensity = 'Bold',
        italic = false,
        font = wezterm.font('0xProto Nerd FontMono', {
          weight = 'Bold',
        }),
      },
      {
        italic = true,
        intensity = 'Normal',
        font = wezterm.font('0xProto Nerd FontMono', {
          style = 'Italic',
        }),
      },
      {
        italic = true,
        intensity = 'Bold',
        font = wezterm.font('0xProto Nerd FontMono', {
          weight = 'Bold',
          style = 'Italic',
        }),
      },
    }

    config.window_close_confirmation = "NeverPrompt"
    config.window_padding = {
      left = 10,
      right = 10,
      top = 10,
      bottom = 10,
    }

    return config
  '';
}
