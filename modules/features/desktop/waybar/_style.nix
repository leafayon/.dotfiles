{ config, ... }: {
  style = ''
    * {
      font-family: "${config.theme.font}", "${config.theme.fontIcon}";
      font-feature-settings: "tnum";
      font-size: ${toString config.theme.fontSize}px;
      font-weight: bold;

      margin: 0;
      padding: 0;

      border: none;
      border-radius: 0;
    }

    /* Remove default GTK hover button style */
    button:hover {
      box-shadow: none;
      text-shadow: none;
      background: none;
      transition: none;
    }

    window#waybar {
      background-color: transparent;
    }
  '';
}
