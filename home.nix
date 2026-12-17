{
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./home/env.nix
    ./home/shell.nix
    ./home/desktop.nix
    ./home/configs.nix
    ./home/wezterm.nix
    ./home/vim.nix
  ];

  home.username = "ritish";
  home.homeDirectory = "/home/ritish";
  home.stateVersion = "26.11";

  home.packages = (import ./programs) {
    inherit pkgs inputs;
  };

  fonts.fontconfig.enable = true;
  home.file.".local/share/fonts".source = ./fonts;
}
