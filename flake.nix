{
    description = "My NixOs Configurations";

    inputs = {
        nixpkgs.url ="nixpkgs/nixos-unstable";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        caelestia-shell = {
            url = "github:caelestia-dots/shell";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { self, nixpkgs, home-manager, caelestia-shell, ...}:
    let 
        username = "nathan";
        home = "/home/${username}";
        dotfiles = "/${home}/NixosDotfiles";
        mkHost = { hostname, extraArgs ? {} }: nixpkgs.lib.nixosSystem {
        specialArgs = {
            inherit hostname username home dotfiles;
        } // extraArgs;
        modules = [
            ./hosts/${hostname}
            home-manager.nixosModules.home-manager
            {
                home-manager = {
                    useGlobalPkgs = true;
                    useUserPackages = true;
                    backupFileExtension = "backup";
                    extraSpecialArgs = {
                        inherit hostname username home dotfiles;
                    } // extraArgs;
                    users.${username} = {
                        imports = [
                            ./modules/home-manager/common.nix
                            ./modules/home-manager/${hostname}.nix
                        ];
                    };
                };
            }
        ];
    };
    in
    {
        nixosConfigurations = {
            framework = mkHost {
                hostname = "framework";
                extraArgs = { inherit caelestia-shell; };
            };
            desktop = mkHost {
                hostname = "desktop";
                extraArgs = { inherit caelestia-shell; };
            };
        };
    };
}
