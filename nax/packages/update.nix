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
    autoBuild       = false;
    checkFrequency  = "weekly";
    checkTime       = "03:00";
    directory       = "/etc/nixos";
  };

}