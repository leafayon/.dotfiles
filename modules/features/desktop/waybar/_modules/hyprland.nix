{ config, ... }: {
  module = {
    "hyprland/workspaces" = {
      show-special = true;
      special-visible-only = true;

      format = "{icon}";
      format-icons = {
        default = "";
        special = "";

        "1" = "";
        "2" = "";
        "3" = "";
        "4" = "";
        "6" = "";
        "7" = "";
        "9" = "";
      };
    };
  };

  style = ''
    #workspaces button {
      /* Vertical/Horizontal */
      padding: 0 5px;

      color: ${config.theme.colors.text};
    }

    #workspaces button label {
      font-size: calc(${toString config.theme.fontSize}px+4px);
    }

    #workspaces button:first-child {
      padding-left: 0;
    }

    #workspaces button:last-child {
      padding-right: 0;
    }

    #workspaces button:hover {
      color: ${config.theme.colors.hover};
    }

    #workspaces button.active,
    #workspaces button.visible {
      color: ${config.theme.colors.green};
    }

    #workspaces button.urgent {
      color: ${config.theme.colors.urgent};
    }

    #workspaces button.special {
      color: ${config.theme.colors.special};
    }
  '';
}