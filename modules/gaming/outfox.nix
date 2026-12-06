{ pkgs, config, lib, username, ... }:
let
  outfoxWithIcon = pkgs.symlinkJoin {
    name = "outfox-with-icon";
    paths = [ pkgs.outfox ];
    postBuild = ''
      # Replace the symlinked applications folder with a real directory so we can edit the .desktop file
      rm -rf $out/share/applications
      mkdir -p $out/share/applications
      cp ${pkgs.outfox}/share/applications/*.desktop $out/share/applications/
      chmod +w $out/share/applications/*.desktop

      # Inject the Icon= line right after [Desktop Entry]
      substituteInPlace $out/share/applications/*.desktop \
        --replace-fail '[Desktop Entry]' $'[Desktop Entry]\nIcon=${pkgs.outfox}/share/OutFox/Docs/Luadoc/of-small-icon.png'
    '';
  };
in
{
    options = {
        myModules.gaming.outfox.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.myModules.gaming.enable;
          description = "Enables OutFox";
        };
    };

    config = lib.mkIf config.myModules.gaming.outfox.enable {
        nixpkgs.config.allowUnfreePackages = [
            "outfox"
        ];

        home-manager.users.${username}.home.packages =  [
            outfoxWithIcon
        ];
    };
}
