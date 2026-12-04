{ lib, den, inputs, ... }: {
  imports = [
    inputs.den.flakeModules.dendritic
    inputs.flake-file.flakeModules.default
  ];

  den.default = {
    includes = [ den.aspects.zsh ];
    nixos = { system.stateVersion = "27.05"; };
  };

  den.schema.host.includes = [ den.batteries.mutual-provider den.batteries.host-aspects ];
  den.schema.user.classes = lib.mkDefault [ "hjem" ];

  perSystem = { system, ... }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  };
}
