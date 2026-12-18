{ ... }: {
  flake.nixosModules.firefox = { ... }: {
    programs.firefox = {
      enable = true;

      languagePacks = ["fr"];
      preferencesStatus = "locked";

      policies = {}
        // import ./_policies.nix
        // import ./_extensions.nix;

      autoConfig = import ./_autoconfig.nix;
      preferences = import ./_preferences.nix;
    };
  };
}
