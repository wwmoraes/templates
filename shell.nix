{
  pkgs,
  ...
}:
let
  inherit (pkgs) mkShell;
in
mkShell {
  packages = [
    # keep-sorted start
    pkgs.cocogitto
    # keep-sorted end
  ];
}
