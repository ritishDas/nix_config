{
  pkgs,
  inputs,
  stdenv,
  lib,
  ...
}:

{
  imports = [ ./hardware-configuration.nix ];
  boot.loader = import ./core/bootloader.nix { };
  networking = import ./core/networking.nix { };
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  time.timeZone = "Asia/Kolkata";

  i18n.defaultLocale = "en_US.UTF-8";
  nixpkgs.config.allowUnfree = true;

  environment = import ./core/env.nix {
    inherit pkgs;
  };
  services = import ./services { inherit pkgs; };
  hardware = import ./core/graphics.nix { inherit pkgs; };
  virtualisation = import ./core/virtualenv.nix { inherit pkgs; };

  security.sudo = {
    enable = true;
  };
  security.rtkit.enable = true;

  security.polkit.enable = true;

  programs.hyprland = {
    # plugins=[pkgs.hyprlandPlugins.hyprspace];
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

  programs.hyprlock.enable = true;

  # add zlib libpulseaudio stdenv.cc.cc, openssl, glib, icu, alsa-lib, libGl, xorg.libX11
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      # stdenv.cc.cc.lib
      zlib
      glib
      libGL
    ];
  };

  documentation = {
    enable = true;
    man.enable = true;
  };

  programs.neovim.enable = true;
  programs.dconf.enable = true;
  nix.settings.auto-optimise-store = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  xdg = import ./core/xdg.nix { inherit pkgs; };
  system.stateVersion = "26.05";
}
