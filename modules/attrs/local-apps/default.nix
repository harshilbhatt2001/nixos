{self, ...}: {
  # Composition: local, open-source desktop apps that work offline / on the
  # LAN, no accounts or cloud services.
  flake.nixosModules.localApps = {pkgs, ...}: {
    imports = with self.nixosModules; [
      localsend # AirDrop-style file sharing over the LAN
    ];

    environment.systemPackages = with pkgs; [
      handy # offline speech-to-text
      wtype # handy types its transcription with this on Wayland
      # spotifast # native Spotify client with local playback + Connect
    ];
  };
}
