{ pkgs, lib, config, username, ... }:
{
    options = {
        myModules.coding.lsp.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables lsp";
        };
    };
    config = lib.mkIf config.myModules.coding.lsp.enable {
        home-manager.users.${username} = { ... }:
        {
            home.packages = with pkgs; [
                lua-language-server
                stylua
                nixd
                gopls
                markdownlint-cli
            ];
        };
    };
}
