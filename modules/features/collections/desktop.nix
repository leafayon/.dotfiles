{ self, ... }: {
  flake.nixosModules.desktopCollection = { pkgs, pkgsUnstable, ... }: {
    imports = [
      self.nixosModules.audio
      self.nixosModules.firefox
      self.nixosModules.regreet
      self.nixosModules.userLeaf
    ];

    wrappers = {
      foot.enable = true;
      hyprland.enable = true;
      swaync.enable = true;
      waybar.enable = true;
    };

    environment.systemPackages = [
      pkgsUnstable.discord-canary

      pkgs.brightnessctl
      pkgs.devenv
      pkgs.gparted
      pkgs.libnotify
      pkgs.networkmanagerapplet
      pkgs.nixd
      pkgs.openlogi
      pkgs.playerctl
      pkgs.wofi
      pkgs.xarchiver
      pkgs.zed-discord-presence
      pkgs.zed-editor
    ];
  };
}