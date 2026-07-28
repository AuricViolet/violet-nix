{ pkgs, inputs, lib, ... }:
{
  imports = [ inputs.noctalia-greeter.nixosModules.default ];
  
  home-manager.users.isolde = {
    imports = [ inputs.noctalia.homeModules.default ];
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = lib.mkForce (lib.fromTOML (builtins.readFile ./noctalia-shell.toml));
    };
  };
  programs.noctalia-greeter = {
    enable = true;
    settings = {
      output.name = "DP-3";
    };
  };
}
