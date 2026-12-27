{
  pkgs,
  lib,
  config,
  ...
}:
let
  wireshark-dev = pkgs.wireshark.overrideAttrs (old: rec {
    version = "5.0.0";
    src = pkgs.fetchFromGitLab {
      owner = "wireshark";
      repo = "wireshark";
      rev = "v${version}";
      hash = "sha256-ho5bhOO64uE0C7wQuhX0tedfoBxnof8knuEmMMXy9C0=";
    };
  });
in
{
  config = lib.mkIf config.modules.packages.enable {
    assertions = [
      {
        assertion = lib.versionOlder pkgs.wireshark.version wireshark-dev.version;
        message = "nixpkgs wireshark is now ${pkgs.wireshark.version} (>= ${wireshark-dev.version}): remove the wireshark-dev override in nixosModules/packages/cli.nix and use pkgs.wireshark";
      }
    ];
    programs.wireshark.enable = true;
    programs.wireshark.package = wireshark-dev;

    environment.systemPackages = with pkgs; [
      bash
      tmux
      git
      git-lfs
      curl
      htop
      btop
      dua
      wget
      unzip
      ripgrep
      tcpdump
      wireshark-dev
      fastfetch
      cmatrix
      ffmpeg
      cava
      yazi
      zip
      glab
      gh
      openssl
      nmap
      traceroute
      arp-scan
      iperf3
      ngrep
      tcpflow
      mtr
      iw
      wavemon
      netcat-openbsd
      avahi
      socat
      ethtool
      nvme-cli
    ];
  };
}
