{

  den.aspects.vcs.provides.github = {

    # Enable the GitHub CLI
    homeManager = { pkgs, ... }: {
      programs.gh = {
        enable = true;
        settings.git_protocol = "ssh";
        # `gh auth token --user` asks the keyring before hosts.yml and waits up
        # to 60s, and autologin leaves the login keyring locked with no one to
        # answer the unlock prompt. An unreachable bus makes it fall through to
        # hosts.yml at once, where the token is stored anyway.
        package = pkgs.symlinkJoin {
          name = "gh";
          paths = [ pkgs.gh ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = "wrapProgram $out/bin/gh --set DBUS_SESSION_BUS_ADDRESS unix:path=/nonexistent";
          meta.mainProgram = "gh";
        };
      };
    };

  };

}
