{
  description = "Drummemory website";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    flake-parts.url = "github:hercules-ci/flake-parts/63bf28d1422cb81de4e64a29cb4c7b92ca5d97fc";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";
    platform = {
      url = "github:unixteletype/nixos/f6e07235eb39afaceb3f8d212e3318c05f121566";
      flake = false;
    };
  };
  outputs =
    inputs@{ flake-parts, platform, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        (import (platform + "/platform/next") {
          npmDepsHash = "sha256-2a/OrROLP5F5BS3ii0WMwq+lC/SE0KPmrCf4gurpQWI=";
        })
      ];
    };
}
