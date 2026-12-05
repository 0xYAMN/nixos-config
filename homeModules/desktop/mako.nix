{
  lib,
  config,
  ...
}:
let
  p = config.modules.theme.palette;
in
{
  options.modules.mako.enable = lib.mkEnableOption "mako notification daemon";

  config = lib.mkIf config.modules.mako.enable {
    services.mako = {
      enable = true;

      settings = {
        # Layout
        anchor = "top-center";
        width = 480;
        margin = "12";
        padding = "12,16";
        border-size = 1;
        border-radius = 10;
        default-timeout = 5000;
        ignore-timeout = true;
        max-icon-size = 48;
        icons = true;

        font = "${config.modules.theme.font.family} 12";
        background-color = "#${p.base}";
        text-color = "#${p.text}";
        border-color = "#${p.accent}";
      };

      extraConfig = ''
        [urgency=low]
        border-color=#${p.green}

        [urgency=high]
        border-color=#${p.red}
        default-timeout=5000
      '';
    };
  };
}
