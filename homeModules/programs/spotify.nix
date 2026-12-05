{
  pkgs,
  lib,
  config,
  spicetify-nix,
  ...
}:
let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.stdenv.system};
  spicetify = config.modules.theme.apps.spicetify or null;
in
{
  options.modules.spotify.enable = lib.mkEnableOption "spotify";

  config = lib.mkIf config.modules.spotify.enable {
    programs.spicetify = {
      enable = true;
    }
    // lib.optionalAttrs (spicetify != null) {
      theme = spicePkgs.themes.${spicetify.theme};
      colorScheme = spicetify.scheme;
    };
  };
}
