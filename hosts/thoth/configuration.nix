{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [ ./hardware-configuration.nix ];

  # ── NVIDIA ────────────────────────────────────────────────────────────────
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    open = false; # open kernel module only supports RTX 2000+
    nvidiaSettings = true;
    # Linux 7.4 build fix, not yet in nixpkgs (NixOS/nixpkgs#607411).
    # Patch: CachyOS/kernel-patches, 7.4/misc/nvidia-580xx.
    package =
      let
        driver = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      in
      # Fails on purpose once nixpkgs touches the driver, so this gets removed.
      assert lib.assertMsg (driver.version == "580.196.07" && (driver.patches or [ ]) == [ ]) ''
        nixpkgs changed nvidiaPackages.legacy_580 (now ${driver.version}).
        Check whether it builds on Linux 7.4 without the local patch. If so, remove
        this override in hosts/thoth/configuration.nix and nvidia-580-linux-7.4.patch.
      '';
      driver
      // {
        mod = driver.mod.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ [ ./nvidia-580-linux-7.4.patch ];
        });
      };
  };

  environment.sessionVariables.MOZ_DISABLE_RDD_SANDBOX = "1";

  environment.systemPackages = with pkgs; [
    nvtopPackages.nvidia
    mission-center
  ];

  # ── NixOS modules ─────────────────────────────────────────────────────────
  modules.audio.enable = true;
  modules.bluetooth.enable = true;
  modules.bootvine.enable = true;
  modules.display.enable = true;
  modules.kernel.latest = true;
  modules.networking.enable = true;
  modules.nix.enable = true;
  modules.virtualisation.enable = true;
  modules.packages.enable = true;
  modules.packages.games.enable = true;
  services.ut161e-scpi.enable = true;

  # ── Home-manager user ─────────────────────────────────────────────────────
  home-manager.users.yamn = import ./home.nix;
}
