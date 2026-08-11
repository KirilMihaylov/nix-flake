{
  inputs,
  ...
}:
let
  inherit (_meta.tuxedo-control-center) version;

  inherit (inputs) _meta tuxedo-control-center;

  src = tuxedo-control-center;
in
{
  tuxedo-control-center =
    {
      buildNpmPackage,
      copyDesktopItems,
      electron,
      git,
      lib,
      libayatana-appindicator,
      makeBinaryWrapper,
      makeDesktopItem,
      nodejs,
      pkg-config,
      python3,
      systemd,
    }:
    let
      inherit (lib)
        escapeShellArg
        escapeShellArgs
        getExe
        getExe'
        makeBinPath
        makeLibraryPath
        optionalString
        ;

      npmDepsHash = optionalString (
        version == "3.2.0"
      ) "sha256-FNA9lmfCHQwwJZfm38brTyb0zYt6TNSC7EBC4xzfwpQ=";
    in
    buildNpmPackage (final: {
      inherit npmDepsHash src version;

      buildInputs = [
        systemd.dev
      ];

      buildPhase = ''
        runHook preBuild

        npm run build-electron

        npx node-gyp rebuild --release

        npx tsc -p './src/service-app'

        cp './src/package.json' './dist/tuxedo-control-center/service-app/package.json'

        mkdir -p './dist/tuxedo-control-center/service-app/native-lib'

        npm run esbuild-service-prod

        npm run build-ng-prod

        npm run copy-files

        runHook postBuild
      '';

      desktopItems = [
        (makeDesktopItem {
          categories = [
            "System"
          ];

          comment = "An application helping you to tune your TUXEDO";

          desktopName = "TUXEDO Control Center";

          exec = "tuxedo-control-center";

          icon = "tuxedo-control-center";

          keywords = [
            "TCC"
          ];

          name = "tuxedo-control-center";
        })
      ];

      env = {
        ELECTRON_SKIP_BINARY_DOWNLOAD = "1";

        NG_CLI_ANALYTICS = "false";

        npm_config_nodedir = toString nodejs;
      };

      forceGitDeps = true;

      installPhase = ''
        runHook preInstall

        (
          app="$out/lib/tuxedo-control-center"

          mkdir -p "$app" "$out/bin"

          cp -R 'dist/tuxedo-control-center/.' "$app"

          npm prune --omit=dev --no-save

          cp -R 'node_modules' "$app/node_modules"

          mkdir -p "$app/data/service"

          makeBinaryWrapper ${escapeShellArg (getExe nodejs)} "$app/data/service/tccd" \
            --add-flags "$app/service-app/service-app/esbuild.js" \
            --prefix 'PATH' ':' ${
              escapeShellArg (makeBinPath [
                systemd
              ])
            }

          makeBinaryWrapper ${escapeShellArg (getExe electron)} "$out/bin/tuxedo-control-center" \
            --add-flags "$app" \
            --set 'ELECTRON_FORCE_IS_PACKAGED' '1' \
            --prefix 'LD_LIBRARY_PATH' ':' ${
              escapeShellArg (makeLibraryPath [
                libayatana-appindicator
              ])
            }

          install -Dm644 'src/dist-data/tccd.service' -t "$out/lib/systemd/system"

          install -Dm644 'src/dist-data/tccd-sleep.service' -t "$out/lib/systemd/system"

          install -Dm644 'src/dist-data/com.tuxedocomputers.tccd-service.policy' -t "$out/share/polkit-1/actions"

          install -Dm644 'src/dist-data/com.tuxedocomputers.tomte-access.policy' -t "$out/share/polkit-1/actions"

          install -Dm644 'src/dist-data/com.tuxedocomputers.tccd-dbus.conf' -t "$out/share/dbus-1/system.d"

          install -Dm644 'src/dist-data/99-webcam.rules' -t "$out/lib/udev/rules.d"

          install -Dm644 'src/dist-data/com.tuxedocomputers.tcc-gui.metainfo.xml' -t "$out/share/metainfo"

          install -Dm644 'src/dist-data/tuxedo-control-center_256.svg' \
            "$out/share/icons/hicolor/scalable/apps/tuxedo-control-center.svg"

          install -Dm644 'src/dist-data/tuxedo-control-center-tray.desktop' -t "$out/etc/xdg/autostart"
        )

        runHook postInstall
      '';

      makeCacheWritable = true;

      nativeBuildInputs = [
        copyDesktopItems
        git
        makeBinaryWrapper
        pkg-config
        python3
      ];

      npmDepsFetcherVersion = 2;

      npmFlags = [
        "--ignore-scripts"
      ];

      pname = "tuxedo-control-center";

      postPatch = ''
        substituteInPlace \
          'src/common/classes/TccPaths.ts' \
          'src/dist-data/tccd.service' \
          'src/dist-data/com.tuxedocomputers.tccd-service.policy' \
          'src/dist-data/99-webcam.rules' \
          --replace-fail '/opt/tuxedo-control-center/resources/dist/tuxedo-control-center' \
                         "$out/lib/tuxedo-control-center"

        substituteInPlace 'src/dist-data/99-webcam.rules' \
          --replace-fail '/usr/bin/python3' ${escapeShellArg (getExe python3)}

        substituteInPlace 'src/dist-data/tccd-sleep.service' \
          --replace-fail '/bin/bash -c "systemctl stop tccd"' ${
            escapeShellArg (escapeShellArgs [
              (getExe' systemd "systemctl")
              "stop"
              "tccd"
            ])
          } \
          --replace-fail '/bin/bash -c "systemctl start tccd"' ${
            escapeShellArg (escapeShellArgs [
              (getExe' systemd "systemctl")
              "start"
              "tccd"
            ])
          }

        substituteInPlace 'src/dist-data/tuxedo-control-center-tray.desktop' \
          --replace-fail '/opt/tuxedo-control-center/tuxedo-control-center' 'tuxedo-control-center'

        substituteInPlace 'build-src/format_files.sh' \
          --replace-fail 'chmod 0755 dist/tuxedo-control-center/data/service/tccd' ""
      '';
    });
}
