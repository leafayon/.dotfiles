{ config, ... }: {
  module = {
    "battery" = {
      states = {
        state-100 = 100;
        state-75 = 75;
        state-45 = 45;
        state-25 = 25;
        state-10 = 10;
      };

      format = "{capacity}% ~ {icon}";
      format-time = "{H}h{M}";
      format-icons = ["" "" "" "" ""];
      tooltip-format = "{timeTo} | {power}w";
    };
  };

  style = ''
    #battery {
      padding: 10px;

      border-bottom: ${toString config.theme.borderSize}px solid transparent;

      color: ${config.theme.colors.text};
    }

    #battery.state-100 {
      border-bottom-color: ${config.theme.colors.blue};
    }
    #battery.state-75 {
      border-bottom-color: ${config.theme.colors.green};
    }
    #battery.state-45 {
      border-bottom-color: ${config.theme.colors.yellow};
    }
    #battery.state-25 {
      border-bottom-color: ${config.theme.colors.orange};
    }
    #battery.state-10 {
      border-bottom-color: ${config.theme.colors.red};
    }
  '';
}
