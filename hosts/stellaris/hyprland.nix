{
  lib,
  ...
}:
let
  inherit (lib) mkForce;
in
{
  specialisation.Hyprland.configuration.host.desktop = mkForce "hyprland";
}
