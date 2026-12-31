# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
pkgs: {
  # example = pkgs.callPackage ./example { };
  cartoonish-bold-cursor = pkgs.callPackage ./cartoonish-bold-cursor {};
  nuvio = pkgs.callPackage ./nuvio {};
}
