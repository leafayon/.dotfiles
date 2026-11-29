{ self, ... }: {
  flake.wrappers.swaync = { config, wlib, ... }: {
    imports = [
      wlib.wrapperModules.swaynotificationcenter

      self.nixosModules.theme
    ];

    settings = {
      positionX = "center";
      positionY = "top";

      timeout = 10;
      timeout-low = 10;
      timeout-critical = 0;

      notification-window-preferred-output = "DP-1";
      notification-window-width = 1000;
      notification-window-height = 500;

      control-center-preferred-output = "DP-1";
      control-center-positionX = "right";
      control-center-positionY = "top";
      control-center-margin-top = 15;
      control-center-margin-right = 10;
      fit-to-screen = false;

      notification-grouping = false;
      hide-on-action = true; # Hides the control-center when clicking on notification action.

      widgets = [
        "title"
        "notifications"
      ];
    };

    stylesheet = ''''
      + import ./_styles/default.nix { inherit config; }
      + import ./_styles/controlcenter.nix { inherit config; }

      + import ./_styles/title-widget.nix { inherit config; };
  };
}
