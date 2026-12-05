{ pkgs, lib, config, dotfiles, hostname, username, ... }:
{
    options = {
        myModules.system.alacritty.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Alacritty";
        };
    };
    config = lib.mkIf config.myModules.system.alacritty.enable {
        home-manager.users.${username} = { config, ... }:
        {
            home.packages = with pkgs; [
                alacritty
            ];

            # Alacritty configuration
            xdg.configFile."alacritty/common.toml".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/alacritty/common.toml";

            xdg.configFile."alacritty/${hostname}.toml".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/alacritty/${hostname}.toml";

            xdg.configFile."alacritty/alacritty.toml".text = ''
            [general]
            import = [
                "${config.home.homeDirectory}/.config/alacritty/common.toml",
                "${config.home.homeDirectory}/.config/alacritty/${hostname}.toml"
            ]
            '';
        };
    };
}
