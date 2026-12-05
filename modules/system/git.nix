{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.system.git.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Git";
        };
    };
    config = lib.mkIf config.myModules.system.git.enable {
        home-manager.users.${username} = { config, ... }:
        {
            home.packages = with pkgs; [
                git
            ];

            # Git Configuration
            xdg.configFile."git/config".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/git/config";
        };
    };
}
