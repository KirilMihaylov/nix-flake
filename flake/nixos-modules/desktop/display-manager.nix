{
  flake.nixosModules'.desktop =
    {
      config,
      ...
    }:
    let
      inherit (config.host) desktop;

      isPlasma = desktop == "plasma";
    in
    {
      services = {
        displayManager = {
          gdm.enable = !isPlasma;

          plasma-login-manager.enable = isPlasma;
        };

        xserver.enable = false;
      };
    };
}
