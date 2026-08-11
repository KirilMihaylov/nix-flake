let
  name = "flake-repl";
in
{
  ${name} =
    {
      lib,
      writeShellApplication,
    }:
    let
      inherit (lib) escapeShellArg;

      script = ''
        with (import <nixpkgs/lib>).fileset;
        let
          root = ./.;

          self = import <flake-compat> {
            inherit src;
          };

          src = toSource {
            inherit root;

            fileset = gitTracked root;
          };
        in
        self.outputs // {
          inherit self;
        }'';
    in
    writeShellApplication {
      inherit name;

      text = ''exec nix repl --expr ${escapeShellArg script} "$@"'';
    };
}
