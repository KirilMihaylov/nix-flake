{
  self,
  ...
}:
{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (builtins) path;

      inherit (config.host) desktop;

      inherit (lib) elem mkIf;

      mkIfWm = mkIf (
        elem desktop [
          "hyprland"
          "niri"
        ]
      );
    in
    mkIfWm {
      environment = {
        etc."noctalia/config.toml".source = path {
          name = "source";

          path = self + "/files/config/noctalia.toml";
        };

        sessionVariables.NOCTALIA_CONFIG_HOME = "/etc/";
      };

      programs.noctalia = {
        enable = true;

        recommendedServices.enable = false;
      };
    };
}
