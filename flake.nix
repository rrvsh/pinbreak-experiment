{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  inputs.naersk.url = "github:nix-community/naersk";

  outputs =
    inputs:
    let
      pkgs = inputs.nixpkgs.legacyPackages.aarch64-darwin;
      naersk' = pkgs.callPackage inputs.naersk { };
    in
    {
      devShells.aarch64-darwin.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          bacon
          cargo
          clippy
          deadnix
          just
          nixfmt-tree
          rustc
          rustfmt
          statix
        ];
        nativeBuildInputs = [ pkgs.pkg-config ];
      };
      packages.aarch64-darwin.default = naersk'.buildPackage { src = ./.; };
    };
}
