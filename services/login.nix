{pkgs}: {
  greetd = {
    enable = true;

    settings = {
      default_session = {
        command = builtins.concatStringsSep " " [
          "${pkgs.tuigreet}/bin/tuigreet"
          "--remember"
          "--time"
          "--user ritish"
          "--cmd start-hyprland"
        ];
        user = "ritish";
      };
    };
  };
}
          # --cmd uwsm start hyprland-uwsm.desktop";

