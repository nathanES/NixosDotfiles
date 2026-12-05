{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.coding.language.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables programming language";
        };
    };
    config = lib.mkIf config.myModules.coding.language.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                go
                lua
                python3
            ];
        };
    };
}
