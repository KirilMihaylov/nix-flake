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

      inherit (lib) mkIf;

      inherit (pkgs) polkit_gnome;

      mkIfNiri = mkIf (desktop == "niri");
    in
    {
      security.polkit.enable = true;

      systemd.user.services = mkIfNiri {
        polkit-gnome = {
          after = [
            "graphical-session.target"
          ];

          description = "GNOME PolicyKit Agent";

          partOf = [
            "graphical-session.target"
          ];

          serviceConfig.ExecStart = polkit_gnome + "/libexec/polkit-gnome-authentication-agent-1";

          wantedBy = [
            "graphical-session.target"
          ];
        };
      };
    };
}
