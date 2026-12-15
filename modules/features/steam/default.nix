{...}: {
  # Steam through nixpkgs' FHS wrapper (programs.steam), not a wrapped
  # package: it needs the module's 32-bit graphics, udev rules for
  # controllers and firewall bits. Windows-only games (EU5) run on Proton —
  # enable it per game or globally in Steam > Settings > Compatibility;
  # GE-Proton shows up there as an extra choice.
  flake.nixosModules.steam = {pkgs, ...}: {
    programs.steam = {
      enable = true;
      extraCompatPackages = [pkgs.proton-ge-bin];
      # winetricks for a game's Proton prefix (missing runtimes/fonts).
      protontricks.enable = true;
    };
    hardware.steam-hardware.enable = true;
    hardware.graphics.enable32Bit = true;

    # `gamemoderun %command%` in a game's launch options: CPU governor and
    # niceness while the game runs.
    programs.gamemode.enable = true;
  };
}
