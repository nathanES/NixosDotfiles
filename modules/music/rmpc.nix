{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.music.rmpc.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables rmpc";
        };
    };

    config = lib.mkIf config.myModules.music.rmpc.enable {
        home-manager.users.${username} = { config, ... }:
        {
            home.packages =  with pkgs; [
                rmpc
                playerctl
            ];
                #programs.rmpc.enable = true;
            services.mpd = {
                enable = true;
                musicDirectory = "${config.home.homeDirectory}/Music";
                network.listenAddress = "127.0.0.1";
                extraConfig = ''
                  auto_update "yes"
                  audio_output {
                    type "pipewire"
                    name "PipeWire Sound Server"
                  }
                '';
            };
            services.mpd-mpris.enable = true;

            xdg.configFile."rmpc/config.ron".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/rmpc/config.ron";
        };
    };
}
