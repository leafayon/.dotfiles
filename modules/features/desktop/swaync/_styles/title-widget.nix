{ config, ... }:

''
.widget-title {
  padding: 10px;

  color: ${config.theme.colors.text};
}

.widget-title label {
  border-bottom: ${toString config.theme.borderSize}px solid ${config.theme.colors.border}/
}

.widget-title button:hover {
  color: ${toString config.theme.colors.hover};
}
''
