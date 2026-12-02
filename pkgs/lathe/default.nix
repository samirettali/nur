{
  lib,
  buildGoModule,
  fetchFromGitHub,
  git,
  stdenv,
}:
buildGoModule rec {
  pname = "lathe";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "devenjarvis";
    repo = "lathe";
    rev = "v${version}";
    hash = "sha256-3QkHfIM21MeEPl4EnDw3SUU5f/hoHu2MieapqWX2Aqs=";
  };

  vendorHash = "sha256-3QV/ocKpCu2cmefLBCf4ZAAgFbN3500To5qpMinm+uM=";

  # The tests of `lathe start` run git init.
  nativeCheckInputs = [git];

  # TestWritingProgressFollowsTheRun races and fails now and then. The two
  # loginenv tests run a fake login shell that sets PATH to /usr/bin:/bin and
  # then calls env, which the Linux sandbox does not have there.
  checkFlags = let
    skipped =
      ["TestWritingProgressFollowsTheRun"]
      ++ lib.optionals stdenv.hostPlatform.isLinux [
        "TestPrepareMergesLoginPathAndAgentPath"
        "TestPrepareFallsBackToPlainLoginShell"
      ];
  in ["-skip=^(${lib.concatStringsSep "|" skipped})$"];

  ldflags = [
    "-s"
    "-w"
    "-X=github.com/devenjarvis/lathe/internal/buildinfo.Version=v${version}"
  ];

  passthru.updateScript = ./update.sh;

  meta = {
    description = "Generate, store, serve, verify, and extend hands-on technical tutorials";
    homepage = "https://github.com/devenjarvis/lathe";
    changelog = "https://github.com/devenjarvis/lathe/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [];
    mainProgram = "lathe";
  };
}
