{ ... }: {
  flake.nixosModules.entertainmentCollection = { pkgs, ... }: {
    environment.systemPackages = [
      pkgs.steam
    ];
  };
}
