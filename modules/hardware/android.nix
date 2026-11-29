{
  den.aspects.android = { host, user, ... }: {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [ pkgs.android-tools ];
      users.users.${user.name}.extraGroups = [ "adbusers" ];

    };
  };
}
