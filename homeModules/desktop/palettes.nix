# Colour palettes
let
  render =
    palette: file:
    let
      out = builtins.replaceStrings (map (role: "@@${role}@@") (
        builtins.attrNames palette
      )) (builtins.attrValues palette) (builtins.readFile file);
    in
    if builtins.length (builtins.split "@@" out) > 1 then
      throw "${toString file} uses a colour role that the palette does not define"
    else
      out;

  # Catppuccin flavours share their app wiring; only the colours differ
  catppuccinApps = flavor: icons: {
    catppuccin = {
      inherit flavor icons;
      accent = "mauve";
    };
    spicetify = {
      theme = "catppuccin";
      scheme = flavor;
    };
    cursor = {
      package = "catppuccin-cursors.${flavor}Mauve";
      name = "catppuccin-${flavor}-mauve-cursors";
    };
  };
in
{
  palettes = {
    catppuccin = {
      family = "catppuccin";
      colors = {
        base = "1e1e2e";
        crust = "11111b";
        crustRgb = "17, 17, 27";
        surface0 = "313244";
        surface1 = "45475a";
        surface2 = "585b70";
        overlay = "6c7086";
        subtext = "a6adc8";
        text = "cdd6f4";
        accent = "cba6f7";
        accentAlt = "b4befe";
        red = "f38ba8";
        peach = "fab387";
        yellow = "f9e2af";
        green = "a6e3a1";
        teal = "94e2d5";
        sapphire = "74c7ec";
        blue = "89b4fa";
      };
      apps = catppuccinApps "mocha" "macchiato";
    };

    catppuccin-frappe = {
      family = "catppuccin";
      colors = {
        base = "303446";
        crust = "232634";
        crustRgb = "35, 38, 52";
        surface0 = "414559";
        surface1 = "51576d";
        surface2 = "626880";
        overlay = "737994";
        subtext = "a5adce";
        text = "c6d0f5";
        accent = "ca9ee6";
        accentAlt = "babbf1";
        red = "e78284";
        peach = "ef9f76";
        yellow = "e5c890";
        green = "a6d189";
        teal = "81c8be";
        sapphire = "85c1dc";
        blue = "8caaee";
      };
      apps = catppuccinApps "frappe" "frappe";
    };

    catppuccin-macchiato = {
      family = "catppuccin";
      colors = {
        base = "24273a";
        crust = "181926";
        crustRgb = "24, 25, 38";
        surface0 = "363a4f";
        surface1 = "494d64";
        surface2 = "5b6078";
        overlay = "6e738d";
        subtext = "a5adcb";
        text = "cad3f5";
        accent = "c6a0f6";
        accentAlt = "b7bdf8";
        red = "ed8796";
        peach = "f5a97f";
        yellow = "eed49f";
        green = "a6da95";
        teal = "8bd5ca";
        sapphire = "7dc4e4";
        blue = "8aadf4";
      };
      apps = catppuccinApps "macchiato" "macchiato";
    };

    catppuccin-latte = {
      family = "catppuccin";
      colors = {
        base = "eff1f5";
        crust = "dce0e8";
        crustRgb = "220, 224, 232";
        surface0 = "ccd0da";
        surface1 = "bcc0cc";
        surface2 = "acb0be";
        overlay = "9ca0b0";
        subtext = "6c6f85";
        text = "4c4f69";
        accent = "8839ef";
        accentAlt = "7287fd";
        red = "d20f39";
        peach = "fe640b";
        yellow = "df8e1d";
        green = "40a02b";
        teal = "179299";
        sapphire = "209fb5";
        blue = "1e66f5";
      };
      apps = catppuccinApps "latte" "latte";
    };

    rose-pine = {
      family = "rose-pine";
      colors = {
        base = "191724";
        crust = "191724";
        crustRgb = "25, 23, 36";
        surface0 = "21202e";
        surface1 = "403d52";
        surface2 = "524f67";
        overlay = "6e6a86";
        subtext = "908caa";
        text = "e0def4";
        accent = "c4a7e7";
        accentAlt = "ebbcba";
        red = "eb6f92";
        peach = "ebbcba";
        yellow = "f6c177";
        green = "9ccfd8";
        teal = "9ccfd8";
        sapphire = "9ccfd8";
        blue = "31748f";
      };
      apps = {
        kitty = "rose-pine";
        zed = {
          extension = "rose-pine-theme";
          theme = "Rosé Pine";
          icon = "Zed (Default)";
        };
        spicetify = {
          theme = "comfy";
          scheme = "rose-pine";
        };
        cursor = {
          package = "rose-pine-cursor";
          name = "BreezeX-RosePine-Linux";
        };
        firefox = {
          owner = "rose-pine";
          repo = "firefox";
          rev = "efc1896fb77b5e6984e15338659c1c7a23af2fa3";
          hash = "sha256-5QOVoAWYI7qZGaf62Yv+8saJw/Iv8GMK2sJl2xd+JNo=";
        };
      };
    };

    rose-pine-moon = {
      family = "rose-pine";
      colors = {
        base = "232136";
        crust = "232136";
        crustRgb = "35, 33, 54";
        surface0 = "2a283e";
        surface1 = "44415a";
        surface2 = "56526e";
        overlay = "6e6a86";
        subtext = "908caa";
        text = "e0def4";
        accent = "c4a7e7";
        accentAlt = "ea9a97";
        red = "eb6f92";
        peach = "ea9a97";
        yellow = "f6c177";
        green = "9ccfd8";
        teal = "9ccfd8";
        sapphire = "9ccfd8";
        blue = "3e8fb0";
      };
      apps = {
        kitty = "rose-pine-moon";
        zed = {
          extension = "rose-pine-theme";
          theme = "Rosé Pine Moon";
          icon = "Zed (Default)";
        };
        spicetify = {
          theme = "comfy";
          scheme = "rose-pine-moon";
        };
        cursor = {
          package = "rose-pine-cursor";
          name = "BreezeX-RosePine-Linux";
        };
      };
    };

    rose-pine-dawn = {
      family = "rose-pine";
      colors = {
        base = "faf4ed";
        crust = "faf4ed";
        crustRgb = "250, 244, 237";
        surface0 = "f4ede8";
        surface1 = "dfdad9";
        surface2 = "cecacd";
        overlay = "9893a5";
        subtext = "797593";
        text = "575279";
        accent = "907aa9";
        accentAlt = "d7827e";
        red = "b4637a";
        peach = "d7827e";
        yellow = "ea9d34";
        green = "56949f";
        teal = "56949f";
        sapphire = "56949f";
        blue = "286983";
      };
      apps = {
        kitty = "rose-pine-dawn";
        zed = {
          extension = "rose-pine-theme";
          theme = "Rosé Pine Dawn";
          icon = "Zed (Default)";
        };
        spicetify = {
          theme = "comfy";
          scheme = "rose-pine-dawn";
        };
        cursor = {
          package = "rose-pine-cursor";
          name = "BreezeX-RosePineDawn-Linux";
        };
      };
    };

    duskfox = {
      family = "nightfox";
      colors = {
        base = "232136";
        crust = "191726";
        crustRgb = "25, 23, 38";
        surface0 = "2d2a45";
        surface1 = "373354";
        surface2 = "4b4673";
        overlay = "6e6a86";
        subtext = "817c9c";
        text = "e0def4";
        accent = "c4a7e7";
        accentAlt = "ccb1ed";
        red = "eb6f92";
        peach = "ea9a97";
        yellow = "f6c177";
        green = "a3be8c";
        teal = "9ccfd8";
        sapphire = "65b1cd";
        blue = "569fba";
      };
      apps = {
        kitty = "Duskfox";
        zed = {
          extension = "nightfox";
          theme = "Duskfox";
          iconExtension = "catppuccin-icons";
          icon = "Catppuccin Macchiato";
        };
        cursor = {
          package = "rose-pine-cursor";
          name = "BreezeX-RosePine-Linux";
        };
        firefox = {
          source = "palette";
        };
      };
    };
  };

  inherit render;
}
