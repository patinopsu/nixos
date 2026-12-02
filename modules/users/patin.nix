{ self, den, ... }: {
  den.aspects.patin = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
      den.aspects.zsh
    ];

    nixos = { pkgs, ... }: {
      users.mutableUsers = true;
      users.users.patin = {
        isNormalUser = true;
        description = "Patin Muangjan";
	      initialPassword = "changeme";
        extraGroups = [ "wheel" ];
        shell = self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedZsh;
        openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAPcnQixOcSFDXb048kACJ9dqJzwTlFarJoj6vaEb9g7" ];
      };
    };
  };
}
