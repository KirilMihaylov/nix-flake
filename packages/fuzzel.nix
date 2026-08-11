{
  self,
  ...
}:
let
  inherit (self.lib) wrapBinary;
in
{
  fuzzel =
    {
      fuzzel,
      fuzzel-config,
      pkgs,
    }:
    wrapBinary pkgs fuzzel [
      "--config"
      fuzzel-config
    ];

  fuzzel-config =
    {
      formats,
    }:
    (formats.ini { }).generate "fuzzel-config.ini" {
      main = {
        dpi-aware = "auto";

        fields = "name,exec,filename,generic";

        show-actions = "yes";

        use-bold = "yes";
      };
    };
}
