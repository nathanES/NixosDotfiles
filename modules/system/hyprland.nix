{ pkgs, config, lib, dotfiles, username, hostname, ... }:
{
    options = {
        myModules.system.hyprland.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Hyprland";
        };
    };
    config = lib.mkIf config.myModules.system.hyprland.enable {
        programs.hyprland = {
            enable = true;
            xwayland.enable = true;
        };

        programs.bash.loginShellInit = ''
            if [ "$(tty)" = "/dev/tty1" ] && [ -z "$HYPRLAND_INSTANCE_SIGNATURE" ]; then
                exec start-hyprland
            fi
        '';

        environment.systemPackages = with pkgs; [
            # Hyprland Preriquisite
            kitty
        ];

        home-manager.users.${username} = { config, ... }:
        {
            # Hyprland Config
            xdg.configFile."hypr/common.lua".source  = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/hypr/common.lua";

            xdg.configFile."hypr/${hostname}.lua".source  = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/hypr/${hostname}.lua";

            xdg.configFile."hypr/hyprland.lua".text = ''
            require("common")
            require("${hostname}")
            '';
        };
    };

}
