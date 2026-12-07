{
  specialisation.nixos-test.configuration = {
    nix.settings = {

      auto-allocate-uids = true;
      extra-sandbox-paths = [ "/dev/net" ];
      experimental-features = [
        "auto-allocate-uids"
        "cgroups"
      ];
      use-cgroups = true;
      system-features = [
        "uid-range"
        "devnet"
      ];
    };
  };
}
