{ inputs, den, ... }: {

  den.hosts.x86_64-linux.wsl2-amd64 = {
    wsl.enable = true;
    users.patin = {};
    settings.prettyName = "Windows Subsystem for Linux";
  };

  den.aspects.wsl2-amd64 = {
    includes = [
      # --- Core --- #
      #den.aspects.network
      den.aspects.nix

      # --- Services --- #
      den.aspects.podman
    ];

    provides.to-users.includes = [
      den.aspects.git
      den.aspects.zsh
    ];
  };
}