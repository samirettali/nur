{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule rec {
  pname = "go-qo";
  version = "0.5.3";

  src = fetchFromGitHub {
    owner = "kiki-ki";
    repo = "go-qo";
    rev = "v${version}";
    hash = "sha256-kIKfX9fanSpBbFW8Aa+eeXXSQjOBZNbEmZYCE3gScw0=";
  };

  # Upstream pins the go directive to the newest patch release, which nixpkgs
  # often has not packaged yet. A patch release adds no language features, so
  # the minor version is enough to build it.
  postPatch = ''
    sed -i -E 's/^go ([0-9]+\.[0-9]+)\.[0-9]+$/go \1/' go.mod
  '';

  vendorHash = "sha256-E/cKAUchbzt1XcZ5jNZRCgSwqPcvSNi+SZEAFJZnkrE=";

  passthru.updateScript = ./update.sh;

  meta = {
    description = "A minimalist TUI for querying JSON, CSV using SQL";
    homepage = "https://github.com/kiki-ki/go-qo";
    changelog = "https://github.com/kiki-ki/go-qo/releases/tag/v${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [];
    mainProgram = "qo";
  };
}
