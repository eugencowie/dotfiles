{
  perSystem = { pkgs, ... }: {

    # arbitre's node_action_pre_post_state test downloads Node.js, which the Nix
    # sandbox blocks, so building it with tests fails as of 3.1.0. Drop this
    # override once nixpkgs#arbitre builds or is cached.
    packages.arbitre = pkgs.arbitre.overrideAttrs { doCheck = false; };

  };
}
