{
  description = "nidarin's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-grub-themes.url = "github:jeslie0/nixos-grub-themes";
    
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/latest";
    };
    
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
    };
  };

  outputs = { self, nixpkgs, home-manager, nix-flatpak, zen-browser, firefox-addons, ... }@inputs: {
    nixosConfigurations.nidarin-desktop = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./hosts/nidarin-desktop/configuration.nix
        home-manager.nixosModules.default
        nix-flatpak.nixosModules.nix-flatpak
      ];
    };
  };
}
