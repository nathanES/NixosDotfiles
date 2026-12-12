{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.syncthing.enable = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enables syncthing";
        };
    };

    config = lib.mkIf config.myModules.syncthing.enable {
        networking.firewall = {
            allowedTCPPorts = [ 22000 ];
            allowedUDPPorts = [ 22000 21027 ];
        };

        home-manager.users.${username} = { config, ... }:
        {
            services.syncthing = {
                enable = true;
                # Todo later
                #guiPasswordFile = "TODO";
                settings = { 
                    gui.user = username; 
                    devices = { 
                        "framework" = { id = "TODO"; };
                        "desktop" = { id = "TODO"; };
                        "fiio" = { id = "TODO"; };
                        "iPhone" = { id = "TODO"; };
                        "samsung" = { id = "TODO"; };
                    };
                    folders = {
                        Music = {
                            path = "${config.home.homeDirectory}/Music";
                            devices = [ "framework" "desktop" "fiio" "iPhone" "samsung" ];
                        };
                    };
                };
            };
        };
    };
}
