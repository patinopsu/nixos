{ self, inputs, ... }: {
  den.aspects.zsh = {
    nixos = { pkgs, lib, ... }: {
      programs.zsh.enable = true;
      environment.shells = [ self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedZsh ];
      environment.systemPackages = [ (lib.hiPrio self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedZsh) ];
    };
  };
  perSystem = { pkgs, lib, self', ... }: {
    packages.wrappedEza = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.eza;
      flags = {
        "--icons" = "always";
        "--color" = "always";
      };
    };

    packages.wrappedFzf = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.fzf;
      env.FZF_CTRL_T_COMMAND = "";
    };

    packages.wrappedZsh = inputs.wrapper-modules.wrappers.zsh.wrap {
      inherit pkgs;

      runtimePkgs = [
        pkgs.cava
        pkgs.btop
        pkgs.fastfetch
        pkgs.atuin
        pkgs.lazygit
        pkgs.bat
        pkgs.zoxide
        pkgs.starship
        self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedEza
        self.packages.${pkgs.stdenv.hostPlatform.system}.wrappedFzf
        inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.nix-index-with-db
        inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.comma-with-db
      ];

      zshrc.content = ''
        autoload -Uz compinit && compinit
        source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
        source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

        eval "$(${lib.getExe pkgs.zoxide} init zsh)"
        eval "$(${lib.getExe self'.packages.wrappedFzf} --zsh)"
        eval "$(${lib.getExe pkgs.starship} init zsh)"
        eval "$(${lib.getExe pkgs.atuin} init zsh)"

        source ${pkgs.nix-index}/etc/profile.d/command-not-found.sh

        alias cd="z"
        alias ls="${lib.getExe self'.packages.wrappedEza}"
      '';
    };
  };
}
