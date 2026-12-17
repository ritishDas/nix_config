{
  pkgs,
  ...
}:

{
  # Keep minimal root/recovery tools system-wide; user packages and env live in home.nix.
  systemPackages = with pkgs; [
    git
    vim
  ];
}
