{ self, ... }: {
  flake.nixosModules.desktopCollection = { pkgs, ... }: {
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
      pkgs.brightnessctl
      pkgs.devenv
      pkgs.discord-canary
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