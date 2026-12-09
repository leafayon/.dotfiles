{ ... }: {
  flake.nixosModules.regreet = { config, lib, ... }: {
    services.displayManager.regreet = {
      enable = true;

      settings = {
        skip_selection = true;

        GTK = {
          font_name = lib.mkForce "${config.theme.font} ${toString config.theme.fontSize}";
        };

        appearance = {
          greeting_msg = "Héya :p";
        };

        widget.clock = {
          format = "%a %d %b %Y @ %H:%M:%S";
        };
      };

      extraCss = import ./_style.nix { inherit config; };
    };
  };
}
