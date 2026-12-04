{
  den.aspects.discord = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        (discord.override {
          withOpenASAR = true;
          withEquicord = true;
        })
      ];
    };
  };
}