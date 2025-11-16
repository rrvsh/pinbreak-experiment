{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    inputs:
    let
      pkgs = inputs.nixpkgs.legacyPackages.aarch64-darwin;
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
    };
}
