{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config) host programs systemd;

      inherit (host) desktop;

      inherit (lib) mkIf mkOption types;

      inherit (pkgs.packages) niri-config;

      inherit (programs) niri noctalia;

      etcPath = "niri/config.kdl";

      isNiri = desktop == "niri";

      mkIfNiri = mkIf isNiri;
    in
    {
      config = mkIfNiri {
        environment = {
          etc.${etcPath}.source = niri-config.override {
            inherit (host) terminal;

            inherit (niri) extraConfig;

            noctalia = noctalia.package;

            systemd = systemd.package;
          };

          sessionVariables.NIRI_CONFIG = "/etc/${etcPath}";
        };

        programs.niri.enable = true;

        services.displayManager.defaultSession = "niri";

        xdg.portal.extraPortals = with pkgs; [
          xdg-desktop-portal-gnome
          xdg-desktop-portal-gtk
        ];
      };

      options.programs.niri.extraConfig = mkOption {
        default = "";

        description = "Extra configuration lines to be appended to the base configuration.";

        type = types.str;
      };
    };
}
