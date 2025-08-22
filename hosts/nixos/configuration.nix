{ config, pkgs, lib, ... }:

{
  imports = [
    ../../modules/system/base.nix
    ../../modules/desktop/gnome.nix
    ../../modules/hardware/nvidia.nix
    ../../modules/services/1password.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "nixos";
}
