{
  pkgs,
  lib,
  config,
  ...
}:
let
  inherit (import ./palettes.nix) palettes;
  cfg = config.modules.theme;
  isCatppuccin = cfg.family == "catppuccin";
in
{
  options.modules.theme = {
    enable = lib.mkEnableOption "colour theme + fonts";

    variant = lib.mkOption {
      type = lib.types.enum (builtins.attrNames palettes);
      default = "catppuccin";
      description = ''
        Colour scheme for the whole desktop. Picked when the configuration is
        built: New themes are added in palettes.nix.
      '';
    };

    family = lib.mkOption {
      type = lib.types.str;
      readOnly = true;
      default = palettes.${cfg.variant}.family;
      description = "Family of the selected variant";
    };

    palette = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      readOnly = true;
      default = palettes.${cfg.variant}.colors;
      description = "Colours of the selected variant";
    };

    font = {
      family = lib.mkOption {
        type = lib.types.str;
        default = "Hack Nerd Font";
        description = "Font family used by all desktop apps";
      };

      package = lib.mkOption {
        type = lib.types.package;
        default = pkgs.nerd-fonts.hack;
        description = "Package that provides font.family";
      };
    };

    apps = lib.mkOption {
      type = lib.types.attrsOf lib.types.anything;
      readOnly = true;
      default = palettes.${cfg.variant}.apps;
      description = "Per application data of the selected variant. Missing keys mean the app is not themed.";
    };
  };

  config = lib.mkIf cfg.enable {
    catppuccin = lib.mkMerge [
      {
        enable = isCatppuccin;
        autoEnable = isCatppuccin;
      }
      (lib.mkIf isCatppuccin {
        inherit (cfg.apps.catppuccin) flavor accent;
        hyprland.enable = true;
        hyprlock.enable = false;

        firefox = {
          enable = true;
          accent = cfg.apps.catppuccin.accent;
          force = true;
          flavor = cfg.apps.catppuccin.flavor;
        };

        kitty = {
          enable = true;
          flavor = cfg.apps.catppuccin.flavor;
        };
      })
    ];

    home.pointerCursor = lib.mkIf (cfg.apps ? cursor) {
      enable = true;
      size = 24;
      gtk.enable = true; # also applies cursor to GTK apps
      package = lib.getAttrFromPath (lib.splitString "." cfg.apps.cursor.package) pkgs;
      name = cfg.apps.cursor.name;
    };

    home.packages = [ cfg.font.package ];
    fonts.fontconfig.enable = true;
  };
}
