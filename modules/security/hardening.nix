{
  den.aspects.hardening = {
    nixos = { pkgs, lib, ... }: {
      security = {
        rtkit.enable = true;
        polkit.enable = true;
        protectKernelImage = true;
        lockKernelModules = true;

        auditd.enable = true;
        audit.enable = true;
        audit.rules = [
          "-a exit,always -F arch=b64 -S execve"
        ];
      };

      boot.kernelParams = [
      "slab_nomerge"
      "page_poison=1"
      "page_alloc.shuffle=1"
      "debugfs=off"
      ];

      environment.systemPackages = with pkgs; [ clamav ];
      services.clamav.daemon.enable = true;
      services.clamav.updater.enable = true;

      boot.kernel.sysctl."kernel.kptr_restrict" = "2";
      boot.kernel.sysctl."net.core.bpf_jit_enable" = lib.mkDefault false;
      boot.kernel.sysctl."kernel.ftrace_enabled" = false;
      boot.kernel.sysctl."kernel.io_uring_disabled" = 2;
      boot.kernel.sysctl."net.ipv4.conf.all.log_martians" = true;
      boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = "1";
      boot.kernel.sysctl."net.ipv4.conf.default.log_martians" = true;
      boot.kernel.sysctl."net.ipv4.conf.default.rp_filter" = "1";

      boot.kernel.sysctl."net.ipv4.icmp_echo_ignore_broadcasts" = true;
      boot.kernel.sysctl."net.ipv4.conf.all.accept_redirects" = false;
      boot.kernel.sysctl."net.ipv4.conf.all.secure_redirects" = false;
      boot.kernel.sysctl."net.ipv4.conf.default.accept_redirects" = false;
      boot.kernel.sysctl."net.ipv4.conf.default.secure_redirects" = false;
      boot.kernel.sysctl."net.ipv6.conf.all.accept_redirects" = false;
      boot.kernel.sysctl."net.ipv6.conf.default.accept_redirects" = false;
      boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = false;
      boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = false;
    };
  };
}
