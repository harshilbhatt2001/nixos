{...}: {
  # LocalSend through nixpkgs' module rather than a bare package: it also
  # opens the LAN discovery/transfer port (53317 TCP+UDP) so peers can see
  # and send to this machine.
  flake.nixosModules.localsend = {
    programs.localsend = {
      enable = true;
      openFirewall = true;
    };
  };
}
