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

      # --- Security --- #
      den.aspects.hardening
      den.aspects.sudo
      den.aspects.ssh

      # --- Services --- #
      den.aspects.podman
    ];

    provides.to-users.includes = [
      den.aspects.git
      den.aspects.zsh
    ];

    nixos = { pkgs, ... }:{
      boot.kernel.sysctl."net.core.bpf_jit_enable" = true;
      systemd.user.services.onepassword-ssh-agent = {
        description = "1Password SSH Agent Bridge";
        wantedBy = [ "default.target" ];

        serviceConfig = {
          ExecStart = "${pkgs.socat}/bin/socat UNIX-LISTEN:%t/wsl2-ssh-agent.sock,fork EXEC:\"/mnt/d/Programs/npiperelay.exe -ei -s //./pipe/openssh-ssh-agent\",nofork";
          Restart = "always";
          RestartSec = "2s";
        };
      };

      environment.interactiveShellInit = ''
        if [ -z "$SSH_AUTH_SOCK" ]; then
          export SSH_AUTH_SOCK="/run/user/$(id -u)/wsl2-ssh-agent.sock"
        fi
      '';

      environment.systemPackages = with pkgs; [
	      wget
      ];

      programs.nix-ld.enable = true;
    };
  };
}
