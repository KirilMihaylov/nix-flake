{
  flake.nixosModules'.reverse-engineering =
    {
      pkgs,
      ...
    }:
    let
      inherit (pkgs.packages) cutter;
    in
    {
      environment.systemPackages = [
        cutter
      ];
    };
}
