{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.system.vim.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables vim";
        };
    };
    config = lib.mkIf config.myModules.system.vim.enable {
        programs.vim = {
          enable = true;
          package = pkgs.vim-full;
          defaultEditor = true;
        };
        home-manager.users.${username} = { config, ... }:
        {
            home.file.".vimrc".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/config/vim/vimrc";
        };
    };
}

