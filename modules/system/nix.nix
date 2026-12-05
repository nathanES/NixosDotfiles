{ lib, config, ... }:
{
    options = {
        myModules.system.nix.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Nix";
        };
    };
    config = lib.mkIf config.myModules.system.nix.enable {
        nix.settings.experimental-features = [
            "nix-command"
            "flakes"
        ];
    };
}
