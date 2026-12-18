{
  ExtensionUpdate = true;
  ExtensionSettings = {
    # uBlock Origin
    "uBlock0@raymondhill.net" = {
      installation_mode = "force_installed";

      private_browsing = true;
    };

    # Bitwarden
    "{446900e4-71c2-419f-a6a7-df9c091e268b}".installation_mode = "force_installed";

    # Free Game Claimer (https://github.com/spin311/epic-free-games-claim)
    "{116f2aed-395e-42cd-8bf1-1b221519911d}".installation_mode = "force_installed";

    # FrankerFaceZ
    "frankerfacez@frankerfacez.com".installation_mode = "force_installed";

    # TwitchNoSub
    "TwitchNoSub" = {
      installation_mode = "force_installed";

      install_url = "https://github.com/besuper/TwitchNoSub/releases/download/0.9.3/TwitchNoSub-firefox-0.9.3.xpi";
    };

    # SponsorBlock
    "sponsorBlocker@ajay.app".installation_mode = "force_installed";
  };
}
