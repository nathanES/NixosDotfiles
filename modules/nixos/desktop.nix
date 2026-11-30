{ pkgs, ... }:
{
    imports = [
        ./features/games.nix
        ./features/nvidia.nix
    ];
}
