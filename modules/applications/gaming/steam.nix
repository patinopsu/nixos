{
  den.aspects.steam = { host, user, ... }: {
    nixos = {
      programs.steam = {
        enable = true;
        remotePlay.openFirewall = false;
        dedicatedServer.openFirewall = false;
      };
    };
  };
}
