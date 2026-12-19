{ ... }: {
  flake.nixosModules.sops = { pkgs, ... }: {
    sops = {
      age.keyFile = ~/.config/sops/age/keys.txt;

      defaultSopsFile = ~/.dotfiles/data/sops/secrets.yaml;

      secrets = {
        userLeafPassword = { neededForUsers = true; };
        userAdminPassword = { neededForUsers = true; };
      };
    };

    environment.systemPackages = [
      pkgs.age
      pkgs.sops
    ];
  };
}
