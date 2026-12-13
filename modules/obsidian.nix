{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.obsidian.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables obsidian";
        };
    };

    config = lib.mkIf config.myModules.obsidian.enable {
        nixpkgs.config.allowUnfreePackages = [
            "obsidian"
        ];
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                obsidian
            ];
        };
    };
}
