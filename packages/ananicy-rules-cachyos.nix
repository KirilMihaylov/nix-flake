{
  inputs,
  ...
}:
let
  inherit (_meta.cachyos-ananicy-rules) version;

  inherit (inputs) _meta cachyos-ananicy-rules;

  src = cachyos-ananicy-rules;
in
{
  ananicy-rules-cachyos =
    {
      ananicy-rules-cachyos,
    }:
    ananicy-rules-cachyos.overrideAttrs {
      inherit src version;
    };
}
