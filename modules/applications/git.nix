{
  den.aspects.git = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [ git ];
    };

    hjem = { pkgs, ... }: {
      xdg.config.git = {
        userName = "Patin Muangjan";
        userEmail = "patin@patin.dev";
      };
    };
  };
}
