{
  flake.homeModules.heroic =
    {
      lib,
      pkgs,
      ...
    }:
    {
      xdg.configFile =
        let
          inherit (lib) mapAttrs mkMerge;

          inherit (packages)
            proton-cachyos-bin-x86_64
            proton-cachyos-bin-x86_64-v3
            proton-ge-bin-x86_64
            vkd3d-proton
            ;

          inherit (pkgs)
            dxvk
            packages
            wineWow64Packages
            ;

          inherit (wineWow64Packages) full waylandFull;

          prefix = "heroic/tools/";
        in
        mkMerge [
          (mapAttrs
            (_: source: {
              inherit source;

              force = true;
            })
            {
              "${prefix}dxvk/dxvk-${dxvk.version}" = dxvk.bin;

              "${prefix}proton/Proton GE (Nix)" = proton-ge-bin-x86_64.steamcompattool;

              "${prefix}proton/Proton CachyOS (Nix)" = proton-cachyos-bin-x86_64.steamcompattool;

              "${prefix}proton/Proton CachyOS (x86_64-v3) (Nix)" = proton-cachyos-bin-x86_64-v3.steamcompattool;

              "${prefix}vkd3d/vkd3d-proton-${vkd3d-proton.version}" = vkd3d-proton.bin;

              "${prefix}wine/Wine (Nix)" = full;

              "${prefix}wine/Wine Wayland (Nix)" = waylandFull;
            }
          )
          (mapAttrs
            (_: text: {
              inherit text;

              force = true;
            })
            {
              "${prefix}dxvk/latest_dxvk" = "dxvk-${dxvk.version}";

              "${prefix}vkd3d/latest_vkd3d" = "vkd3d-proton-${vkd3d-proton.version}";
            }
          )
        ];
    };
}
