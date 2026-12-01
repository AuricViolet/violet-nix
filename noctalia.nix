{ pkgs, inputs, lib, ... }:
{
  imports = [ inputs.noctalia-greeter.nixosModules.default ];
  
  home-manager.users.isolde = {
    imports = [ inputs.noctalia.homeModules.default ];
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      /*
      Again, the home-manager module for noctalia has scarce documentation for V5 at the time of writing, I configure it with the GUI, then extract the .TOML with 'noctalia config export > noctalia-shell.toml'.
      I then use this mess below to read it on build. A bit hacky, but it works for now. :)
      */
      settings = lib.mkForce (lib.fromTOML (builtins.readFile ./noctalia-shell.toml)); 
    };
  };
  programs.noctalia-greeter = {
    enable = true;
    settings = {
      output.name = "DP-3"; #display only on main monitor.
    }; 
  };
}
