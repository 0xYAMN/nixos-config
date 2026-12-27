{ ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # ── NixOS modules ─────────────────────────────────────────────────────────
  modules.audio.enable = true;
  modules.bluetooth.enable = true;
  modules.bootvine.enable = true;
  modules.can.enable = true;
  modules.display.enable = true;
  modules.kernel.latest = true;
  modules.networking.enable = true;
  modules.nix.enable = true;
  modules.power.enable = true;
  modules.power.turbo.battery = true;
  modules.power.platformProfile.battery = "low-power";
  modules.power.turbo.ac = true;
  modules.power.platformProfile.ac = "performance";
  modules.virtualisation.enable = true;
  modules.packages.enable = true;
  services.ut161e-scpi.enable = true;

  # ── Disk health monitoring ───────────────────────────────────────────────────────────
  services.smartd = {
    enable = true;
    autodetect = true;
    defaults.monitored = "-a -o on -S on";
    notifications.wall.enable = true;
    notifications.mail.enable = false;
  };

  # ── Firewall ──────────────────────────────────────────────────────────────
  networking.firewall.allowedUDPPorts = [ 17224 ];
  networking.firewall.interfaces.wlp2s0.allowedTCPPorts = [ 8765 ];

  # ── Home-manager user ─────────────────────────────────────────────────────
  home-manager.users.yamn = import ./home.nix;
}
