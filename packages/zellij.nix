{
  zellij =
    {
      zellij,
      zellij-unwrapped,
    }:
    zellij.override {
      inherit zellij-unwrapped;
    };

  zellij-unwrapped =
    {
      fontconfig,
      lib,
      libxkbcommon,
      vulkan-loader,
      wayland,
      zellij-unwrapped,
    }:
    let
      inherit (lib) makeLibraryPath;
    in
    (zellij-unwrapped.override {
      withWebServer = false;
    }).overrideAttrs
      (
        {
          postFixup ? "",
          ...
        }:
        {
          postFixup = postFixup + ''
            patchelf "$out/bin/zellij" --add-rpath ${
              makeLibraryPath [
                fontconfig
                libxkbcommon
                vulkan-loader
                wayland
              ]
            }
          '';
        }
      );
}
