{...}: {
  # Proprietary NVIDIA driver (Turing or newer: open kernel modules). PRIME
  # mode and bus IDs are host facts and stay in hosts/<HOST>.
  flake.nixosModules.nvidiaDrivers = {config, ...}: {
    services.xserver.videoDrivers = ["nvidia"];
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
    hardware.nvidia = {
      open = true;
      modesetting.enable = true; # required for Wayland compositors
      # Saves VRAM across suspend; without it the session comes back garbled.
      powerManagement.enable = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };

    # GLX through NVIDIA's vendor library, as Hyprland's wiki recommends.
    environment.sessionVariables.__GLX_VENDOR_LIBRARY_NAME = "nvidia";
  };
}
