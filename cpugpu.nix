{config,pkgs,pkgs-stable,lib, ... }:
{
  powerManagement.cpuFreqGovernor = "performance";
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    package   = pkgs-stable.mesa;
    package32 = pkgs-stable.pkgsi686Linux.mesa;
  };
  hardware.amdgpu.opencl.enable = true;
  hardware.cpu.amd.updateMicrocode = true;
  hardware.logitech.wireless.enable = true;
  hardware.uinput.enable = true;
  hardware.enableAllFirmware = true;
  hardware.firmware = with pkgs; [ wireless-regdb ];
  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.enableRedistributableFirmware = true;
  hardware.bluetooth.enable = true;
  services.ananicy.enable = true;
  services.ananicy.package = pkgs.ananicy-cpp;
  services.ananicy.rulesProvider = pkgs.ananicy-rules-cachyos; #Uses Cachyos rules from chaotic-nyx
}
