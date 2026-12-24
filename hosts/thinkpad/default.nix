{ hostname, ... }:
{
    imports = [
        ./hardware-configuration.nix
    ];

    networking.hostName = hostname;

    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    system.stateVersion = "26.05"; # NEVER delete this line

    myModules = {
        syncthing.enable = true;
        gaming.enable = true;
        system = {
            nvidia.enable = true;
            battery.enable = true;
        };
    };
}

