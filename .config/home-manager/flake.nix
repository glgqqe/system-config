{
  description = "home-manager declarative";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri.url = "github:epireyn/niri-flake";
    niri.inputs.nixpkgs.follows = "nixpkgs";
    spotifast.url = "github:crmne/spotifast";
    hytale-launcher.url = "github:Jpyke3/hytale-launcher-nix";
    horizon.url = "github:forge-sa/horizon-nix";
    horizon.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, niri, hytale-launcher, ... }@inputs: {
    homeConfigurations."glg" = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;

      extraSpecialArgs = { inherit inputs; };

      modules = [
        ./home.nix
      ];
    };
  };
}

