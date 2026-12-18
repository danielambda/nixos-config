{ inputs, ... }: {
  perSystem = { pkgs, ... }: {
    packages.noctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
      inherit pkgs;
      settings = fromTOML (builtins.readFile ./config.toml);
    };
  };
}
