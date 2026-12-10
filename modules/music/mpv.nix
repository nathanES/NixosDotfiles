{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.music.mpv.enable = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enables mpv";
        };
    };

    config = lib.mkIf config.myModules.music.mpv.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                mpv
            ];
        };
    };

}
