{
  den.aspects.podman = {
    nixos = {

      users.users.dockeruser = {};
      users.users.dockeruser  = {
        isSystemUser = true;
        description = "Rootless Docker service user";
        group = "podman-svc";
        home = "/srv/docker";
        createHome = true;
        linger = true;
        subUidRanges = [ { startUid = 200000; count = 65536; } ];
        subGidRanges = [ { startGid = 200000; count = 65536; } ];
      };
    };
  };
}
