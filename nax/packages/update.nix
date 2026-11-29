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
    autoBuild       = true;
    checkFrequency  = "weekly";
    checkTime       = "06:00";
    directory       = "/etc/nixos";
  };

}