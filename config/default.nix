{
  pkgs,
  inputs,
  lib,
  ...
}:

{
  imports = [
    ./minimal.nix
    ./autowrap

    ./gitsigns
    ./diffview
  ];

  my.options = {
    lsp.full = true;
    conform.full = true;
  };
}
