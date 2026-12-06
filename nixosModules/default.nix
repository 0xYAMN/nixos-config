{ ... }: {
  imports = [
    ./base.nix
    ./boot.nix
    ./bootvine.nix
    ./kernel.nix
    ./hardware
    ./networking.nix
    ./nix.nix
    ./virtualisation.nix
    ./packages
  ];
}
