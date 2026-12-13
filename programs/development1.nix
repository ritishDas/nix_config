{pkgs, inputs}:
let
keymouse = pkgs.callPackage ./keyMouse/keyMouse.nix { };
unstable = import inputs.nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };

in with pkgs; [
  man-pages
  man-pages-posix
  man-db
  jq
  trash-cli
  fzf
  wezterm
  glow
  vim
  pkg-config
  ripgrep
  lua-language-server
  nixd
  bash-language-server
  yaml-language-server
  jdt-language-server
  tsx
  fd
  git
  git-filter-repo
  gh
  direnv
  nix-direnv
  vscode-extensions.vscjava.vscode-java-debug
  vscode-js-debug
  # tailwindcss-language-server
  # cmake 
  # github-copilot-cli
  # gemini-cli
# python314
# ccls
# wrk
# glib
# gtk4
# pyright
# opencode
# waydroid
# alacritty
# steam-run
# activitywatch
# tailwindcss_4
# gtk3
# antigravity
# gdb
# adminer
#vscode
#gemini-cli
#claude-code
# kubectl
#  nginx
#litellm
# discord
  ]++[
  keymouse 
  unstable.antigravity-cli
  ]
