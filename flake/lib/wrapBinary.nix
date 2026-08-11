{
  flake.lib.wrapBinary =
    {
      lib,
      makeBinaryWrapper,
      stdenvNoCC,
      ...
    }:
    pkg: flags:
    let
      inherit (lib)
        concatMap
        escapeShellArg
        escapeShellArgs
        filter
        foldl'
        getExe
        join
        optionalAttrs
        ;
    in
    stdenvNoCC.mkDerivation (
      final:
      (foldl'
        (
          accumulator: name:
          optionalAttrs (pkg ? ${name}) {
            ${name} = pkg.${name};
          }
          // accumulator
        )
        {
          inherit (pkg) outputs;

          allowSubstitutes = false;

          dontBuild = true;

          dontCheck = true;

          dontConfigure = true;

          dontFixup = true;

          dontPatch = true;

          dontUnpack = true;

          installPhase = ''
            shopt -s nullglob

            mkdir "$out"

            ln -s ${escapeShellArg (pkg.out + "/")}* "$out/"

            rm "$out/bin"

            mkdir "$out/bin"

            ln -s ${escapeShellArg (pkg.out + "/bin/")}* "$out/bin/"

            ${join "\n" (
              map (
                output:
                escapeShellArgs [
                  "ln"
                  "-sT"
                  pkg.${output}
                  (placeholder output)
                ]
              ) (filter (output: output != "out") final.outputs)
            )}

            ${escapeShellArgs (
              [
                "makeBinaryWrapper"
                (getExe pkg)
                "${placeholder "out"}/bin/${final.meta.mainProgram or final.pname or final.name}"
              ]
              ++ concatMap (flag: [
                "--add-flag"
                flag
              ]) flags
            )}
          '';

          nativeBuildInputs = [
            makeBinaryWrapper
          ];
        }
        [
          "meta"
          "name"
          "passthru"
          "pname"
          "version"
        ]
      )
    );
}
