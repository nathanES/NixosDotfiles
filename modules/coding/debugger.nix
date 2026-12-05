{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.coding.debugger.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables debugger";
        };
    };

    config = lib.mkIf config.myModules.coding.debugger.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                delve # Go Debugger
            ];
        };
    };
}
