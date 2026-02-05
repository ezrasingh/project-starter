{
  pkgs ? import <nixpkgs> { },
}:

let
  inherit (pkgs) stdenv;

in
pkgs.mkShell {
  buildInputs = with pkgs; [
    just
    mdbook
  ];

  shellHook = ''

  '';
}
