{ den, ... }: {
  den.aspects.patin = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
      (den.batteries.user-shell "zsh")
    ];

    nixos = {
      users.mutableUsers = true;
      users.users.patin = {
        isNormalUser = true;
        description = "Patin Muangjan";
	      initialPassword = "changeme";
        extraGroups = ["wheel"];
      };
    };
  };
}
