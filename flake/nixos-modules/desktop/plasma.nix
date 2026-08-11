{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (config.host) desktop;

      inherit (lib) mkForce mkIf;

      mkIfPlasma = mkIf (desktop == "plasma");
    in
    mkIfPlasma {
      programs.chromium.enablePlasmaBrowserIntegration = mkForce false;

      services.desktopManager.plasma6 = {
        enable = true;

        enableQt5Integration = true;
      };
    };
}
