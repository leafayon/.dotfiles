{ config, ... }:

''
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

.control-center {
  background-color: ${config.theme.colors.background};

  border: ${toString config.theme.borderSize}px solid ${config.theme.colors.border};
}
''
