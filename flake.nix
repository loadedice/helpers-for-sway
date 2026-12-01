{
  description = "Helpers for Sway";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        sway-smart-resize = pkgs.callPackage ./package.nix { };
        default = sway-smart-resize;
      });

      checks = forAllSystems (pkgs: {
        sway-smart-resize = self.packages.${pkgs.stdenv.hostPlatform.system}.sway-smart-resize;
      });

      overlays.default = final: _prev: {
        sway-smart-resize = final.callPackage ./package.nix { };
      };

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ (pkgs.python3.withPackages (ps: [ ps.i3ipc ])) ];
        };
      });

      formatter = forAllSystems (pkgs: pkgs.nixfmt);
    };
}
