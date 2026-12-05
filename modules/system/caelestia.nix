{ lib, config, dotfiles, username, caelestia-shell, ...}:
{
    options = {
        myModules.system.caelestia.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Caelestia";
        };
    };

    config = lib.mkIf config.myModules.system.caelestia.enable {
        home-manager.users.${username} = {
            imports = [
                caelestia-shell.homeManagerModules.default
            ];
            programs.caelestia = {
                enable = true;
                systemd = {
                    enable = false;
                    target = "graphical-session.target";
                    environment = [];
                };
                settings = {
                    bar.statusIcons = [
                        { id = "lockStatus"; enabled = true; }
                        { id = "network"; enabled = true; }
                        { id = "bluetooth"; enabled = true; }
                        { id = "battery"; enabled = config.myModules.system.battery.enable; }
                    ];
                    paths.wallpaperDir = "${dotfiles}/wallpapers";
                };
                cli = {
                    enable = true;
                    settings = {
                        theme.enableGtk = false;
                    };
                };
            };
        };
    };
}
