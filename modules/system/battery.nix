{ lib, config, ... }:
{
    options = {
        myModules.system.battery.enable = lib.mkOption {
          type = lib.types.bool;
          default = false;
          description = "Enables battery";
        };
    };
    config = lib.mkIf config.myModules.system.battery.enable {
        services.upower.enable = true;
    };
}
