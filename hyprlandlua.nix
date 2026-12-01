{ config, lib, pkgs, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    extraConfig = builtins.readFile ./hyprland.lua; #tells hyprland to just use the .lua file in this directory. The home-manager module for hyprland is a bit too convoluted at the moment.\
    systemd.enable = false;
  };
}

    