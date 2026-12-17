{ pkgs, ... }:
{
  workstation.enable = true;
  programs.hyprland.enable = true;
  programs.steam.enable = true;
  services.pipewire.enable = true;
  services.pipewire.pulse.enable = true;
  services.displayManager.ly.enable = true;
  services.libinput.enable = true;

  documentation.nixos.enable = false;

  fonts.packages = [ pkgs.nerd-fonts.martian-mono ];

  environment.systemPackages = with pkgs; [
    brave
    brave-origin
    pwvucontrol
    wl-clipboard

    # Screenshot tools
    grim
    slurp
  ];
}
