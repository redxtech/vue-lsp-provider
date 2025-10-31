{
  description = "provides @vue/language-server";

  inputs = { nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable"; };

  outputs = { self, nixpkgs }:
    let systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
    in {
      packages = nixpkgs.lib.genAttrs systems (system:
        let pkgs = nixpkgs.legacyPackages.${system};
        in {
          vue-lsp-provider = pkgs.buildNpmPackage {
            pname = "vue-lsp-provider";
            version = "3.1.2";

            src = ./.;
            npmDepsHash = "sha256-Ycdoclhgst1Usudd3GrPtqjqBn+ofZo0YUDVy0hEvSg=";

            forceGitDeps = true;
            makeCacheWritable = true;
            dontNpmBuild = true;

            installPhase = ''
              mkdir -p $out/node_modules
              cp -r node_modules $out
            '';

            meta = {
              description = "provides @vue/language-server";
              homepage = "https://github.com/redxtech/vue-lsp-provider";
              license = pkgs.lib.licenses.mit;
              maintainers = with pkgs.lib.maintainers; [ redxtech ];
            };
          };

          default = self.packages.${system}.vue-lsp-provider;
        });
    };
}
