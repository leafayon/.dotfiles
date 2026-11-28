{ config, ... }: {
  module = {
    "clock" = {
      interval = 1;

      timezone = "Europe/Paris";

      format = "{:L%a %d %b %Y @ %H:%M:%S}";
      tooltip-format = "{calendar}";

      calendar = {
        mode = "year";
        mode-mon-col = 4;

        weeks-pos = "left";

        format = {
          months = "{}";
          days = "{}";
          weeks = "w{}";
          weekdays = "{}";
          today = "{}";
        };
      };
    };
  };

  style = ''
    #clock {
      padding: 10px;

      border-bottom: ${toString config.theme.borderSize}px solid ${config.theme.colors.border};

      color: ${config.theme.colors.text};
    }
  '';
}