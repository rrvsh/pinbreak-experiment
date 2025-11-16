{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  inputs.naersk.url = "github:nix-community/naersk";

  outputs =
    inputs:
    let
      pkgs = inputs.nixpkgs.legacyPackages.aarch64-darwin;
      naersk' = pkgs.callPackage inputs.naersk { };
      devDependencies = with pkgs; [
        just
        rustfmt
        clippy
      ];
      dependencies = with pkgs; [
        rustc
        cargo
      ];
    in
    {
      devShells.aarch64-darwin.default = pkgs.mkShell {
        buildInputs = devDependencies ++ dependencies;
        nativeBuildInputs = [ pkgs.pkg-config ];
      };
      packages.aarch64-darwin.default = naersk'.buildPackage { src = ./.; };
    };
}
