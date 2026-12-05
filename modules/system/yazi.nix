{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.system.yazi.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables yazi";
        };
    };
    config = lib.mkIf config.myModules.system.yazi.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                yazi
            ];
        };
    };
}
