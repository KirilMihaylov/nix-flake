{
  lib,
  ...
}:
let
  inherit (lib) mkOption types;

  inherit (types) enum;
in
{
  flake.nixosModules'.desktop.options.host.desktop = mkOption {
    default = "niri";

    description = "Specifies which desktop environment should be setup.";

    type = enum [
      "hyprland"
      "niri"
      "plasma"
    ];
  };
}
