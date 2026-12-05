{ lib, config, ... }:
{
    options = {
        myModules.system.ssh.enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enables ssh";
        };
    };
    config = lib.mkIf config.myModules.system.ssh.enable {
        # Enable the OpenSSH daemon.
        # Used to connect remotely to the host
        services.openssh.enable = true;

        # Open SSH key store
        # Used to save Github password for example after first prompt
        programs.ssh = {
            startAgent = true;
            extraConfig = ''
                AddKeysToAgent yes
            '';
        };
    };
}
