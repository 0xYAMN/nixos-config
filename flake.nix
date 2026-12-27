{
  description = "my nixos config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-webex.url = "github:0xYAMN/nixpkgs/webex-prevent-selfupdate";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-matlab = {
      url = "github:0xYAMN/nix-matlab?ref=fixes-for-nixpkgs-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ut161e-scpi = {
      url = "github:0xYAMN/ut161e-scpi";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      nixpkgs-webex,
      home-manager,
      catppuccin,
      spicetify-nix,
      nix-matlab,
      git-hooks,
      bootvine,
      ut161e-scpi,
      ...
    }:
    let
      unstablePkgs =
        system:
        import nixpkgs-unstable {
          inherit system;
          config.allowUnfree = true;
        };

      sharedModules = host: [
        ./hosts/${host}/configuration.nix
        ./nixosModules/default.nix
        { networking.hostName = host; }
        bootvine.nixosModules.default
        ut161e-scpi.nixosModules.default
        home-manager.nixosModules.home-manager
        { nixpkgs.overlays = [ nix-matlab.overlay ]; }
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit spicetify-nix; };
          home-manager.sharedModules = [
            catppuccin.homeModules.catppuccin
            spicetify-nix.homeManagerModules.spicetify
            ./homeModules/default.nix
          ];
        }
      ];

      mkHost =
        host:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit catppuccin;
            pkgsUnstable = unstablePkgs "x86_64-linux";
            pkgsWebex = import nixpkgs-webex {
              system = "x86_64-linux";
              config.allowUnfree = true;
            };
          };
          modules = sharedModules host;
        };

      preCommit = git-hooks.lib.x86_64-linux.run {
        src = ./.;
        hooks.nixfmt = {
          enable = true;
          package = nixpkgs.legacyPackages.x86_64-linux.nixfmt;
        };
      };
    in
    {
      nixosConfigurations = nixpkgs.lib.genAttrs [ "prometheus" "thoth" ] mkHost;

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt;

      checks.x86_64-linux.pre-commit = preCommit;

      devShells.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.mkShell {
        inherit (preCommit) shellHook;
        packages = preCommit.enabledPackages;
      };

      homeModules.default = ./homeModules/default.nix;
      nixosModules.default = ./nixosModules/default.nix;
    };
}
