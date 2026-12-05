{
  pkgs,
  lib,
  config,
  ...
}:
let
  inherit (import ../desktop/palettes.nix) render;
in
{
  options.modules.rofi.enable = lib.mkEnableOption "rofi application launcher";

  config = lib.mkIf config.modules.rofi.enable {
    home.packages = with pkgs; [ rofi ];

    # ── Rofi config ─────────────────────────────────────────────────────────────
    xdg.configFile."rofi/config.rasi".text = ''
      configuration {
        modi:           "drun,run";
        show-icons:     true;
        display-drun:   "";
        drun-display-format: "{name}";
        terminal:       "kitty";
      }
      @theme "~/.config/rofi/theme.rasi"
    '';

    # ── Rofi theme ──────────────────────────────────────────────────────────────
    xdg.configFile."rofi/theme.rasi".text = render (
      config.modules.theme.palette // { font = config.modules.theme.font.family; }
    ) ./rofi_theme.rasi;
  };
}
