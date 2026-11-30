{ den, ... }: {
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
          # ตรวจสอบและสร้างโฟลเดอร์ ~/.1password ก่อนเริ่มโปรแกรม
          ExecStartPre = [
            "-${pkgs.coreutils}/bin/rm -f %h/.1password/agent.sock"
            "${pkgs.coreutils}/bin/mkdir -p %h/.1password"
          ];

          # เรียกใช้ socat เพื่อเปิด Socket ที่ฝั่ง Linux และเชื่อมไปที่ Windows npiperelay
          ExecStart = "${pkgs.socat}/bin/socat UNIX-LISTEN:%h/.1password/agent.sock,fork EXEC:\"/mnt/d/Programs/npiperelay.exe -ei -s //./pipe/openssh-ssh-agent\",nofork";
          Restart = "always";
          RestartSec = "2s";
        };
      };

      environment.systemPackages = with pkgs; [
	      wget
      ];

      programs.nix-ld.enable = true;
      environment.sessionVariables = {
        SSH_AUTH_SOCK = "$HOME/.1password/agent.sock";
      };
    };
  };
}
