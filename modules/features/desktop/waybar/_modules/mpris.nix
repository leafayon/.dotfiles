{ config, ... }: {
  module = {
    "mpris" = {
      #player = "feishin";
      #ignored-players = ["firefox"];

      interval = 1;

      on-click = "playerctl play-pause";
      on-click-middle = "playerctl previous";
      on-click-right = "playerctl next";
      on-scroll-up = "playerctl volume 0.01+";
      on-scroll-down = "playerctl volume 0.01-";

      tooltip = false;

      format = "{status_icon} {artist} ~ {title} [{position}/{length}]";
      status-icons = {
        playing = " ";
        paused = " |";
        stopped = " |";
      };

      artist-len = 20;
      title-len = 30;
      ellipsis = "..";
    };
  };

  style = ''
    #mpris {
      padding: 10px;

      border-bottom: ${toString config.theme.borderSize}px solid ${config.theme.colors.border};

      color: ${config.theme.colors.text};
    }

    #mpris:hover {
      color: ${config.theme.colors.hover};
    }

    #mpris.playing {
      border-bottom-color: ${config.theme.colors.active};
    }

    #mpris.paused {
      border-bottom-color: ${config.theme.colors.inactive};
    }

    #mpris.stopped {
      border-bottom-color: ${config.theme.colors.black};
    }
  '';
}