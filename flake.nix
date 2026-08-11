{
  description = "NixOS system configuration flake.";

  outputs =
    {
      self,
    }:
    let
      inherit (inputs.flake-parts.lib) mkFlake;

      inputs = import ./.tack;
    in
    mkFlake
      {
        inputs = inputs // {
          self = self // {
            inputs = self.inputs or { } // inputs;
          };
        };
      }
      (
        {
          lib,
          ...
        }:
        let
          inherit (lib)
            filesystem
            filter
            flip
            hasSuffix
            pipe
            ;
        in
        {
          imports = pipe ./tracked-source.nix [
            (flip import lib)
            (flake: flake + "/flake")
            filesystem.listFilesRecursive
            (filter (hasSuffix ".nix"))
          ];
        }
      );
}
