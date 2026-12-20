{ ... }: {
  flake.nixosModules.entertainmentCollection = { pkgs, pkgsUnstable, ... }: {
    environment.systemPackages = [
      pkgsUnstable.kopuz

      pkgs.steam
    ];
  };
}
