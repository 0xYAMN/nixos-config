{
  pkgs,
  lib,
  config,
  ...
}:
let
  inherit (import ../desktop/palettes.nix) render;

  theme = config.modules.theme.apps.firefox or null;

  # Palettes without an upstream Firefox theme (duskfox) render the templates
  # next to this file. Others (rose-pine) fetch their own dist/ files.
  fromPalette = theme != null && (theme.source or null) == "palette";

  dist = "${
    pkgs.fetchFromGitHub {
      inherit (theme)
        owner
        repo
        rev
        hash
        ;
    }
  }/dist";

  # Inlined: the @import of userColors.css does not resolve in the profile
  colors = builtins.readFile "${dist}/userColors.css";
  remoteUserChrome = colors + builtins.readFile "${dist}/userChrome.css";
  remoteUserContent =
    colors
    + lib.replaceStrings [ ''@import "userColors.css";'' ] [ "" ] (
      builtins.readFile "${dist}/userContent.css"
    );

  userChrome =
    if fromPalette then render config.modules.theme.palette ./firefox_chrome.css else remoteUserChrome;
  userContent =
    if fromPalette then
      render config.modules.theme.palette ./firefox_content.css
    else
      remoteUserContent;
in
{
  options.modules.firefox.enable = lib.mkEnableOption "Firefox browser";

  config = lib.mkIf config.modules.firefox.enable {
    programs.firefox = {
      enable = true;

      configPath = ".mozilla/firefox";

      profiles.default = {
        settings = {
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        };

        userChrome = lib.mkIf (theme != null) userChrome;
        userContent = lib.mkIf (theme != null) userContent;
      };
    };
  };
}
