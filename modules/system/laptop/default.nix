{...}: {
  # Battery-powered machines: power profiles (switchable from quickshell /
  # `powerprofilesctl`), thermald for Intel CPUs, touchpad input.
  flake.nixosModules.laptop = {
    services.power-profiles-daemon.enable = true;
    services.thermald.enable = true;
    services.libinput.enable = true;

    # Lid closed: suspend, unless on AC with an external monitor attached.
    services.logind.settings.Login = {
      HandleLidSwitch = "suspend";
      HandleLidSwitchExternalPower = "suspend";
      HandleLidSwitchDocked = "ignore";
    };
  };
}
