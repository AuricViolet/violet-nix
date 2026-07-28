{ config, pkgs, inputs, lib, chaotic, ... }:
{
  
security.rtkit.enable = true;
xdg.portal.enable = true;
xdg.portal.config = {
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
      "default.clock.quantum" = 32;
      "default.clock.min-quantum" = 32;
      "default.clock.max-quantum" = 32;
      };
    };
  };
};
}
