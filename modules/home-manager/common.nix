{ pkgs, config, lib, osConfig ? null, username, home, hostname, dotfiles, ... }:
let
    link = config.lib.file.mkOutOfStoreSymlink;
in
{
    home.username = "${username}";
    home.homeDirectory = "${home}";

    home.stateVersion = "26.05";

    imports = [
        ./programs/neovim.nix
    ];

    programs.bash = {
        enable = true;
        shellAliases = {
            nrs = "sudo nixos-rebuild switch --flake $HOME/NixosDotfiles#$(hostname)";
            nrt = "sudo nixos-rebuild test --flake $HOME/NixosDotfiles#$(hostname)";
            vim = "nvim";
            vi = "nvim";
        };
    };

    # Packages for all hosts
    home.packages = ( with pkgs; [
        wget
        curl
        alacritty
        ani-cli
        vlc
        yazi
        qutebrowser
    ]) ++ lib.optional (osConfig.virtualisation.docker.enable or false) pkgs.lazydocker;

    # ---
    # Hyprland
    # ---
    xdg.configFile."hypr/common.lua".source  = link "${dotfiles}/config/hypr/common.lua";
    xdg.configFile."hypr/${hostname}.lua".source  = link "${dotfiles}/config/hypr/${hostname}.lua";
    xdg.configFile."hypr/hyprland.lua".text = ''
    require("common")
    require("${hostname}")
    '';

    # ---
    # Git
    # ---
    xdg.configFile."git/config".source = link "${dotfiles}/config/git/config";

    # ---
    # Alacritty
    # ---
    xdg.configFile."alacritty/common.toml".source = link "${dotfiles}/config/alacritty/common.toml";
    xdg.configFile."alacritty/${hostname}.toml".source = link "${dotfiles}/config/alacritty/${hostname}.toml";
    xdg.configFile."alacritty/alacritty.toml".text = ''
    [general]
    import = [
        "${config.home.homeDirectory}/.config/alacritty/common.toml",
        "${config.home.homeDirectory}/.config/alacritty/${hostname}.toml"
    ]
    '';

    # ---
    # Qutebrowser
    # ---
    xdg.configFile."qutebrowser/config.py".source = link "${dotfiles}/config/qutebrowser/config.py";
    xdg.configFile."qutebrowser/greasemonkey".source = link "${dotfiles}/config/qutebrowser/greasemonkey";
}
