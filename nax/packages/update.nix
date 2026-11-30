{ 
  config,
  pkgs,
  inputs,
  ... 
}:

{

  imports = [ inputs.nixos-updater.nixosModules.default ];
  programs.nixos-updater = {
    enable          = true;
    autoUpdate      = true;
    autoBuild       = true;
    checkFrequency  = "weekly";
    checkTime       = "06:00";
    directory       = "/etc/nixos";
  };

  nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 14d";
};

}