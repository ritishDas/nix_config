{
  config,
  pkgs,
  ...
}:

{
  home.sessionVariables = {
    EDITOR = "nvim";
    NIXPKGS_ALLOW_UNFREE = "1";
    NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE = "1";
    NIXOS_OZONE_WL = "1";
    XCURSOR_SIZE = "40";
    HYPRCURSOR_SIZE = "40";
    HYPRCURSOR_THEME = "rose-pine-hyprcursor";
    QT_QPA_PLATFORM = "wayland;xcb";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    QT_AUTO_SCREEN_SCALE_FACTOR = "1";
    GDK_BACKEND = "wayland,x11,*";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
    MOZ_ENABLE_WAYLAND = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "auto";
    CHROME_EXECUTABLE = "${pkgs.google-chrome}/bin/google-chrome";
    PNPM_HOME = "${config.home.homeDirectory}/.local/share/pnpm/global/";
  };

  # Ensure GUI/Wayland/uwsm sessions also receive home.sessionVariables.
  systemd.user.sessionVariables = config.home.sessionVariables;
}
