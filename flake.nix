{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    inputs:
    let
      pkgs = inputs.nixpkgs.legacyPackages.aarch64-darwin;
      dependencies = with pkgs; [
        rustc
        cargo
      ];
    in
    {
      devShells.aarch64-darwin.default = pkgs.mkShell {
        buildInputs = dependencies;
        nativeBuildInputs = [ pkgs.pkg-config ];
      };
    };
}
