{
  description = "Theme of Mitsuha";

  outputs = flakeArgs@{ self, ... }: let
      tackInputs = import ./.tack;
      inputs = flakeArgs // tackInputs;
    in inputs.flake-parts.lib.mkFlake { inherit inputs; } (
      inputs.import-tree [ ./modules ./packages ]
    );
}
