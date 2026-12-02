{
  den.aspects.onepassword = { user, ... }: {
    nixos = {
      programs._1password-gui = {
        enable = true;
        polkitPolicyOwners = [ "${user.name}" ];
      };
    };
  };
}
