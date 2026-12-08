{ lib, ... }:
{
  boot.loader.grub.efiSupport = lib.mkForce false;
}
