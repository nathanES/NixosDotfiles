{ config, pkgs, lib, ... }:
{
    nixpkgs.config.allowUnfreePackages = [
        "steam"
        "steam-unwrapped"
    ];
    #environment.systemPackages = with pkgs; [
    #];

    programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
    };

    programs = {
        gamescope = {
            enable = true;
            capSysNice = true;
        };
    };
}
