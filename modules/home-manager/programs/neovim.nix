{ pkgs, config, dotfiles, ... }:
let
    link = config.lib.file.mkOutOfStoreSymlink;
in
{
    home.packages = with pkgs; [
        neovim
        # Neovim Kickstart
        tree-sitter
        gcc
        ripgrep
        fd
        unzip
        gnumake
        # Neovim Lsp
        lua-language-server
        stylua
        nixd
        go
        gopls
    ];

    home.sessionVariables = {
        EDITOR = "nvim"; # <-- Replaces defaultEditor = true
    };

    xdg.configFile."nvim".source = link "${dotfiles}/config/nvim";
}
