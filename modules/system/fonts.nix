{ pkgs, lib, config, ... }:
{
    options = {
        myModules.system.fonts.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables Fonts";
        };
    };
    config = lib.mkIf config.myModules.system.fonts.enable {
        fonts.packages = with pkgs; [
            nerd-fonts.jetbrains-mono
        ];
    };
}
