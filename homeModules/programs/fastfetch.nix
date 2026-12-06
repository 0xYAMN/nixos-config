{
  programs.fastfetch = {
    enable = true;
    # fastfetch is already installed system-wide (nixosModules/packages/cli.nix),
    # so don't add a second copy to the home profile.
    package = null;

    settings = {
      logo = {
        type = "builtin";
        source = "NixOS";
        padding = {
          right = 2;
        };
      };
      modules = [
        "title"
        "separator"
        "os"
        "host"
        "kernel"
        "uptime"
        "shell"
        "display"
        "de"
        "cursor"
        "terminal"
        "terminalfont"
        "cpu"
        "gpu"
        "memory"
        "swap"
        "disk"
        "localip"
        "locale"
        "break"
        "colors"
      ];
    };
  };
}
