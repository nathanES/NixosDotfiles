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
        # Languages
        go
        lua
        python3
        # Neovim Lsp
        lua-language-server     # Lua Lsp
        stylua
        nixd
        gopls                   # Go Lsp
        markdownlint-cli
        # Debugger 
        delve                   # Go Debugger
    ];

    home.sessionVariables = {
        EDITOR = "nvim"; # <-- Replaces defaultEditor = true
    };

    xdg.configFile."nvim".source = link "${dotfiles}/config/nvim";
}
