{ config, lib, pkgs, username, ... }:
{
    options = {
        myModules.system.docker.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables docker";
        };
    };
    config = lib.mkIf config.myModules.system.docker.enable {
        virtualisation.docker.enable = true;

        users.users.${username}.extraGroups = [ "docker" ];

        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                lazydocker
            ];
        };
    };
}
