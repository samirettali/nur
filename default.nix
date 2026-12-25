# This file describes your repository contents.
# It should return a set of nix derivations
# and optionally the special attributes `lib`, `modules` and `overlays`.
# It should NOT import <nixpkgs>. Instead, you should take pkgs as an argument.
# Having pkgs default to <nixpkgs> is fine though, and it lets you use short
# commands such as:
#     nix-build -A mypackage
{pkgs ? import <nixpkgs> {}}: let
  # Every Go package builds with Go 1.27 rather than the nixpkgs default.
  buildGoModule = pkgs.buildGoModule.override {go = pkgs.go_1_27;};
in {
  # The `lib`, `modules`, and `overlays` names are special
  lib = import ./lib {inherit pkgs;}; # functions
  modules = import ./modules; # NixOS modules
  overlays = import ./overlays; # nixpkgs overlays

  # cursor = pkgs.callPackage ./pkgs/cursor {
  #   vscode-generic = import "${pkgs.path}/pkgs/applications/editors/vscode/generic.nix";
  # };

  codex = pkgs.callPackage ./pkgs/codex {};
  claude-code = pkgs.callPackage ./pkgs/claude-code {};
  grok-cli = pkgs.callPackage ./pkgs/grok-cli {};
  firecrawl-cli = pkgs.callPackage ./pkgs/firecrawl-cli {};
  cmux = pkgs.callPackage ./pkgs/cmux {};
  helium = pkgs.callPackage ./pkgs/helium {};
  widevine-cdm = pkgs.callPackage ./pkgs/widevine-cdm {};
  chrome-extensions = pkgs.callPackage ./pkgs/chrome-extensions {};
  zesh = pkgs.callPackage ./pkgs/zesh {};
  git-sync = pkgs.callPackage ./pkgs/git-sync {inherit buildGoModule;};
  git-who = pkgs.callPackage ./pkgs/git-who {inherit buildGoModule;};
  tredis = pkgs.callPackage ./pkgs/tredis {};
  go-qo = pkgs.callPackage ./pkgs/go-qo {inherit buildGoModule;};
  hunk = pkgs.callPackage ./pkgs/hunk {};
  spotctl = pkgs.callPackage ./pkgs/spotctl {inherit buildGoModule;};
  fluxctl = pkgs.callPackage ./pkgs/fluxctl {inherit buildGoModule;};
  linkctl = pkgs.callPackage ./pkgs/linkctl {inherit buildGoModule;};
  finctl = pkgs.callPackage ./pkgs/finctl {inherit buildGoModule;};
  sottomano = pkgs.callPackage ./pkgs/sottomano {};
  sottovoce = pkgs.callPackage ./pkgs/sottovoce {};
  mole = pkgs.callPackage ./pkgs/mole {inherit buildGoModule;};
  rift = pkgs.callPackage ./pkgs/rift {};
  ghostty = pkgs.callPackage ./pkgs/ghostty {};
  quartz = pkgs.callPackage ./pkgs/quartz {};
  pi-coding-agent = pkgs.callPackage ./pkgs/pi-coding-agent {};
  pi-mcp-adapter = pkgs.callPackage ./pkgs/pi-mcp-adapter {};
  pi-provider-kimi-code = pkgs.callPackage ./pkgs/pi-provider-kimi-code {};
  tailscale-gui = pkgs.callPackage ./pkgs/tailscale-gui {};
  sol = pkgs.callPackage ./pkgs/sol {};
  eqmac = pkgs.callPackage ./pkgs/eqmac {};
  lathe = pkgs.callPackage ./pkgs/lathe {inherit buildGoModule;};
  herdr = pkgs.callPackage ./pkgs/herdr {};
  rex = pkgs.callPackage ./pkgs/rex {};
}
