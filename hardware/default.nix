{ hostName, ... }:
{
  imports = [
    ./${hostName}
    ./disko.nix
  ];
}
