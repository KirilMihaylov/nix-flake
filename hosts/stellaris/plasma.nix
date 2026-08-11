{
  lib,
  ...
}:
let
  inherit (lib) mkForce;
in
{
  specialisation."KDE Plasma".configuration.host.desktop = mkForce "plasma";
}
