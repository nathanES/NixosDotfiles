{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.video.vlc.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables vlc";
        };
    };

    config = lib.mkIf config.myModules.video.vlc.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                vlc
            ];
        };
    };

}
