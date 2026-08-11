{
  inputs,
  ...
}:
let
  inherit (_meta.vkd3d-proton_3) version;

  inherit (inputs) _meta vkd3d-proton_3;

  src = vkd3d-proton_3;
in
{
  vkd3d-proton =
    {
      vkd3d-proton_3,
      lib,
      overrideCC,
      pkgsCross,
      stdenvNoCC,
    }:
    let
      inherit (lib) escapeShellArg;

      inherit (vkd3d-proton_3)
        name
        pname
        src
        version
        ;

      vkd3d-proton32 = mkVkd3dProton "i686";

      vkd3d-proton64 = mkVkd3dProton "x86_64";

      mkVkd3dProton =
        arch:
        let
          inherit (pkgsCross."mingw-msvcrt-${arch}") stdenv;
        in
        (vkd3d-proton_3.override {
          stdenv = overrideCC stdenv (
            stdenv.cc.override (base: {
              cc = base.cc.override {
                threadsCross = null;
              };
            })
          );
        }).overrideAttrs
          {
            meta = { };
          };
    in
    stdenvNoCC.mkDerivation (final: {
      inherit name pname version;

      __structuredAttrs = true;

      buildCommand = ''
        'mkdir' '-p' "''${bin}" "''${lib}" "''${out}/bin"

        'cp' ${escapeShellArg (src + "/setup_vkd3d_proton.sh")} "''${out}/bin/setup_vkd3d_proton.sh"

        'chmod' 'a+x' "''${out}/bin/setup_vkd3d_proton.sh"

        declare -rA derivations=(
          ["x32"]=${escapeShellArg vkd3d-proton32}
          ["x64"]=${escapeShellArg vkd3d-proton64}
        )

        for derivation in "''${!derivations[@]}"
        do
          for output in 'bin' 'lib'
          do
            'ln' '-s' "''${derivations["''${derivation}"]}/''${output}" "''${!output}/''${derivation}"
          done
        done
      '';

      outputs = [
        "bin"
        "lib"
        "out"
      ];

      passthru = {
        inherit vkd3d-proton32 vkd3d-proton64;
      };

      strictDeps = true;
    });

  vkd3d-proton_3 =
    {
      extraBuildInputs ? [ ],
      lib,
      pkgs,
      stdenv,
    }:
    let
      inherit (lib) const;

      inherit (pkgs) vkd3d-proton;
    in
    (vkd3d-proton.override {
      inherit stdenv;
    }).overrideAttrs
      (
        const (base: {
          inherit src version;

          buildInputs = (base.buildInputs or [ ]) ++ extraBuildInputs;
        })
      );
}
