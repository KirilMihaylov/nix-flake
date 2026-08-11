{
  flake.nixosModules'.power-management =
    {
      lib,
      ...
    }:
    let
      inherit (lib) mkDefault mkOverride;
    in
    {
      powerManagement.cpuFreqGovernor = mkDefault "ondemand";

      services = {
        power-profiles-daemon.enable = mkOverride 999 false;

        tlp = {
          enable = mkOverride 999 false;

          settings = {
            CPU_BOOST_ON_BAL = 1;

            CPU_BOOST_ON_PRF = 1;

            CPU_BOOST_ON_SAV = 0;

            CPU_ENERGY_PERF_POLICY_ON_BAL = "balance_power";

            CPU_ENERGY_PERF_POLICY_ON_PRF = "performance";

            CPU_ENERGY_PERF_POLICY_ON_SAV = "power";

            CPU_HWP_DYN_BOOST_ON_BAL = 1;

            CPU_HWP_DYN_BOOST_ON_PRF = 1;

            CPU_HWP_DYN_BOOST_ON_SAV = 0;

            CPU_MAX_PERF_ON_BAL = 80;

            CPU_MAX_PERF_ON_PRF = 100;

            CPU_MAX_PERF_ON_SAV = 60;

            CPU_MIN_PERF_ON_PRF = 0;

            CPU_MIN_PERF_ON_BAL = 0;

            CPU_MIN_PERF_ON_SAV = 0;

            CPU_SCALING_GOVERNOR_ON_BAL = "powersave";

            CPU_SCALING_GOVERNOR_ON_PRF = "performance";

            CPU_SCALING_GOVERNOR_ON_SAV = "powersave";

            CPU_SCALING_MAX_FREQ_ON_BAL = 0;

            CPU_SCALING_MAX_FREQ_ON_PRF = 0;

            CPU_SCALING_MAX_FREQ_ON_SAV = 0;

            CPU_SCALING_MIN_FREQ_ON_BAL = 0;

            CPU_SCALING_MIN_FREQ_ON_PRF = 0;

            CPU_SCALING_MIN_FREQ_ON_SAV = 0;

            PLATFORM_PROFILE_ON_BAL = "balanced";

            PLATFORM_PROFILE_ON_PRF = "performance";

            PLATFORM_PROFILE_ON_SAV = "low-power";

            RESTORE_THRESHOLDS_ON_BAT = 1;

            START_CHARGE_THRESH_BAT0 = 75;

            STOP_CHARGE_THRESH_BAT0 = 80;

            TLP_AUTO_SWITCH = 0;

            TLP_PERSISTENT_DEFAULT = 0;

            TLP_PROFILE_AC = "PRF";

            TLP_PROFILE_BAT = "SAV";

            TLP_PROFILE_DEFAULT = "PRF";
          };
        };

        tuned = {
          enable = mkDefault true;

          ppdSupport = mkDefault false;
        };

        upower.enable = true;
      };
    };
}
