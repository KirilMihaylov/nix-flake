{
  inputs,
  ...
}:
let
  inherit (_meta.nix-index) tag version;

  inherit (inputs) _meta nix-index;

  src = nix-index;
in
{
  nix-index =
    {
      nix-index,
      nix-index-unwrapped,
    }:
    nix-index.override {
      inherit nix-index-unwrapped;
    };

  nix-index-unwrapped =
    {
      aws-lc,
      nix-index-unwrapped,
      rust-stable,
      symlinkJoin,
    }:
    let
      aws-lc-linked = symlinkJoin {
        inherit (aws-lc) version;

        paths = [
          aws-lc
          aws-lc.dev
        ];

        pname = "${aws-lc.pname}-linked";
      };
    in
    nix-index-unwrapped.overrideAttrs (base: rec {
      inherit src version;

      cargoDeps = rust-stable.platform.importCargoLock {
        lockFile = src + "/Cargo.lock";
      };

      cargoHash = null;

      env.AWS_LC_SYS_SYSTEM_DIR = toString aws-lc-linked;

      meta.changelog = "https://github.com/NixOS/nix-index/blob/${tag}/CHANGELOG.md";
    });
}
