let
  inherit (import ./.tack) flake-compat nixpkgs;
in
(import flake-compat {
  src = import ./tracked-source.nix (import (nixpkgs + "/lib"));
}).outputs.nixosConfigurations
