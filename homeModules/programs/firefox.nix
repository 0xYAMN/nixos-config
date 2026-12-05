{
  pkgs,
  lib,
  config,
  ...
}:
let
  theme = config.modules.theme.apps.firefox or null;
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
  userChrome = colors + builtins.readFile "${dist}/userChrome.css";
  userContent =
    colors
    + lib.replaceStrings [ ''@import "userColors.css";'' ] [ "" ] (
      builtins.readFile "${dist}/userContent.css"
    );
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
