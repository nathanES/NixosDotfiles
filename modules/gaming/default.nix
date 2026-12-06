{ config, lib, ... }:
{
    imports = [
        ./steam.nix
        ./ankama-launcher.nix
        ./outfox.nix
    ];

    options = {
        myModules.gaming.enable = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enables Core Gaming";
        };
    };

    config = lib.mkIf config.myModules.gaming.enable {
        programs = {
            gamescope = {
                enable = true;
                capSysNice = true;
            };
        };
    };
}
