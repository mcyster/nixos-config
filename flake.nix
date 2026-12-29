{
  description = "My NixOS configs";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    llm-agents.url = "github:numtide/llm-agents.nix";
    llm-agents.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, llm-agents, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      moaWorkModule = self.outPath + "/.private/moa/extole.nix";

      mkHost = modules:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit llm-agents; };
          modules =
            [
              home-manager.nixosModules.home-manager
              ./modules/home
              ./modules/base
              ./modules/desktop/gnome.nix
              ./modules/desktop/audio.nix
              ./modules/dev
              ./modules/games
              ./modules/services/netwatch.nix
              ./modules/services/tailscale.nix
              ./modules/services/smartd.nix
              ./modules/virtualisation/docker.nix
            ]
            ++ modules;
        };
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          deadnix
          nixfmt
          shellcheck
          shfmt
          statix
        ];
      };

      nixosConfigurations = {
        fox = mkHost [ ./hosts/fox/configuration.nix ];
        moa = mkHost [
          ./hosts/moa/configuration.nix
          (if builtins.pathExists moaWorkModule then moaWorkModule else {
            assertions = [{
              assertion = false;
              message = ''
                moa requires the local Extole configuration. Run
                ./scripts/sync-moa-work-config, then evaluate this flake as
                path:/home/mcyster/nixos-config.
              '';
            }];
          })
        ];
        roo = mkHost [ ./hosts/roo/configuration.nix ];
      };
    };
}
