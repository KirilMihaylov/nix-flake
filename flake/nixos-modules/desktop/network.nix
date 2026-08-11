{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (config) host networking;

      inherit (host) desktop;

      inherit (lib) elem;

      inherit (networking.networkmanager) enable;

      isWm = elem desktop [
        "hyprland"
        "niri"
      ];
    in
    {
      programs.nm-applet.enable = isWm && enable;
    };
}
