{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (config.host) desktop;

      inherit (lib) elem;

      isWm = elem desktop [
        "hyprland"
        "niri"
      ];
    in
    {
      services = {
        gvfs.enable = isWm;

        libinput.enable = true;
      };
    };
}
