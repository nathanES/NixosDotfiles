{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.system.appimage.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables AppImage";
        };
    };
    config = lib.mkIf config.myModules.system.appimage.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                appimage-run
            ];
        };
    };
}
