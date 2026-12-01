{ pkgs, pkgs-stable, chaotic, config, inputs, lib, ... }:
{
/*
  The environment.systemPackages is a list of packages installed system-wide.
*/
environment.systemPackages = (with pkgs;[
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default # Imports the noctalia-greeter NixOS module, it's declared in flake.nix, which is why we can use it here.
    mission-center
    piper
    ananicy-rules-cachyos_git
    openal
    dnsmasq
    grimblast
    obsidian
    mpvpaper
    linux-wallpaperengine
    ffmpeg
    vesktop
    kdePackages.spectacle
    clang
    clang-tools
    pciutils
    kdePackages.kcalc
    low-latency-layer
    hyprpolkitagent
    egl-wayland
    yabridge
    yabridgectl
    oreo-cursors-plus
    kdePackages.sddm-kcm
    haruna
    android-tools
    protonup-qt
    git
    rar
    pwvucontrol
    easyeffects
    p3x-onenote
    blanket
    prismlauncher
    parabolic
    qbittorrent
    jackett
    krita
    fetch
    appimage-run
    p7zip
    wineWow64Packages.stable
    dotnetCorePackages.sdk_9_0
    libnotify
    slurp
    wl-clipboard
    wl-clip-persist
    protontricks
    alcom
    impression
    ripgrep
    shotcut
    vkbasalt
    gearlever
    age
    gpu-screen-recorder-ui
    sops
    llama-cpp-vulkan
    unityhub
    xivlauncher
    vscode-fhs
    fastfetch
    godot-mono
    blender
    (pkgs.catppuccin-sddm.override { # I have this set for SDDM but I use noctalia-greeter, so this is just here in case I want to use SDDM in the future.
      flavor = "mocha";
      accent = "mauve";
      font  = "Noto Sans";
      fontSize = "9";
      background = "${./assets/wallpapers/snowyforest.jpg}";
      loginBackground = true;
    })
    solaar
  ]) ++ (with pkgs-stable; [ # Declares packages that I want to revert to stable versions of, if the unstable version is broken or has an annoying bug.
# insert stable pkgs
  ]);
  programs = {
    appimage.enable = true;
    appimage.binfmt = true;
    appimage.package = pkgs.appimage-run.override { extraPkgs = pkgs: [
      pkgs.icu
      pkgs.libxcrypt-legacy
      pkgs.fuse 
      #pkgs.python312
      #pkgs.python312Packages.torch
    ]; };
    #virt-manager.enable = true;
    bash.shellAliases = {
      switch = "sudo nixos-rebuild switch";
    };
    gpu-screen-recorder.enable = true;
    obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        obs-vaapi
     ];
    };
    hyprland.enable = true;
    hyprland.withUWSM = true;
    gamescope.enable = true;
    gamemode.enable = true;
    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
      gamescopeSession = {
          enable = true;
        };
    };
    xwayland.enable = true;
    firefox.enable = true;
    dconf.enable = true;
    partition-manager.enable = true;
};
/*
  These are environment variables that are set system-wide. Fun fact: You can add proton env vars here as well.
*/
 environment.sessionVariables = {
    LOW_LATENCY_LAYER= "1";
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    XDG_MENU_PREFIX = "plasma-";
    AMD_VULKAN_ICD = "RADV";
  };

# extra fonts required for some apps to display text correctly.
  fonts = {
    fontconfig.cache32Bit = true;
    fontconfig.enable = true;
    packages = with pkgs; [
      font-awesome_4
      dejavu_fonts
      liberation_ttf
      noto-fonts
      corefonts
      nerd-fonts.mononoki
      ];
  };
  #virtualisation.docker.enable = true;
  #virtualisation.libvirtd = {
  #enable = true;
  #qemu.vhostUserPackages = with pkgs; [ virtiofsd ];
#};
}
