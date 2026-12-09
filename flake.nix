
{
  description = "Kern Nerd Font Mono";

  outputs = { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.stdenvNoCC.mkDerivation {
            pname = "kern-nerd-font-mono";
            version = "1.0.0";

            src = ./fonts;

            dontBuild = true;

            installPhase = ''
              runHook preInstall

              mkdir -p $out/share/fonts/truetype/kern

              cp *.ttf $out/share/fonts/truetype/kern/

              runHook postInstall
            '';

            meta = {
              description = "Kern Nerd Font Mono";
              platforms = pkgs.lib.platforms.all;
            };
          };
        });
    };
}

