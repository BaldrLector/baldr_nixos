{
  description = "NixOS configuration - Modular Structure";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dgop = {
      url = "github:AvengeMedia/dgop";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dms-plugin-registry = {
      url = "github:AvengeMedia/dms-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.noctalia-qs.follows = "noctalia-qs";
    };
    noctalia-qs = {
      url = "github:noctalia-dev/noctalia-qs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland.url = "github:hyprwm/Hyprland";
    #garuda.url = "gitlab:garuda-linux/garuda-nix-subsystem/e3a688de4d1e726f1481625cc1ec4ce2e9e7d66f";
    garuda.url = "gitlab:garuda-linux/garuda-nix-subsystem/bc7ff869c350f05aa168dc1b9ecf77fb699955d1";

    
  };

  outputs = inputs@{ self, nixpkgs, home-manager, hyprland, garuda , ... }: {

    nixosConfigurations = {
      desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./modules/common
        ./modules/nixos/common
        ./modules/nixos/desktop/plasma.nix
        ./hosts/desktop
        home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.baldr = import ./hosts/desktop/home.nix;
            home-manager.extraSpecialArgs = { inherit inputs; };
          }
        ];
      };

      desktop_garuda = garuda.lib.garudaSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./modules/common
        ./modules/nixos/common
        # ./modules/nixos/desktop/plasma.nix
        ./hosts/desktop
#         home-manager.nixosModules.home-manager
#           {
#             home-manager.useGlobalPkgs = true;
#             home-manager.useUserPackages = true;
#             home-manager.users.baldr = import ./hosts/desktop/home.nix;
#             home-manager.extraSpecialArgs = { inherit inputs; };
#           }
        ];
      };

    };








  };
}
