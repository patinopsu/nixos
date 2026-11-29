{
  den.aspects.vscode = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.nil
        pkgs.nixd
      ];
    };

    homeManager = {
      programs.vscode.enable = true;
    };
  };
}
