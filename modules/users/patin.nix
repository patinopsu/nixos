{ den, ... }: {
  den.aspects.patin = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
    ];
  };
}
