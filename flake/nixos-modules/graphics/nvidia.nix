{
  flake.nixosModules'.graphics-nvidia =
    {
      lib,
      ...
    }:
    let
      inherit (lib) mkDefault toJSON toList;
    in
    {
      boot.initrd.kernelModules = [
        "nvidia"
        "nvidia_modeset"
        "nvidia_uvm"
        "nvidia_drm"
      ];

      environment = {
        etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text =
          toJSON {
            rules = toList {
              pattern = {
                feature = "procname";

                matches = "niri";
              };

              profile = "Limit free buffer pool on Wayland compositors";
            };

            profiles = toList {
              name = "Limit free buffer pool on Wayland compositors";

              settings = toList {
                key = "GLVidHeapReuseRatio";

                value = 0;
              };
            };
          };

        sessionVariables.__GLX_VENDOR_LIBRARY_NAME = "nvidia";
      };

      hardware.nvidia = {
        branch = mkDefault "latest";

        dynamicBoost.enable = mkDefault true;

        modesetting.enable = mkDefault true;

        nvidiaPersistenced = mkDefault true;

        nvidiaSettings = mkDefault true;

        open = mkDefault true;

        powerManagement.enable = mkDefault true;
      };

      services.xserver.videoDrivers = [
        "nvidia"
      ];
    };
}
