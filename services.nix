{ config, pkgs, pkgs-stable, inputs, lib, chaotic, ... }:
{
hardware.bluetooth.enable = true;
security.rtkit.enable = true; #RT stands for real time, allows for low latency audio with pipewire
xdg.portal = {
  enable = true;
  extraPortals = [
    pkgs.xdg-desktop-portal-hyprland
    pkgs.xdg-desktop-portal-gtk
  ];
  config = {
    hyprland = {
      default = [ "hyprland" "gtk" ]; # Tells hyprland to use the hyprland XDG portal, then to fallback to GTK if hyprland is not available. Helpful for some apps that don't work well with hyprland's portal.
        "org.freedesktop.impl.portal.FileChooser" = [ "kde" ]; # Tells the file chooser dialogue to use Dolphin instead of GTK's file chooser dialogue, its ass and sometimes just opens a terminal.
  };
  common = {
    default = [ "hyprland" ];
  };
};
};
xdg.menus.enable = true;
xdg.mime.enable = true;
services.lact.enable = true;
services.libinput.mouse.accelProfile = "flat";

systemd.services.open-webui.serviceConfig = {
  User = "isolde";
  Group = "users";
};
services.open-webui = {
  package = pkgs-stable.open-webui;
  enable = true;
  host = "0.0.0.0";
  port = 8888;
  environmentFile = config.sops.secrets."open-webui-env".path;
  environment = {
    ENABLE_SIGNUP = "false";
    OPENAI_API_BASE_URL = "http://127.0.0.1:8080/v1";
    ENABLE_RAG_WEB_SEARCH = "true";
    WEBUI_AUTH = "true";
    RAG_WEB_SEARCH_ENGINE = "searxng";
    SEARXNG_QUERY_URL = "http://[::1]:8081";
    ANONYMIZED_TELEMETRY = "False";
    DO_NOT_TRACK = "True";
    SCARF_NO_ANALYTICS = "True";
  };
};

services.tailscale.enable = true;
networking.firewall.trustedInterfaces = [ "tailscale0" ];
services.searx = {
  enable = true;
  redisCreateLocally = true;
  settings = {
    engines = [
      { name = "google"; engine = "google"; shortcut = "g"; disabled = false; }
      { name = "bing"; engine = "bing"; shortcut = "b"; disabled = false; }
      { name = "duckduckgo"; engine = "duckduckgo"; shortcut = "d"; disabled = false; }
      { name = "brave"; engine = "brave"; shortcut = "br"; disabled = false; }
      { name = "google images"; engine = "google_images"; shortcut = "goi"; categories = ["images"]; disabled = false; }
      { name = "bing images"; engine = "bing_images"; shortcut = "bi"; categories = ["images"]; disabled = false; }
    ];
    server = {
      bind_address = "::1";
      port = 8081;
      limiter = false;
      secret_key = config.sops.secrets."SEARX_SECRET_KEY".path;
    };
    outgoing = {
      request_timeout = 6.0;
      max_request_timeout = 15.0;
    };
    
    search = {
      formats = [ "html" "json" ];
      default_lang = "en";
      safe_search = 0;
      max_page = 5;
    };
  };
};
networking.firewall.enable = true;
networking.firewall.allowedTCPPorts = [ 8080 8081 8888 ];
services = {
  sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };
  hardware.openrgb.enable = true; #
  scx-loader.enable = true;
  scx-loader.config.default_sched = "scx_lavd";
  dbus.enable = true;
  openssh.enable = true;
  wivrn.enable = true;
  wivrn.package = pkgs-stable.wivrn;
  wivrn.openFirewall = true; # Helps with wireless VR
  wivrn.steam.importOXRRuntimes = true; # Imports OXR runtimes, needed for steamvr games to work properly with wivrn. Equivalent to setting PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 
  wivrn.highPriority = true;
  xserver.enable = true;
  libinput.enable = true;
  desktopManager.plasma6.enable = true;
  
  # Low-latency profile for pipewire, helpful for music production and gaming, this can be tuned using the min, default, and max quantum values. 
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
      "default.clock.quantum" = 128;
      "default.clock.min-quantum" = 32;
      "default.clock.max-quantum" = 512;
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
