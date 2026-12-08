{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.system.unzip.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables unzip";
        };
    };
    config = lib.mkIf config.myModules.system.unzip.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                unzip
            ];
        };
    };
}
