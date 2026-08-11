{
  flake.nixosModules'.ananicy =
    {
      pkgs,
      ...
    }:
    let
      inherit (packages) ananicy-rules-cachyos;

      inherit (pkgs) ananicy-cpp packages;
    in
    {
      services.ananicy = {
        enable = true;

        package = ananicy-cpp;

        rulesProvider = ananicy-rules-cachyos;
      };
    };
}
