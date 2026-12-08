{pkgs,inputs}: with pkgs; [
  evince
  nwg-look
  glib
  # gsettings-desktop-schemas
  cliphist
  eww
  google-chrome
  blueman
  qalculate-gtk
  tree-sitter
  intel-gpu-tools
  hyprpicker
  upower
  hyprpolkitagent
  papirus-icon-theme
  xdg-utils
  # xdg-terminal-exec
  waybar
  killall
  dunst
  tofi
  wl-clipboard
  awww
  # hyprlock
  wlogout
  grimblast
  hypridle
  pamixer
  pwvucontrol
  brightnessctl
  tuigreet
  pulseaudio-ctl
  wf-recorder
  ]++[
    inputs.rose-pine-hyprcursor.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.astm.packages.${stdenv.hostPlatform.system}.default
    # inputs.hyprspace.packages.${stdenv.hostPlatform.system}.default
    # inputs.nvim-mcp.packages.${stdenv.hostPlatform.system}.default
# inputs.hyprexpo-fork.packages.${pkgs.stdenv.hostPlatform.system}.hyprexpo
# inputs.llama-cpp.packages.${system}.vulkan
# gpu-screen-recorder
# blender
# nwg-look
# hyprpicker
# google-chrome
# playerctl
# appflowy
# ppsspp
  # codex
  # dconf-editor
  # kdePackages.okular 
  # apacheKafka
  # espeak-ng
  # speechd
  ]

