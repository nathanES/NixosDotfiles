{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.qutebrowser.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables qutebrowser";
        };
    };

    config = lib.mkIf config.myModules.qutebrowser.enable {
        home-manager.users.${username} = { config, ... }:
        {
            home.packages = with pkgs; [
                qutebrowser
            ];

            # Qutebrowser configuration
            xdg.configFile."qutebrowser/config.py".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/qutebrowser/config.py";

            xdg.configFile."qutebrowser/greasemonkey".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/qutebrowser/greasemonkey";
        };
    };
}
