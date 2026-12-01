{ config, lib, inputs, pkgs, home-manager, ... }:
{
  /*
    This nix file along with declaring some things, also imports some other home-manager based nix files for plasma-manager and hyprland.
  */
  imports = [
    ./hyprlandlua.nix
    ./plasma.nix
  ];
  home.stateVersion = "26.05"; # Your Home Manager state version
  home.username = "isolde";    # your user

# Packages here are only installed in the isolde user environment, not system-wide. I could have used them for these packages.
  home.packages = with pkgs; [ 
    #waybar
    cava 
    evtest
  ];
  home.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Hyprland";
    QS_ICON_THEME = "kora";
  };
  xdg.configFile."vkBasalt/vkBasalt.conf".text = ''
  effects = cas

  # CAS (Contrast Adaptive Sharpening) Tuning
  casSharpness = 0.2

  # Limits vkBasalt to processing ONLY the final swapchain frame presentation
  reshadeTexturePath = ""
  reshadeIncludePath = ""
  depthCapture = false

  # Change toggle key from 'Home' if it conflicts with game binds (e.g., to 'End' or 'Insert')
  toggleKey = Home
  '';
  xdg.enable = true;
  home.pointerCursor.enable = true;
  programs = {
    kitty = {
      enable = true;
      settings = {
        confirm_os_window_close = "0"; # Stops asking to confirm when closing the window.
        remember_window_size = "no";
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
