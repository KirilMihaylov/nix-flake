{
  flake.nixosModules'.graphics-amd =
    {
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib) toList;

      inherit (pkgs) lact;
    in
    {
      environment.systemPackages = toList lact;

      hardware.amdgpu = {
        initrd.enable = true;

        overdrive.enable = true;
      };
    };
}
