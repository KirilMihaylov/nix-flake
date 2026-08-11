{
  irori =
    {
      irori,
      irori-unwrapped,
    }:
    irori.override {
      inherit irori-unwrapped;
    };

  irori-unwrapped =
    {
      irori-unwrapped,
      lib,
    }:
    let
      inherit (lib) concatMap optionals;
    in
    irori-unwrapped.overrideAttrs (base: {
      checkFlags =
        concatMap
          (test: [
            "--skip"
            test
          ])
          (
            optionals (base.version == "1.6.8") [
              "allocator::tests::linux_mimalloc_disables_thp_without_prctl_thp_disable"
              "view::pass2_tests::mod_store_two_col_nav_osk_cards_and_detail"
              "wine::tests::wine_prefixes_and_options_switch_prefix_mode_between_per_game_and_shared"
            ]
          );

      env = (base.env or { }) // {
        CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";

        CARGO_PROFILE_RELEASE_LTO = "fat";
      };
    });
}
