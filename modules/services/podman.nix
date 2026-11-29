{
  den.aspects.podman = { host, user, ... }: {
    nixos = {
      virtualisation.podman = {
        enable = true;
        dockerCompat = true;
        defaultNetwork.settings.dns_enabled = true;
      };

      users.groups.podman-svc = {};
      users.users.podman-svc = {
        isSystemUser = true;
        description = "Rootless Podman service user";
        group = "podman-svc";
        home = "/srv/podman";
        createHome = true;
        linger = true;
        subUidRanges = [ { startUid = 200000; count = 65536; } ];
        subGidRanges = [ { startGid = 200000; count = 65536; } ];
      };
    };
  };
}
