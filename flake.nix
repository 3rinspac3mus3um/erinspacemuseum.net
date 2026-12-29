{
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };
  outputs = inputs@{ flake-parts, ... }: let
      name = "erinspacemuseum.net devshell";
    in flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];
      perSystem = { pkgs, ... }: {
        devShells.default = pkgs.mkShell {
          packages = [ pkgs.zola ];
          shellHook = ''
            echo "entering ${name} devshell..."
          '';
        };
      };
    };
}
