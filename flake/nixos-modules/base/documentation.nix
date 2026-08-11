{
  flake.nixosModules'.base =
    {
      pkgs,
      ...
    }:
    let
      inherit (pkgs) man-pages man-pages-posix;
    in
    {
      documentation = {
        dev.enable = true;

        doc.enable = true;

        enable = true;

        info.enable = true;

        man.enable = true;

        nixos = {
          checkRedirects = true;

          enable = true;

          includeAllModules = true;

          options.warningsAreErrors = true;
        };
      };

      environment.systemPackages = [
        man-pages
        man-pages-posix
      ];
    };
}
