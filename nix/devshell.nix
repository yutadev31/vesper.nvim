{ pkgs, ... }:
pkgs.mkShell {
  packages = with pkgs; [
    nixd
    nixfmt
    typos-lsp
    pyright
    black

    python3
  ];
}
