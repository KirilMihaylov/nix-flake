{
  flake.nixosModules'.steam =
    {
      pkgs,
      ...
    }:
    let
      inherit (pkgs.packages) proton-cachyos-bin-x86_64 proton-cachyos-bin-x86_64-v3 proton-ge-bin-x86_64;
    in
    {
      programs.steam = {
        enable = true;

        extraCompatPackages = [
          proton-cachyos-bin-x86_64
          proton-cachyos-bin-x86_64-v3
          proton-ge-bin-x86_64
        ];

        protontricks.enable = true;
      };
    };
}
