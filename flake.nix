# # A standalone shell definition that downloads and uses packages from `nixpkgs-esp-dev` automatically.
# let
#   nixpkgs-esp-dev = builtins.fetchGit {
#     url = "https://github.com/mirrexagon/nixpkgs-esp-dev.git";
#
#     # Optionally pin to a specific commit of `nixpkgs-esp-dev`.
#     rev = "5287d6e1ca9e15ebd5113c41b9590c468e1e001b"; # Jan 8 2026
#   };
#
#   pkgs = import <nixpkgs> {
#     overlays = [ (import "${nixpkgs-esp-dev}/overlay.nix") ];
#
#     # The Python library ecdsa is marked as insecure, but we need it for esptool.
#     # See https://github.com/mirrexagon/nixpkgs-esp-dev/issues/109
#     config.permittedInsecurePackages = [
#       "python3.13-ecdsa-0.19.1"
#     ];
#   };
# in
# pkgs.mkShell {
#   name = "esp-project";
#
#   buildInputs = with pkgs; [
#     esp-idf-c6
#   ];
# }

{
  description = "Wetboi devshell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    esp-dev.url = "github:mirrexagon/nixpkgs-esp-dev";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    esp-dev,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {
          inherit system;
        };
      in {
        devShells.default = pkgs.mkShell {

          buildInputs = with pkgs; [
            esp-dev.packages.${system}.esp-idf-full
            xxd # Sound.h 
          ];

          IDF_TARGET = "esp32c6";
        };
      }
    );
}
