{
  lib,
  buildGoModule,
  fetchgit,
  nix-update-script,
}:

buildGoModule (_finalAttrs: {
  pname = "uptime-kuma-matrix";
  version = "0-unstable-2027-01-01";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchgit {
    url = "https://forge.koenoostveen.nl/koen/uptimekuma-matrix.git";
    rev = "90e06420c7ef4e02e67bc13bb9af04a571967128";
    hash = "sha256-gJhFFKSIL+dycOhW0eVvE2yiRNjQ/hKBdn3kHf+ntcQ=";
  };

  vendorHash = "sha256-2FAqa7FNtFo7z3EqFKMESFLUx84b+KEy0VlUe1b2SBA=";

  ldflags = [ "-s" ];

  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };

  meta = {
    description = "Very simple UptimeKuma webhook receiver for Matrix written in Go";
    homepage = "https://forge.koenoostveen.nl/koen/uptimekuma-matrix.git";
    license = [ ];
    maintainers = with lib.maintainers; [ bartoostveen ];
    mainProgram = "uptimekuma-matrix";
    platforms = lib.platforms.all;
  };
})
