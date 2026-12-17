{ lib, ... }:

let
  configDir = ../configs;
  apps = [
    "clangd"
    "eww"
    "mpv"
    "assets"
    "wlogout"
    "dunst"
    "tofi"
    "waybar"
    "hypr"
    "nvim"
  ];
in
{
  home.activation.updateConfigs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    update_config() {
      local name="$1"
      local src="${configDir}/$name"
      local dest="$HOME/.config/$name"

      rm -rf "$dest"
      cp -r "$src" "$dest"
      chmod -R u+rwX "$dest"
    }

    ${lib.concatStringsSep "\n" (map (app: "update_config ${app}") apps)}
  '';
}
