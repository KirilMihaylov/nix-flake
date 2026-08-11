{
  flake.nixosModules'.desktop =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.host) terminal;

      inherit (lib)
        getExe
        getName
        mkIf
        mkOption
        toList
        types
        ;

      inherit (pkgs) formats kitty;

      generateTOML = (formats.toml { }).generate;

      mkIfTerminalIs = name: mkIf (getName terminal == name);
    in
    {
      config.environment = {
        etc = {
          "alacritty/alacritty.toml" = mkIfTerminalIs "alacritty" {
            source = generateTOML "alacritty.toml" {
              window.opacity = 0.4;
            };
          };

          "xdg/kitty/kitty.conf" = mkIfTerminalIs "kitty" {
            text = ''
              background_opacity 0.6

              shell_integration no-rc
            '';
          };
        };

        sessionVariables.TERMINAL = getExe terminal;

        systemPackages = toList terminal;
      };

      options.host.terminal = mkOption {
        default = kitty;

        description = "Sets the host's preferred terminal emulator.";

        type = types.package;
      };
    };
}
