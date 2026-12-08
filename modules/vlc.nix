{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.vlc.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables vlc";
        };
    };

    config = lib.mkIf config.myModules.vlc.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                vlc
            ];
        };
    };

}
