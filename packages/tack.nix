{
  inputs,
  ...
}:
let
  inherit (_meta.tack) version;

  inherit (inputs) _meta tack;

  src = tack;
in
{
  tack =
    {
      rust-stable,
      tack,
    }:
    tack.overrideAttrs {
      inherit src version;

      cargoDeps = rust-stable.platform.importCargoLock {
        lockFile = src + "/Cargo.lock";
      };

      cargoHash = null;
    };
}
