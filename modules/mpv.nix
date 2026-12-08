{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.mpv.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables mpv";
        };
    };

    config = lib.mkIf config.myModules.mpv.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                mpv
            ];
        };
    };

}
