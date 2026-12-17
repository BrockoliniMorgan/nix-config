{ lib, config, ... }:
let
  cfg = config.workstation;
in
{
  options = {
    workstation = {
      enable = lib.mkEnableOption "Enable server";
      type = lib.mkOption {
        default = [ ];
        type = lib.types.listOf (
          lib.types.enum [
            "gamestream"
            "gameclient"
          ]
        );
      };
    };
  };
  config = lib.mkIf cfg.enable {
    services.sunshine.enable = builtins.elem "gamestream" cfg.type;
    programs.moonlight-qt.enable = builtins.elem "gameclient" cfg.type;
  };
}
