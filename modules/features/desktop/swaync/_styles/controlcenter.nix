{ config, ... }:

''
.control-center {
  background-color: ${config.theme.colors.background};

  border: ${toString config.theme.borderSize}px solid ${config.theme.colors.border};
}
''