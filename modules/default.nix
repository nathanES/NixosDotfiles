{ username, home, ... }:
{
    home-manager.users.${username} = {
        home.username = username;
        home.homeDirectory = home;
        home.stateVersion = "26.05";
    };

    imports = [
        ./coding
        ./gaming
        ./system
        ./anime.nix
        ./qutebrowser.nix
        ./mpv.nix
        ./vlc.nix
    ];
}
