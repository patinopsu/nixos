{ den, ... }: {
  den.aspects.patin = { host, user, ... }: {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
      den.batteries.host-aspects
      (den.batteries.user-shell "zsh")
    ];

    nixos = { lib, ... }: {
      users.mutableUsers = true;
      users.users.${user.name} = {
        isNormalUser = true;
        description = "Patin Muangjan";
	      initialPassword = "changeme";
        extraGroups = ["wheel"];
      };
    };
  };
}
