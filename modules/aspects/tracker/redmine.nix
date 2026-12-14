{ inputs, ... }: {

  den.aspects.tracker.provides.redmine.homeManager = { pkgs, ... }: let
    redmine-cli = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.redmine-cli;
    skill = "${redmine-cli.src}/skills/redmine-cli";
  in {

    # Install the Redmine CLI
    home.packages = [ redmine-cli ];

    # Teach coding agents to use it, from the same source so versions match.
    # Inert for agents that are not enabled.
    programs.claude-code.skills.redmine-cli = skill;
    programs.codex.skills.redmine-cli = skill;
    programs.opencode.skills.redmine-cli = skill;

  };

}
