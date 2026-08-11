{
  inputs,
  ...
}:
let
  inherit (_meta.proton-ge-bin-x64) version;

  inherit (inputs) _meta proton-ge-bin-x64;
in
{
  proton-ge-bin-x86_64 =
    {
      lib,
      proton-ge-bin,
    }:
    let
      inherit (lib) toList;
    in
    proton-ge-bin.overrideAttrs {
      meta.platforms = toList "x86_64-linux";

      src = proton-ge-bin-x64;

      version = "GE-Proton${version}";
    };
}
