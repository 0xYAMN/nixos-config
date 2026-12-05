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
      apps = {
        catppuccin = {
          flavor = "mocha";
          accent = "mauve";
          icons = "macchiato";
        };
        spicetify = {
          theme = "catppuccin";
          scheme = "mocha";
        };
        cursor = {
          package = "catppuccin-cursors.macchiatoMauve";
          name = "catppuccin-mocha-mauve-cursors";
        };
      };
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
  };

  inherit render;
}
