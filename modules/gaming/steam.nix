{ config, lib, ... }:
{
    options = {
        myModules.gaming.steam.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.myModules.gaming.enable;
          description = "Enables Steam";
        };
    };

    config = lib.mkIf config.myModules.gaming.steam.enable {
        nixpkgs.config.allowUnfreePackages = [
            "steam"
            "steam-unwrapped"
        ];

        programs.steam = {
            enable = true;
            gamescopeSession.enable = true;
        };
    };
}
