{
  description = "Lazyflake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    # system support
    supportedSystems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    nixpkgsFor = forAllSystems (system: import nixpkgs {inherit system;});
  in {
    # package definition for lazyflake
    packages = forAllSystems (system: let
      pkgs = nixpkgsFor.${system};
    in {
      default = pkgs.buildGoModule {
        # app name
        pname = "lazyflake";
        version = "0.1.0";

        # points to root
        src = ./.;

        # hash of downloaded dependencies
        # `nix build` to update
        vendorHash = "sha256-5zhubZn7cTbj4tY8FH1dCmBvlSgYe0Lt1Ha81heDr44=";
      };
    });

    # the devshell for working
    devShells = forAllSystems (system: let
      pkgs = nixpkgsFor.${system};
    in {
      default = pkgs.mkShell {
        buildInputs = with pkgs; [
          # standard go tools
          go
          gopls
          gotools
          golangci-lint
        ];

        shellHook = ''
          echo "Go version: $(go version)"
        '';
      };
    });
  };
}
