{
  self,
  ...
}:
{
  scx-rustscheds =
    {
      lib,
      scx,
    }:
    let
      inherit (builtins) path;

      inherit (lib.filesystem) listFilesRecursive;
    in
    scx.rustscheds.overrideAttrs (
      {
        patches ? { },
        postInstall ? "",
        postPatch ? "",
        ...
      }:
      {
        patches =
          patches
          ++ listFilesRecursive (path {
            name = "patches";

            path = self + "/files/patches/scxtui";
          });

        postInstall = postInstall + ''
          mkdir -p "$out/share/scx"

          cp -T --update=none-fail 'services/catalog.json' "$out/share/scx/catalog.json"
        '';

        postPatch = postPatch + ''
          substituteInPlace "rust/scx_catalog/src/catalog.rs" \
            --replace-fail '/usr/share/scx/catalog.json' "$out/share/scx/catalog.json"
        '';
      }
    );
}
