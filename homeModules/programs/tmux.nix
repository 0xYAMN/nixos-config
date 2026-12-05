{ lib, config, ... }:
let
  inherit (import ../desktop/palettes.nix) render;
in
{
  options.modules.tmux.enable = lib.mkEnableOption "tmux terminal multiplexer";

  config = lib.mkIf config.modules.tmux.enable {
    programs.tmux = {
      enable = true;
      extraConfig =
        builtins.readFile ./tmux.conf + "\n" + render config.modules.theme.palette ./tmux_theme.conf;
    };
  };
}
