{
  flake.nixosModules'.tuxedo-hardware =
    {
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib) toList;

      pkg = pkgs.packages.tuxedo-control-center;
    in
    {
      environment.systemPackages = toList pkg;

      hardware.tuxedo-drivers.enable = true;

      systemd = {
        packages = toList pkg;

        services = {
          tccd.wantedBy = toList "multi-user.target";

          tccd-sleep.wantedBy = toList "sleep.target";
        };
      };

      services = {
        dbus.packages = toList pkg;

        udev.packages = toList pkg;
      };
    };
}
