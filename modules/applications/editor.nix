{
  den.aspects.vscode = { host, user, ... }: {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.nil
        pkgs.nixd
      ];
    };

    homeManager = {
      programs.zed-editor.enable = true;
    };
  };
}
