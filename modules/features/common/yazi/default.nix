{ self, ... }: {
  flake.wrappers.yazi = { config, wlib, ... }: {
    imports = [
      wlib.wrapperModules.yazi

      self.nixosModules.theme
    ];

    settings = {
      theme = import ./_theme.nix { inherit config; };
      yazi = import ./_yazi.nix;
    };
  };
}
