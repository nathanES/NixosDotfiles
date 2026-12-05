{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.coding.neovim.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Neovim";
        };
    };
    config = lib.mkIf config.myModules.coding.neovim.enable {
        home-manager.users.${username} = { config, ... }:
        {
            home.packages = with pkgs; [
                neovim
                # Preriquisite for Neovim Kickstart
                tree-sitter
                gcc
                ripgrep
                fd
                unzip
                gnumake
            ];

            home.sessionVariables = {
                EDITOR = "nvim";
            };

            xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/nvim";
        };
    };
}
