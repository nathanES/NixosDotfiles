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
                        "framework" = { id = "UT5CWQO-MG6JKZO-HP24K3K-ZRMWSGA-LFMBPCD-FG4HI4L-7H33AGZ-FYTICQX"; };
                        "fiio" = { id = "2YKL5XT-OV5ZKB4-IT2DXYV-C4NQTH4-QE5MI67-43WJOTW-AX3WRIG-YYQCCQC"; };
                        "samsung" = { id = "ZVHGVV2-3C2KCRC-7KMJWTD-YWK52E6-RN3PE2I-JRLEBYE-RBKTGG4-BYEB4QC"; };
                        "desktop" = { id = "F536YUR-6TR3EPR-R5APYJ6-25C7J7I-JGDDMR5-TTUHDDD-E3GTS6P-C4YGRAA"; };
                    };
                    folders = {
                        Music = {
                            path = "${config.home.homeDirectory}/Music";
                            devices = [ "framework" "samsung" "fiio" "desktop"];
                        };
                        Orgfiles = {
                            path = "${config.home.homeDirectory}/orgfiles";
                            devices = [ "framework" "samsung" "desktop"];
                        };
                        Book = {
                            path = "${config.home.homeDirectory}/Book";
                            devices = [ "framework" "samsung" "desktop"];
                        };
                    };
                };
            };
        };
    };
}
