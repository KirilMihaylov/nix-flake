{
  self,
  ...
}:
{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (builtins) path;

      inherit (config) host programs systemd;

      inherit (host) desktop terminal;

      inherit (lib)
        attrNames
        const
        escape
        escapeRegex
        foldl'
        getExe
        getExe'
        mapAttrs
        mkIf
        mkMerge
        readDir
        readFileType
        ;

      inherit (packages) fuzzel;

      inherit (pkgs)
        hyprshutdown
        packages
        nautilus
        xdg-desktop-portal-hyprland
        ;

      inherit (programs) noctalia;

      escapedPath = escape [
        "\\"
        "\""
      ];

      escapedExePath = pkg: escapedPath (getExe pkg);

      hyprlandConfig = path {
        name = "source";

        path = self + "/files/config/hyprland";
      };

      listFiles =
        keyPath: readPath:
        if readFileType readPath == "directory" then
          let
            contents = readDir readPath;
          in
          foldl' (
            accumulator: fileName: accumulator // (listFiles "${keyPath}/${fileName}" "${readPath}/${fileName}")
          ) { } (attrNames contents)
        else
          {
            ${keyPath} = readPath;
          };

      loginctl = getExe' systemd.package "loginctl";

      mkIfHyprland = mkIf (desktop == "hyprland");
    in
    mkIfHyprland {
      environment = {
        etc = mkMerge [
          (mapAttrs (const (source: {
            inherit source;
          })) (listFiles "hyprland" hyprlandConfig))
          {
            "hyprland/.luarc.json".source = path {
              name = ".luarc.json";

              path = self + "/.luarc.json";
            };

            "hyprland/globals.lua".text = ''
              APP_LAUNCHER_BINARY = "${escapedExePath fuzzel}"

              FILE_EXPLORER_BINARY = "${escapedExePath nautilus}"

              LOGINCTL_BINARY = "${escapedPath loginctl}"

              NOCTALIA_BINARY = "${escapedExePath noctalia.package}"

              TERMINAL_BINARY = "${escapedExePath terminal}"
            '';

            "hyprland/permissions/xdg-desktop-portal.lua".text = ''
              hl.permission({
                binary = "${escapedPath (escapeRegex "${xdg-desktop-portal-hyprland}/libexec/.xdg-desktop-portal-hyprland-wrapped")}",
                mode = "allow",
                type = "screencopy",
              })
            '';
          }
        ];

        sessionVariables.HYPRLAND_CONFIG = "/etc/hyprland/hyprland.lua";

        systemPackages = [
          hyprshutdown
        ];
      };

      programs = {
        hyprland.enable = true;

        hyprlock.enable = true;
      };

      services = {
        displayManager.defaultSession = "hyprland";

        hypridle.enable = true;
      };
    };
}
