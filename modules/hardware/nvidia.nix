{ config, pkgs, lib, ... }:

{
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaSettings = true;

    package = config.boot.kernelPackages.nvidiaPackages.production;
    # package = config.boot.kernelPackages.nvidiaPackages.latest;

    open = false;
    # open = true;
  };

  # Display manager/DE is selected by desktop modules; keep Wayland true if GDM is used.
  services.xserver.displayManager.gdm.wayland = true;

  nixpkgs.config.allowUnfree = true;
}
