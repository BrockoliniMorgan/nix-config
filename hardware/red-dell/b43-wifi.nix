{
  networking.enableB43Firmware = true;
  nixpkgs.config.allowUnfreePackages = [
    "b43-firmware"
  ];
}
