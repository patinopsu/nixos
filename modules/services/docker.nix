{
  den.aspects.podman = {
    nixos = {
      virtualisation.docker = {
        enable = false;
        rootless = {
          enable = true;
          setSocketVariable = true;
          daemon.settings = {
            data-root = "~/data";
            dns = [ "1.1.1.1" "8.8.8.8" ];
            registry-mirrors = [ "https://mirror.gcr.io" ];
          };
        };
      };

      users.groups.dockeruser = {};
      users.users.dockeruser  = {
        isSystemUser = true;
        description = "Rootless Docker service user";
        group = "dockeruser";
        extraGroups = [ "adm" "systemd-journal" ];
        home = "/srv/docker";
        createHome = true;
        linger = true;
        subUidRanges = [ { startUid = 200000; count = 65536; } ];
        subGidRanges = [ { startGid = 200000; count = 65536; } ];
      };
    };
  };
}
