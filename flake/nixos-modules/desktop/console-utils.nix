{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.host) desktop;

      inherit (lib) elem mkIf;

      inherit (pkgs) glib runapp;

      mkIfWm = mkIf (
        elem desktop [
          "hyprland"
          "niri"
        ]
      );
    in
    {
      environment.systemPackages = [
        (mkIfWm glib)
        runapp
      ];
    };
}
