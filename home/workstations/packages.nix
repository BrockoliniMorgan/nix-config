{ pkgs, ... }:
{
  programs.alacritty.enable = true;
  programs.prismlauncher.enable = true;
  programs.rofi.enable = true;
  programs.zathura.enable = true;
  programs.waybar.enable = true;
  services.batsignal.enable = true;
  services.mako.enable = true;
  wayland.windowManager.hyprland.enable = true;
  wayland.windowManager.hyprland.package = null;
  wayland.windowManager.hyprland.portalPackage = null;

  home.packages = with pkgs; [
    kicad
    vesktop
  ];
}
