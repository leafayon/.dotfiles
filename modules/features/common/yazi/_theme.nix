{ config, ... }: {
  app = {
    overall = { bg = config.theme.colors.background; };
  };

  which = {
    border = { fg = config.theme.colors.border; };
  };

  confirm = {
    border = { fg = config.theme.colors.border; };
  };

  spot = {
    border = { fg = config.theme.colors.border; };
  };

  pick = {
    border = { fg = config.theme.colors.border; };
  };

  input = {
    border = { fg = config.theme.colors.border; };
  };

  cmp = {
    border = { fg = config.theme.colors.border; };
  };

  tasks = {
    border = { fg = config.theme.colors.border; };
  };

  help = {
    border = { fg = config.theme.colors.border; };
  };
}
