{
  flake.nixosModules'.discord =
    {
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib) elem getName toList;

      inherit (pkgs) discord;
    in
    {
      environment.systemPackages = toList (
        discord.override {
          withOpenASAR = true;
        }
      );

      host.allowUnfree.predicates = toList (
        pkg:
        elem (getName pkg) [
          "discord"
          "discord-unwrapped"
        ]
      );
    };
}
