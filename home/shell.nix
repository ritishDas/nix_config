{ ... }:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableBashIntegration = true;
  };

  programs.bash = {
    enable = true;
    shellAliases = {
      rb = "cd /etc/nixos;sudo nixos-rebuild switch --flake .#nixos ";
      ed = "cd /etc/nixos ; sudo nvim configuration.nix";
      sz = "du -sh .[^.]* */ | sort -h";
      vi = "nvim";
      charge = "sudo tlp fullcharge BAT1";
    };
    initExtra = ''
      gitac() {
        if [ -z "$1" ]; then
          echo "Error: No commit message provided."
          return 1
        fi

        git add .
        git commit -m "$*"
      }

      gitreset() {
        local remote="$1"
        local branch="$2"

        if [ -z "$1" ]; then
          echo "Error: No Remote Provided."
          return 1
        fi

        if [ -z "$2" ]; then
          echo "Error: No branch Provided."
          return 2
        fi

        echo "Resetting to $remote/$branch..."

        git fetch "$remote" &&
          git reset --hard "$remote/$branch" &&
          git clean -fd
      }

      hyprRefresh() {
        cd ~/.config/hypr/ && mv hypr/* .
      }

      batNotify() {
        local BAT="/sys/class/power_supply/BAT1"
        while true; do
          local CAP=$(<"$BAT/capacity")
          local STAT=$(<"$BAT/status")
          if [[ "$STAT" != "Charging" && "$STAT" != "Full" && "$CAP" -le 25 ]]; then
            dunstify -u critical -i battery-caution "⚡ Battery Low" "Battery at ''${CAP}% (''${STAT})"
          fi
          sleep 60
        done
      }
    '';
  };
}
