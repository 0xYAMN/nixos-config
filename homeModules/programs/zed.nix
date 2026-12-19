{ lib, config, ... }:
let
  cfg = config.modules.theme;
  isCatppuccin = cfg.family == "catppuccin";
  zedApp = cfg.apps.zed or null;
in
{
  options.modules.zed.enable = lib.mkEnableOption "zed editor";

  config = lib.mkIf config.modules.zed.enable {
    programs.zed-editor.enable = true;

    catppuccin.zed.enable = isCatppuccin;
    catppuccin.zed.icons = lib.mkIf isCatppuccin {
      enable = true;
      flavor = cfg.apps.catppuccin.icons;
    };

    programs.zed-editor.extensions = lib.optionals (zedApp != null) (
      [ zedApp.extension ] ++ lib.optional (zedApp ? iconExtension) zedApp.iconExtension
    );

    programs.zed-editor.userSettings = {
      vim_mode = false;

      disable_ai = true;

      load_direnv = "direct";

      # try autoformat on save with lsp or formatter
      format_on_save = "on";

      # use Zed's built-in keyboard picker for Open / Save As instead of the GTK/portal dialog
      use_system_path_prompts = false;

      # let nil fetch/archive flake inputs
      lsp.nil.initialization_options.nix.flake = {
        autoArchive = true;
        autoEvalInputs = true;
      };

      lsp.clangd.binary.arguments = [
        "--query-driver=/home/yamn/.platformio/packages/toolchain-*/bin/*,/nix/store/*/bin/*"
      ];
    }
    // lib.optionalAttrs (zedApp != null) {
      theme = zedApp.theme;
      # settings.json is merged, so the icon theme must be set explicitly
      icon_theme = zedApp.icon;
    };

    programs.zed-editor.userKeymaps = [
      {
        context = "Editor";
        bindings = {
          "ctrl-f12" = "editor::GoToImplementation";
          "ctrl-shift-f12" = "editor::GoToImplementationSplit";
        };
      }
    ];
  };
}
