{ config, lib, pkgs,  ... }:
{
    imports = [
        ./features/games.nix
    ];
    services.upower.enable = true;
}
