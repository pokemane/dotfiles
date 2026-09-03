{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      mkHome = { system, hostFile }:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          modules = [ ./home.nix hostFile ];
        };
    in {
      homeConfigurations."deck" = mkHome {
        system = "x86_64-linux";
        hostFile = ./hosts/deck.nix;
      };
      homeConfigurations."desktop" = mkHome {
        system = "x86_64-linux";
        hostFile = ./hosts/desktop.nix;
      };
    };
}
