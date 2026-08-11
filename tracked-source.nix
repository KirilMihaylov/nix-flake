lib:
let
  inherit (lib.fileset) gitTracked toSource;

  root = ./.;
in
toSource {
  inherit root;

  fileset = gitTracked root;
}
