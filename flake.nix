{

  description = "ZaiGoMaat";

  inputs = {

    #Nix Packages
    nixpkgs.url                   = "github:nixos/nixpkgs/nixos-unstable";

    #Agenix
    agenix = {
      url                         = "github:ryantm/agenix";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Niri
    niri = {
      url                         = "github:niri-wm/niri";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Dux Shell
    dms = {
      url                         = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Dux Plugins
    dms-plugin-registry = {
      url                         = "github:AvengeMedia/dms-plugin-registry";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Home Manager
    home-manager = {
      url                         = "github:nix-community/home-manager";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Quickshell
    quickshell = {
      url                         = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Flatpak
    nix-flatpak = {
      url                         = "github:gmodena/nix-flatpak/?ref=latest";
    };

    #Figma
    figma-linux = {
      url                         = "github:NAXLAB/figma-linux";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Goodsync
    goodsync = {
      url                         = "path:/mnt/xdrive/Documents/Projects/goodsync-flake";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Musnix Low latency tools
     musnix  = { 
      url                         = "github:musnix/musnix"; 
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #nix-craftapps
    nix-craftapps = {
      url                         = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #Solidcraft
    solidcraft = {
      url                         = "github:tangency-labs/solidcraft";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    #MTSync
    mtsync = {
      url                         = "github:NAXLAB/mtsync-flake";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

    nixos-updater = {
      url                         = "github:NAXLAB/nixos-updater";
      inputs.nixpkgs.follows      = "nixpkgs";
    };

  };

  outputs = inputs@  
    { 
      self,
      nixpkgs,
      home-manager,
      nix-flatpak,
      figma-linux,
      nix-craftapps,
      ...
    }:
  
  {
    nixosConfigurations.zaigomaat = nixpkgs.lib.nixosSystem{
      
      specialArgs = 
      {
        inherit inputs;
        colors = import ./nax/themes/base16.nix;
      };

      modules = [

        #System
        ./hardware-configuration.nix
        ./boot.nix
        ./configuration.nix
        ./nax/networking.nix
        ./nax/user.nix
        ./nax/shell.nix
        #./nax/secrets/nix-access-token.nix
        inputs.agenix.nixosModules.default
        #./nax/screenshare.nix

        #Packages
        ./nax/packages/packages.nix
        figma-linux.nixosModules.default
        nix-flatpak.nixosModules.nix-flatpak
        nix-craftapps.nixosModules.default
        
        #Hardware
        ./nax/hardware.nix
        ./nax/audio.nix
        ./nax/coolercontrol/coolercontrol.nix
        ./nax/openrgb/openrgb.nix
        ./nax/printer.nix
        ./nax/gpu.nix

        #Desktop
        ./nax/desktop/desktop.nix
        ./nax/shortcuts/shortcuts.nix
        ./nax/materialshell/materialshell.nix

        #Storage
        ./nax/drives/stax.nix
        ./nax/drives/sync.nix
        ./nax/drives/xdrive.nix

        #Home Manager
        home-manager.nixosModules.home-manager
        {
          home-manager.users.nax       = ./nax/home.nix; 
          home-manager.useGlobalPkgs   = true;
          home-manager.useUserPackages = true; 
        }

        #Experiments
        ./nax/labshell/shell.nix

        #Themes
        ./nax/tty.nix
        
      ];
    };
  };
}
