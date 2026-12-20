{ self, inputs, ... }: {
  flake.nixosModules.commonCollection = { pkgs, ... }: {
    imports = [
      inputs.sops-nix.nixosModules.sops

      self.nixosModules.pkgsUnstable

      self.nixosModules.locale
      self.nixosModules.nix
      self.nixosModules.sops
      self.nixosModules.systemdboot
      self.nixosModules.theme

      self.wrappers.foot.install
      self.wrappers.git.install
      self.wrappers.helix.install
      self.wrappers.hyprland.install
      self.wrappers.nh.install
      self.wrappers.swaync.install
      self.wrappers.waybar.install
      self.wrappers.yazi.install
    ];

    wrappers = {
      git.enable = true;
      helix.enable = true;
      nh.enable = true;
      yazi.enable = true;
    };

    environment.systemPackages = [
      pkgs.btop
      pkgs.fastfetch
      pkgs.gnumake
      pkgs.lazygit
    ];
  };
}
