{ config, lib, ... }:
{
    options = {
        myModules.system.nvidia.enable = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enables Nvidia";
        };
    };
    config = lib.mkIf config.myModules.system.nvidia.enable {
        nixpkgs.config.allowUnfreePackages = [
            "nvidia-x11"
            "nvidia-settings"
            "nvidia-persistenced"
        ];
        
        hardware.graphics.enable = true;
        services.xserver.videoDrivers = [ "nvidia" ];
        hardware.nvidia.open = true;
        hardware.nvidia.modesetting.enable = true;
    };
}
