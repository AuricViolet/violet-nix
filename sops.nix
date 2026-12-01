{ pkgs, pkgs-stable, chaotic, config, inputs, lib, sops-nix, ... }:
{
  sops.age.keyFile = "/home/isolde/.config/sops/age/keys.txt";
  sops.secrets.open-webui-env = {
    sopsFile = ./secrets/open-webui.yaml;
  };
  sops.secrets.SEARX_SECRET_KEY = {
    sopsFile = ./secrets/searxng.yaml;
  };
}