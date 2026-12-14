{ lib, ... }: {

  # Expose each packages/<name>/package.nix as packages.<system>.<name>. Update
  # one with `nix run --inputs-from . nixpkgs#nix-update -- --flake <name>`.
  perSystem = { pkgs, ... }: {
    packages = lib.packagesFromDirectoryRecursive {
      inherit (pkgs) callPackage;
      directory = ../packages;
    };
  };

}
