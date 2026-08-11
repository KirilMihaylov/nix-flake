{
  self,
  ...
}:
let
  inherit (self.lib) wrapBinary;
in
{
  ungoogled-chromium =
    {
      pkgs,
      ungoogled-chromium,
    }:
    wrapBinary pkgs
      (ungoogled-chromium.override {
        enableWideVine = true;
      })
      [
        "--gtk-version=4"
        "--profile-directory=Default"
      ];
}
