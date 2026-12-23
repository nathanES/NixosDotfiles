{ pkgs, lib, config, ... }:
{
  options = {
    myModules.system.cli-tool.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Enables core system CLI tools";
    };
  };
  config = lib.mkIf config.myModules.system.cli-tool.enable {
    environment.systemPackages = with pkgs; [
      curl
      wget
      tree
      bat
      wl-clipboard
      clipse
      jq
    ];
  };
}
