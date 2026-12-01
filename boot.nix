{ config, pkgs, inputs, lib, chaotic, ... }:

{ 
  boot.kernel.sysctl = {
  "fs.inotify.max_user_watches" = 524288; #stops annoying terminal spam about inotify watches being too low.
  "fs.inotify.max_user_instances" = 512;
};
  boot = {
    kernel.sysctl = {
      "net.core.default_qdisc" = "cake"; #cake is a better queuing discipline than the defaultQ, it can help with latency and packet loss.
      "net.ipv4.tcp_congestion_control" = "bbr"; #bbr is a better congestion control algorithm than the default cubic, it can help with latency and packet loss.
      "vm.swappiness" = 10;
      "vm.vfs_cache_pressure" = 50;
      "vm.dirty_background_ratio" = 5;
      "vm.dirty_ratio" = 10;
    };
    kernelModules= ["amdgpu" "tcp_bbr"];
    kernelPackages = 
      pkgs.linuxPackages_latest;#cachyos.cachyOverride
        #{ cachyVars = pkgs.linuxPackages_cachyos.kernel.cachyConfig.cachyVars // { "_processor_opt" = "GENERIC_V4"; }; };
    kernelParams = ["usbcore.autosuspend=-1" "boot.shell_on_fail" "pcie_aspm=off" "udev.log_priority=3" "rd.systemd.show_status=auto" "preempt=full" "amd_pstate=active"]; # small tweaks to make it easier to troubleshoot boot issues.
      loader = {
        systemd-boot.enable = false;
        limine.enable = true; # Switches to limine for generations and booting, has more features that systemd-boot.
        systemd-boot.consoleMode = "max"; #fullscreens on widescreen monitors.
        limine.maxGenerations = 3;
        efi.canTouchEfiVariables = true;
      };
    };
}