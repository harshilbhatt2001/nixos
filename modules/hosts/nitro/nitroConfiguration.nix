{...}: {
  # Host-only settings: hostname, this machine's boot chain and GPU wiring.
  flake.nixosModules.nitroConfiguration = {lib, ...}: {
    networking.hostName = "nitro";

    # Release of this machine's first install; don't bump it.
    system.stateVersion = "26.11";

    # As installed: systemd-boot on nvme1n1p1, Secure Boot off. Windows lives
    # on nvme0n1 with its own ESP and is picked from the firmware boot menu.
    boot.loader.systemd-boot = {
      enable = true;
      configurationLimit = 8;
    };
    boot.loader.efi.canTouchEfiVariables = true;

    # The installer picked this zone; system/core/locale sets anton's.
    time.timeZone = lib.mkForce "Asia/Kolkata";

    # Early KMS for the iGPU, which drives the built-in panel, so plymouth
    # renders from the first frames (the nvidia modules load early too).
    boot.initrd.kernelModules = ["i915"];

    # Always-on dGPU. The eDP panel is wired to the Intel iGPU (00:02.0),
    # HDMI to the NVIDIA card (01:00.0). PRIME sync renders everything on
    # NVIDIA for X11 (the SDDM greeter); for Hyprland, aquamarine renders on
    # the first AQ_DRM_DEVICES entry, so NVIDIA goes first and frames are
    # copied to the iGPU for the panel. udev symlinks because cardN order
    # isn't stable and by-path names contain colons (the list separator).
    hardware.nvidia.prime = {
      sync.enable = true;
      intelBusId = "PCI:0@0:2:0";
      nvidiaBusId = "PCI:1@0:0:0";
    };
    services.udev.extraRules = ''
      SUBSYSTEM=="drm", KERNEL=="card[0-9]*", KERNELS=="0000:00:02.0", SYMLINK+="dri/intel-igpu"
      SUBSYSTEM=="drm", KERNEL=="card[0-9]*", KERNELS=="0000:01:00.0", SYMLINK+="dri/nvidia-dgpu"
    '';
    environment.sessionVariables.AQ_DRM_DEVICES = "/dev/dri/nvidia-dgpu:/dev/dri/intel-igpu";
  };
}
