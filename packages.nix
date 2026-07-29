{ pkgs, pkgs-stable, chaotic, config, inputs, lib, ... }:

{
#imports = [ inputs.noctalia-greeter.nixosModules.default ];

environment.systemPackages = (with pkgs; [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    mission-center
    lmstudio
    ananicy-rules-cachyos_git
    openal
    grimblast
    obsidian
    mpvpaper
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
    kdePackages.wacomtablet
    kdePackages.sddm-kcm
    python3
    haruna
    android-tools
    git
    rar
    pwvucontrol
    easyeffects
    p3x-onenote
    qbittorrent
    jackett
    krita
    fetch
    p7zip
    wineWow64Packages.stable
    dotnetCorePackages.sdk_9_0
    rustc
    rustup
    cargo
    libnotify
    slurp
    imagemagick
    wl-clipboard
    wl-clip-persist
    protontricks
    udiskie
    ripgrep
    protonup-rs
    alcom
    unityhub
    xivlauncher
    vscode-fhs
    fastfetch
    godot-mono
    blender
    (pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      accent = "mauve";
      font  = "Noto Sans";
      fontSize = "9";
      background = "${./assets/wallpapers/snowyforest.jpg}";
      loginBackground = true;
    })
  ]) ++ (with pkgs-stable; [
    reaper
  ]);

  programs = {
    kdeconnect.enable = true;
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

 environment.sessionVariables = {
    LOW_LATENCY_LAYER= "1";
    NIXOS_OZONE_WL = "1";
    ELECTRON_OZONE_PLATFORM_HINT = "wayland";
    XDG_MENU_PREFIX = "plasma-";
    AMD_VULKAN_ICD = "RADV";
  };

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
}
