{
  den.aspects.nix.nixos = {
    nix = {
      settings = {
        trusted-users = [ "patin" "@wheel" ];
        auto-optimise-store = true;
        experimental-features = [ "nix-command" "flakes" ];
        extra-substituters = ["https://cache.manic.systems" ];
        extra-trusted-public-keys = [ "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s=" ];
      };

      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
      };
    };

    nixpkgs.config.allowUnfree = true;
    programs.tack.enable = true;
  };
}
