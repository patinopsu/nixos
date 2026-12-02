{
  den.aspects.vscode = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = [
        pkgs.nil
        pkgs.nixd
        pkgs.vscode
      ];
    };
  };
}
