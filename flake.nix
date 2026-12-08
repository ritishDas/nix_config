{
  description = "My Nix Config Flake.nix file";


  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # hyprspace = {
    #   url = "github:KZDKM/Hyprspace";
    #   # inputs.nixpkgs.follows = "nixpkgs";
    # };

    astm = {
      url = "github:ritishDas/astm";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rose-pine-hyprcursor = {
      url = "github:ndom91/rose-pine-hyprcursor";
      inputs.nixpkgs.follows = "nixpkgs";
      # inputs.hyprlang.follows = "hyprland/hyprlang";
    };

  };


  outputs = {  nixpkgs, home-manager, ... } @ inputs:
  {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
          home-manager.nixosModules.home-manager
          {

            users.users = {
              ritish = {
                isNormalUser = true;
                extraGroups = ["render" "video" "audio" "wheel" "networkmanager" "kvm"  "docker" "input"  ];
              };
            };

            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {
                inherit inputs;
              };
              backupFileExtension = "backup";
              users = {
                ritish = import ./home.nix;
              };
            };
          }
      ];
    };
  };

}

