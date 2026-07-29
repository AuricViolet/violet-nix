{ config, pkgs, inputs, lib, chaotic, ... }:
{
  
security.rtkit.enable = true;
xdg.portal.enable = true;
xdg.portal.config = {
  hyprland = {
    default = [ "hyprland" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
  };
  common = {
    default = [ "hyprland" ];
  };
};
xdg.menus.enable = true;
xdg.mime.enable = true;
services = {
  hardware.openrgb.enable = true;
  scx.enable = true;
  dbus.enable = true;
  openssh.enable = true;
  wivrn.enable = true;
  wivrn.openFirewall = true;
  wivrn.steam.importOXRRuntimes = true;
  wivrn.highPriority = true;
  xserver.enable = true;
  libinput.enable = true;
  desktopManager.plasma6.enable = true;
  pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    jack.enable = true;
    pulse.enable = true;
    extraConfig.pipewire."92-low-latency" = {
      "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.allowed-rates" = [ 32000 44100 48000 ];
      "default.clock.quantum" = 64;
      "default.clock.min-quantum" = 64;
      "default.clock.max-quantum" = 64;
      };
    extraConfig.pipewire-pulse."93-pulse-low-latency" = {
        "pulse.properties" = {
        "pulse.min.req" = "64/48000";
        "pulse.min.quantum" = "64/48000";
        };
      };      
    };
  };
};
}
