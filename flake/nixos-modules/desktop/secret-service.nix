{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (config.host) desktop;

      inherit (lib) elem mkIf;

      mkIfWm = mkIf (elem desktop [
        "hyprland"
        "niri"
      ]);
    in
    mkIfWm {
      programs.seahorse.enable = true;

      security.pam.services = {
        gdm.enableGnomeKeyring = true;

        login.enableGnomeKeyring = true;
      };

      services.gnome.gnome-keyring.enable = true;
    };
}
