{ withSystem, ... }: {
  flake.nixosModules.nix = { config, ... }: {
    nix = {
      settings = {
        keep-outputs = false;
        keep-derivations = false;

        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };
    };

    nixpkgs = {
      pkgs = withSystem config.nixpkgs.hostPlatform.system ({ pkgs, ... }: pkgs);
    };
  };

  flake.nixosModules.pkgsUnstable = { config, ... }: {
    _module.args.pkgsUnstable = withSystem config.nixpkgs.hostPlatform.system (
      { pkgsUnstable, ... }: pkgsUnstable
    );
  };
}
