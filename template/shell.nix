{ pkgs }:
pkgs.mkShell {
  packages = with pkgs; [
    pandoc
    (haskell.lib.justStaticExecutables haskellPackages.pandoc-crossref)
    fish
    unzip
    zip
  ];
  shellHook = ''
    export SHELL="${pkgs.fish}/bin/fish"
    if [[ $- == *i* ]]; then
      exec "$SHELL"
    fi
  '';
}
