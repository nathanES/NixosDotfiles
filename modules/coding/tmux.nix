{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.coding.tmux.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables tmux";
        };
    };
    config = lib.mkIf config.myModules.coding.tmux.enable {
        environment.systemPackages = with pkgs; [
            tmux
        ];
        home-manager.users.${username} = { config, ... }:
        {
            xdg.configFile."tmux/tmux.conf".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/tmux/tmux.conf";
        };
    };
}
