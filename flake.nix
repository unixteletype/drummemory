{
  description = "Drummemory website";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    flake-parts.url = "github:hercules-ci/flake-parts/63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
  };
  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "aarch64-darwin" "x86_64-linux" ];
      perSystem = { pkgs, config, ... }: {
        packages.default = pkgs.buildNpmPackage {
          pname = "drummemory";
          version = "0.1.0";
          src = pkgs.lib.cleanSource ./.;
          npmDepsHash = "sha256-CAg2clo+JboeGgEwBHOBBEOQ+Pkdr0iJl2kYQWEh0NY=";
          nodejs = pkgs.nodejs_24;
          NEXT_TELEMETRY_DISABLED = "1";
          nativeBuildInputs = [ pkgs.makeWrapper ];
          preBuild = "npm run typecheck";
          installPhase = ''
            runHook preInstall
            mkdir -p "$out/lib/site" "$out/bin"
            cp -r .next/standalone/. "$out/lib/site/"
            mkdir -p "$out/lib/site/.next"
            cp -r .next/static "$out/lib/site/.next/"
            cp -r public "$out/lib/site/"
            makeWrapper ${pkgs.nodejs_24}/bin/node "$out/bin/site" \
              --run 'cd "''${SITE_RUNTIME_DIR:-'"$out"'/lib/site}"' \
              --set NEXT_TELEMETRY_DISABLED 1 --add-flags server.js
            runHook postInstall
          '';
        };
        checks.runtime = pkgs.runCommand "drummemory-runtime-check" {
          nativeBuildInputs = [ pkgs.curl pkgs.coreutils pkgs.gnugrep ];
        } ''
          bash ${./tests/check-runtime.sh} ${config.packages.default} drummemory.com 31991
          touch "$out"
        '';
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.nodejs_24 ];
          NEXT_TELEMETRY_DISABLED = "1";
        };
        formatter = pkgs.nixfmt;
      };
    };
}
