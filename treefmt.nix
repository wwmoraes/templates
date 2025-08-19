{
  projectRootFile = "flake.nix";

  programs.jsonfmt.enable = true;
  programs.keep-sorted.enable = true;
  programs.mdformat = {
    enable = true;
    excludes = [
      "meta/README.md"
      "meta/SECURITY.md"
    ];
  };
  programs.nixf-diagnose.enable = true;
  # programs.shellcheck-posix.enable = true;
  # programs.shellcheck-bash.enable = true;
  programs.statix.enable = true;
  programs.nixfmt.enable = true;
  programs.typos = {
    enable = true;
    excludes = [
      "golang/.golangci.yaml"
    ];
    # configFile = builtins.toString ./.typos.toml;
  };
  programs.yamlfmt = {
    enable = true;
    settings = {
      formatter = {
        type = "basic";
        indentless_arrays = true;
        scan_folded_as_literal = true;
      };
    };
  };
}
