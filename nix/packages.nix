{ pkgs, ... }:
with pkgs;
[
  air
  atlas
  bat
  bun
  buf
  cargo
  clippy
  cmake
  civo
  colima
  docker-client
  docker-compose
  eza
  eas-cli
  esp-generate
  espflash
  fastfetch
  fd
  gh
  git-lfs
  # The pinned nixpkgs only has a Go 1.27 release candidate.
  (go_1_27.overrideAttrs (
    finalAttrs: _: {
      version = "1.27.4";
      src = fetchurl {
        url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
        hash = "sha256-c8+4VxrsDAEXdofbhxY9Rqog6XeWcncokaoXZU2aYJk=";
      };
    }
  ))
  go-tools
  golangci-lint
  gopls
  grpcurl
  gws
  htop
  hyperfine
  jq
  just
  lazygit
  (go-migrate.overrideAttrs (old: {
    # Snowflake's init panics while parsing the Nix CA bundle.
    tags = (lib.remove "snowflake" old.tags) ++ [ "sqlite" ];
  }))
  mkcert
  ncdu
  nilaway
  nmap
  overmind
  oapi-codegen
  # Nixpkgs' install tests pull unrelated language toolchains that are not runtime dependencies.
  (pre-commit.overridePythonAttrs (_: {
    doCheck = false;
    dontUsePytestCheck = true;
    preCheck = "";
  }))
  protobuf
  protoc-gen-connect-go
  protoc-gen-go
  protoc-gen-go-grpc
  python311
  ripgrep
  rustc
  rustfmt
  shellcheck
  sipcalc
  sqlc
  supabase-cli
  templ
  tokei
  tree
  tree-sitter
  trivy
  turso-cli
  uv
  watch
  wire
  xk6
  yazi
]
