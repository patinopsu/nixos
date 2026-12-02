{ inputs, ... }: {
  den.aspects.blip = { user, ... }: {
    nixos = {
      imports = [ inputs.blip.nixosModules.default ];
      programs.blip.enable = true;
    };
  };
}
