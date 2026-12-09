{ lib, config, ... }: {
  options.modules.git = {
    enable = lib.mkEnableOption "git version control";

    signingKey = lib.mkOption {
      type = lib.types.str;
      default = "~/.ssh/id_ecdsa.pub";
      description = "SSH public key used to sign commits.";
    };
  };

  config = lib.mkIf config.modules.git.enable {
    programs.git = {
      enable = true;
      settings.user.name = "Yannick Monjeamb";
      settings.user.email = "yannick.monjeamb@rwth-aachen.de";
      signing = {
        signByDefault = true;
        key = config.modules.git.signingKey;
      };
      settings = {
        gpg = {
          format = "ssh";
        };
        credential.helper = "store";
        pull.rebase = true;
      };
    };
  };
}
