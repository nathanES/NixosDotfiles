{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.video.anime-cli.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables ani-cli";
        };
    };

    config = lib.mkIf config.myModules.video.anime-cli.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                ani-cli
            ];
        };
    };

}
