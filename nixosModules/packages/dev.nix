{
  pkgs,
  pkgsUnstable,
  lib,
  config,
  ...
}:
{
  config = lib.mkIf config.modules.packages.enable {
    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
      libusb-compat-0_1 # for tool-teensy's teensy_loader_cli_bin
      zstd # for the arm-none-eabi gcc toolchain (libzstd.so.1)
      libudev-zero # for tool-teensy's teensy_reboot (libudev.so.1)
      stdenv.cc.cc.lib
      zlib
    ];
    # J-Link: CLI tools only. Drop the bundled (insecure) Qt4 and every binary linking it.
    nixpkgs.overlays = [
      (final: prev: {
        segger-jlink =
          (prev.segger-jlink.override {
            # nixpkgs' fetchurl always resumes (`curl -C -`), and curl refuses to resume the
            # POST that SEGGER's license form needs (exit 43), so the download never starts.
            # Fetch with a plain POST instead; url and hash still come from nixpkgs.
            fetchurl =
              args:
              final.stdenvNoCC.mkDerivation {
                name = baseNameOf args.url;
                inherit (args) url;
                nativeBuildInputs = [ final.curl ];
                outputHashAlgo = null;
                outputHash = args.hash;
                impureEnvVars = lib.fetchers.proxyImpureEnvVars;
                buildCommand = ''
                  # No CA bundle in the sandbox (same as nixpkgs' fetchurl): skip TLS checks, the hash still applies.
                  insecure=
                  if ! [ -f "$SSL_CERT_FILE" ]; then insecure=--insecure; fi
                  curl --fail --location --retry 3 $insecure --data accept_license_agreement=accepted --output "$out" "$url"
                '';
              };
          }).overrideAttrs
            (old: {
              buildInputs = [ ];
              desktopItems = [ ];
              postInstall = (old.postInstall or "") + ''
                pushd $out/opt/SEGGER/JLink
                for f in *Exe; do
                  if readelf -d "$f" | grep -q 'libQt'; then
                    echo "removing Qt-linked $f"
                    rm -f -- "$f"
                  fi
                done
                rm -rf ETC # JFlash-only data
                popd
                # aliases that pointed at removed binaries
                find $out/bin -xtype l -print -delete
                # the GUI gdb server is gone, point the plain name at the CLI one
                ln -s ../opt/SEGGER/JLink/JLinkGDBServerCLExe $out/bin/JLinkGDBServer
              '';
            });
      })
    ];
    # USB access for MCUs, programmers and debug probes (ST-Link, CMSIS-DAP, FTDI, ...)
    services.udev.packages = with pkgs; [
      teensy-udev-rules
      platformio-core.udev
      openocd
      stlink
      segger-jlink
    ];
    environment.systemPackages = with pkgs; [
      # Build Tools
      gcc
      gdb
      gnumake
      pkg-config
      cmake
      clang-tools
      gtest
      lcov
      ninja
      binutils
      docker-compose
      nixd
      nil
      can-utils
      # MCU flashing / debugging
      stm32cubemx
      openocd
      stlink
      segger-jlink
      esptool
      usbutils
      # Python
      python3
      uv
      basedpyright
      # GO
      go
      gopls
      gotools
      # Tools
      pkgsUnstable.claude-code
      poppler-utils # claudes pdf handling
      qemu
      qwen-code
      opencode
      pkgsUnstable.deepseek-harness
      ollama
      # Editors
      zed-editor
      pkgsUnstable.vscode
      #
      savvycan
      pkgsUnstable.foxglove-studio
      # nix
      nixfmt
      nixfmt-tree
      nix-diff
      nix-output-monitor
    ];
  };
}
