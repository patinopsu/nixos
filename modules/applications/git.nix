{
  den.aspects.git = {
    nixos = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [ git ];
    };

    hjem = { pkgs, ... }: {
      files.".gitconfig".generator = (pkgs.formats.ini { }).generate "gitconfig";
      files.".gitconfig".value = {
        init.defaultBranch = "main";
        user = {
          name = "Patin Muangjan";
          email = "192963402+patinopsu@users.noreply.github.com";
        };
      };
    };
  };
}
