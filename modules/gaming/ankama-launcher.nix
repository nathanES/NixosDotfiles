{ pkgs, lib, config, username, ... }:
let 
    pname = "ankama-launcher";
    version = "1.0.0";
    src = pkgs.fetchurl {
        url = "https://download.ankama.com/launcher/full/linux";
        hash = "sha256-FBse1Ux9oRgIz3uGJxWRQ309QIXOYiO0/Eo3Byi9wos="; #lib.fakeHash; # Write hash after first run
        curlOptsList = [
            "-A"
            "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
        ];
    };
    appimageContents = pkgs.appimageTools.extract { inherit pname version src; };
    ankama-launcher = pkgs.appimageTools.wrapType2 {
        inherit pname version src;

        extraInstallCommands = ''
            install -m 444 -D ${appimageContents}/zaap.desktop $out/share/applications/${pname}.desktop
            install -m 444 -D ${appimageContents}/zaap.png $out/share/icons/hicolor/512x512/apps/${pname}.png
            substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun' 'Exec=${pname}'
            cp -r ${appimageContents}/usr/share/icons $out/share/
        '';
    };
in
{
    options = {
        myModules.gaming.ankama-launcher.enable = lib.mkOption {
          type = lib.types.bool;
          default = config.myModules.gaming.enable;
          description = "Enables Ankama Launcher";
        };
    };

    config = lib.mkIf config.myModules.gaming.ankama-launcher.enable {
        home-manager.users.${username}.home.packages = [
            ankama-launcher
        ];
    };
}
