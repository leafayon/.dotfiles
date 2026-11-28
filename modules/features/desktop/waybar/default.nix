{ self, ... }: {
  flake.wrappers.waybar = { config, wlib, ... }:

  let
    bars = import ./_bars.nix {};

    battery = import ./_modules/battery.nix { inherit config; };
    clock = import ./_modules/clock.nix { inherit config; };
    hyprland = import ./_modules/hyprland.nix { inherit config; };
    mpris = import ./_modules/mpris.nix { inherit config; };
    tray = import ./_modules/tray.nix { inherit config; };

    customNotification = import ./_modules/customs/notification.nix { inherit config; };
  in

  {
    imports = [
      wlib.wrapperModules.waybar

      self.nixosModules.theme
    ];

    settings = map(bar: (
      bar
        // battery.module
        // clock.module
        // hyprland.module
        // mpris.module
        // tray.module

        // customNotification.module
    )) [bars.main bars.second];

    "style.css".content = ''''
      + (import ./_style.nix { inherit config; }).style

      + battery.style
      + clock.style
      + hyprland.style
      + mpris.style
      + tray.style

      + customNotification.style;
  };
}
