{
  self,
  ...
}:
let
  inherit (self.lib) wrapBinary;
in
{
  git =
    {
      config-values ? { },
      git,
      lib,
      pkgs,
    }:
    let
      inherit (lib)
        attrNames
        concat
        foldl'
        flip
        ;
    in
    wrapBinary pkgs git (
      foldl' (flip (
        key:
        flip concat [
          "-c"
          "${key}=${config-values.${key}}"
        ]
      )) [ ] (attrNames config-values)
    );
}
