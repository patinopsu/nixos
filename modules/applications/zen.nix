{ inputs, ... }: {
  den.aspects.zen = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta ];
    };
  };
}
