{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.host) desktop;

      inherit (lib)
        elem
        getName
        mkDefault
        mkIf
        mkMerge
        ;

      mkIfWm = mkIf (
        elem desktop [
          "hyprland"
          "niri"
        ]
      );
    in
    {
      environment.systemPackages =
        with pkgs;
        with packages;
        with kdePackages;
        mkIfWm [
          ark
          fuzzel
          kate
          kcalc
          nautilus
          wl-clipboard
        ];

      programs.gnome-disks.enable = mkIfWm true;

      xdg.mime = {
        addedAssociationsPackages =
          with pkgs;
          with kdePackages;
          [
            ark
            kate
            (mkIfWm nautilus)
          ];

        defaultApplicationsPackages =
          with pkgs;
          mkMerge [
            (
              let
                package = ark;
              in
              {
                ${getName package} = {
                  inherit package;

                  order = 50;
                };
              }
            )
            (
              let
                package = nautilus;
              in
              mkIfWm {
                ${getName package} = {
                  inherit package;

                  order = mkDefault 50;
                };
              }
            )
          ];
      };
    };
}
