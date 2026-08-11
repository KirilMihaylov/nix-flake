{
  flake.nixosModules'.containerisation =
    {
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib) toList;

      inherit (pkgs) passt;
    in
    {
      environment.systemPackages = with pkgs; [
        ctop
        docker-buildx
        docker-compose
        docker-credential-helpers
        docker-slim
        podman-compose
        podman-desktop
        podman-tui
      ];

      virtualisation = {
        docker = {
          enable = true;

          rootless = {
            daemon.settings.dns = [
              "1.1.1.1"
              "1.2.3.4"
              "9.9.9.9"
              "8.8.8.8"
            ];

            enable = true;

            extraPackages = toList passt;

            setSocketVariable = true;
          };

          storageDriver = "overlay2";
        };

        podman.enable = true;
      };
    };
}
