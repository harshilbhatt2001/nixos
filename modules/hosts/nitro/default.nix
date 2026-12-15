{
  self,
  inputs,
  ...
}: {
  # Acer Nitro AN515-57 laptop: i7-11800H (Tiger Lake iGPU) + RTX 3050 Ti.
  flake.nixosConfigurations.nitro = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      desktop
      development
      fish
      nix-ld
      laptop
      intelDrivers
      nvidiaDrivers
      steam
      nitroHardware
      nitroConfiguration
    ];
  };
}
