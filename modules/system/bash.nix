{ lib, config, ... }:
{
    options = {
        myModules.system.bash.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables bash";
        };
    };
    config = lib.mkIf config.myModules.system.bash.enable {
        programs.bash = {
            enable = true;
            shellAliases = {
                nrs = "sudo nixos-rebuild switch --flake $HOME/NixosDotfiles#$(hostname)";
                nrt = "sudo nixos-rebuild test --flake $HOME/NixosDotfiles#$(hostname)";
                vim = "nvim";
                vi = "nvim";
            };
        };
    };
}
