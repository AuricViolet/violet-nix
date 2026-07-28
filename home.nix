{ config, lib, inputs, pkgs, home-manager, ... }:
{
  imports = [
    ./hyprlandlua.nix
    ./plasma.nix
  ];
  home.stateVersion = "26.05"; # Your Home Manager state version
  home.username = "isolde";    # your user

  home.packages = with pkgs; [
    waybar
    cava
    evtest
  ];
  home.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Hyprland";
    QS_ICON_THEME = "kora";
  };
  xdg.enable = true;
  home.pointerCursor.enable = true;
  programs = {
    kitty = {
      enable = true;
      settings = {
        confirm_os_window_close = "0";
      };
    };
    
    # Shell & startup
    bash.enable = true;
    bash.bashrcExtra = "fastfetch --logo /etc/nixos/assets/avatar.png";

    };    
    gtk = {
    enable = true;
    iconTheme = {
      name = "kora";
    package = pkgs.kora-icon-theme;
  };
    };
}
