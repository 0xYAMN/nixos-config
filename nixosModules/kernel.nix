{
  lib,
  config,
  pkgs,
  ...
}:
{
  options.modules.kernel.latest = lib.mkEnableOption "the latest kernel from nixpkgs instead of the default one";

  config = {
    boot.kernelPackages = lib.mkIf config.modules.kernel.latest pkgs.linuxPackages_latest;

    boot.extraModprobeConfig = ''
      options hid_apple fnmode=2
    '';

    boot.kernelParams = [
      "randomize_kstack_offset=on"
      "slab_nomerge"
      "vsyscall=none"
      "page_poison=on"
    ];

    boot.kernel.sysctl = {
      "fs.protected_fifos" = 2;
      "fs.protected_hardlinks" = 1;
      "fs.protected_regular" = 2;
      "fs.protected_symlinks" = 1;
    };

    boot.blacklistedKernelModules = [
      "af_802154"
      "appletalk"
      "atm"
      "ax25"
      "dccp"
      "decnet"
      "econet"
      "ipx"
      "n-hdlc"
      "netrom"
      "p8022"
      "p8023"
      "psnap"
      "rds"
      "rose"
      "sctp"
      "tipc"
      "x25"
    ];
  };
}
