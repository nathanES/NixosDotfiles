{ pkgs, lib, config, dotfiles, username, ... }:
{
    options = {
        myModules.system.bash.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables bash";
        };
    };
    config = lib.mkIf config.myModules.system.bash.enable {
        home-manager.users.${username} = { config, ... }: 
        {
            programs.bash = {
                enable = true;
                shellAliases = {
                    nrs = "sudo nixos-rebuild switch --flake $HOME/NixosDotfiles#$(hostname)";
                    nrt = "sudo nixos-rebuild test --flake $HOME/NixosDotfiles#$(hostname)";
                    vim = "nvim";
                    vi = "nvim";
                };
                initExtra = ''
                  if [ -f "${dotfiles}/config/bash/bashrc" ]; then
                    source "${dotfiles}/config/bash/bashrc"
                  fi
                '';
            };
            programs.starship = {
                enable = true;
                enableBashIntegration = true;
            };
        };
    };
}
