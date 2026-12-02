{ den, self, inputs, ... }: {
  imports = [
    inputs.den.flakeModules.dendritic
    inputs.flake-file.flakeModules.default
  ];

  den.default = {
    nixos = {
      system.stateVersion = "27.05";
    };
  };

  perSystem = { system, ... }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  };
}
