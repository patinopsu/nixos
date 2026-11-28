{
  den.aspects.docker = { host, user, ... }: {
    nixos = {

      virtualisation.docker = {
        enable = true;
        storageDriver = "btrfs";
      };

      users.users.${user.name}.extraGroups = [ "docker" ];
    };
  };
}
