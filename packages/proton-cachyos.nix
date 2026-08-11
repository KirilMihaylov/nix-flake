{
  inputs,
  ...
}:
let
  inherit (inputs) _meta;

  mkProtonCachyosOverride =
    inputName:
    {
      lib,
      proton-cachyos-bin,
    }:
    let
      inherit (lib) toList;
    in
    proton-cachyos-bin.overrideAttrs {
      inherit (_meta.${inputName}) version;

      meta.platforms = toList "x86_64-linux";

      src = inputs.${inputName};
    };
in
{
  proton-cachyos-bin-x86_64 = mkProtonCachyosOverride "proton-cachyos-bin-x64";

  proton-cachyos-bin-x86_64-v3 = mkProtonCachyosOverride "proton-cachyos-bin-x64-v3";
}
