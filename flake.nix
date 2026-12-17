{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    impermanence = {
      url = "github:nix-community/impermanence";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      impermanence,
      disko,
      treefmt-nix,
      sops-nix,
      self,
      ...
    }@inputs:
    let
      inherit (nixpkgs) lib;
      overlays = [
        sops-nix.overlays.default
        (import ./overrides {
          inherit lib inputs;
        })
      ];
      allowUnfreePackages = [
        "steam"
        "steam-unwrapped"
      ];
      pkgs-per-system =
        system:
        import nixpkgs {
          inherit system overlays;
          config.allowUnfreePackages = allowUnfreePackages;
        };

      userName = "brock";
      workstations = {
        vivobook = "x86_64-linux";
        thinkpad = {
          system = "x86_64-linux";
          type = [ "gameclient" ];
        };
        desktop = {
          system = "x86_64-linux";
          type = [ "gamestream" ];
        };
      };
      servers = {
        nvidia-desktop = {
          system = "x86_64-linux";
          type = [
            "media"
            "nix-cache"
          ];
        };
        dell-server = {
          system = "x86_64-linux";
          type = [ "media" ];
        };
        red-dell = "x86_64-linux";
        pink-hp = {
          system = "x86_64-linux";
          type = [ "dns" ];
        };
        blue-hp = {
          system = "x86_64-linux";
          type = [ "dns" ];
        };
      };

      createSystem =
        hostName: system:
        lib.nixosSystem {
          inherit system;
          modules = [
            disko.nixosModules.disko
            impermanence.nixosModules.impermanence
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            ./hardware
            ./system
            ./home/nixos-home.nix
          ];
          specialArgs = {
            inherit inputs hostName userName;
            nixpkgsConf = {
              inherit overlays allowUnfreePackages;
            };
          };
        };

      createServer =
        hostName: value:
        let
          system = if builtins.typeOf value == "set" then value.system else value;
          type = if builtins.typeOf value == "set" then value.type else [ ];
        in
        {
          ${hostName} = (createSystem hostName system).extendModules {
            modules = [
              ./system/servers
              {
                server = { inherit type; };
              }
            ];
          };
        };
      createWorkstation =
        hostName: value:
        let
          system = if builtins.typeOf value == "set" then value.system else value;
          type = if builtins.typeOf value == "set" then value.type else [ ];
        in
        {
          ${hostName} = (createSystem hostName system).extendModules {
            modules = [
              ./system/workstations
              ./home/workstations/nixos-home.nix
              {
                workstation = { inherit type; };
              }
            ];
          };
        };

      treefmtEval = treefmt-nix.lib.evalModule (pkgs-per-system "x86_64-linux") {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
      };

      allSystems = (pkgs-per-system "x86_64-linux").linkFarm "all-systems" (
        lib.attrsets.concatMapAttrs (name: value: {
          ${name} = value.config.system.build.toplevel;
        }) self.nixosConfigurations
      );
    in
    {
      nixosConfigurations =
        with lib.attrsets;
        concatMapAttrs createWorkstation workstations // concatMapAttrs createServer servers;

      formatter.x86_64-linux = treefmtEval.config.build.wrapper;
      packages.x86_64-linux = {
        default = allSystems;
        inherit allSystems;
        pkgs = self.nixosConfigurations.thinkpad.pkgs;
      };
    };
  nixConfig = {
    extra-substituters = [ "https://cache.brockjmorgan.dev" ];
  };
}
