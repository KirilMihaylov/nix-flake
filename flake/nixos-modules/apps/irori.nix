{
  flake.nixosModules'.irori =
    {
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib) toList;

      inherit (pkgs.packages) irori;
    in
    {
      environment.systemPackages = toList irori;
    };
}
