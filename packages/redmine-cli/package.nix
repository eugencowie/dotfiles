{
  lib,
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  installShellFiles,
}:

buildGoModule (finalAttrs: {
  pname = "redmine-cli";
  version = "2.20.4";

  src = fetchFromGitHub {
    owner = "aarondpn";
    repo = "redmine-cli";
    tag = "v${finalAttrs.version}";
    hash = "sha256-5yG0aafTGD2oH6tMJxkemLvxrqk69pCRB/DXsSFoJk0=";
  };

  vendorHash = "sha256-wAr5h9lkHUgRH9uje12d/Mwn6+1Bf/Xk1TX9f6BaPvg=";

  subPackages = [ "cmd/redmine" ];
  env.CGO_ENABLED = 0;
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
  ];

  nativeBuildInputs = [ installShellFiles ];
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd redmine \
      --bash <($out/bin/redmine completion bash) \
      --zsh <($out/bin/redmine completion zsh) \
      --fish <($out/bin/redmine completion fish)
  '';

  meta = {
    description = "Command-line interface for Redmine";
    homepage = "https://github.com/aarondpn/redmine-cli";
    license = lib.licenses.mit;
    mainProgram = "redmine";
  };
})
