{ ... }: {
  flake.nixosModules.tardisConfiguration = { lib, pkgs, ... }: {
    security.polkit.enable = true;
    fonts.packages = [
      pkgs.jetbrains-mono
      pkgs.font-awesome
    ];
    security.pki.certificateFiles = [/home/leaf/.dotfiles/data/root.crt];
    services.openssh.enable = true;
    programs.firefox.enable = true;
    programs.ssh.startAgent = true;
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    nixpkgs.config.allowUnfree = true;
    system.stateVersion = "26.11";
  };
}
