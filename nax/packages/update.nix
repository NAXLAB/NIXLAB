{ 
  config,
  pkgs,
  inputs,
  ... 
}:

{

  imports = [ inputs.nixos-updater.nixosModules.default ];
  programs.nixos-updater = {
    enable          = false;
    autoUpdate      = true;
    autoBuild       = true;
    checkFrequency  = "daily";
    checkTime       = "06:00";
    directory       = "/etc/nixos";
  };

  nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 7d";
};

}