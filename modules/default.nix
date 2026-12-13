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
        ./music
        ./video
        ./qutebrowser.nix
        ./syncthing.nix
        ./obsidian.nix
    ];
}
