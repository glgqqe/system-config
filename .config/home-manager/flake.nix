{
  description = "home-manager declarative";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole.url = "github:noctalia-dev/luciole/cachix";
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
  };

  outputs = { nixpkgs, home-manager, ... } @inputs: {
    homeConfigurations."glg" = home-manager.lib.homeManagerConfiguration {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;

      extraSpecialArgs = { inherit inputs; };

      modules = [
        ./home.nix
      ];
    };
  };
}

