{
  description = "Markdown to Word with Pandoc and pandoc-crossref";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" ];
    in
    {
      devShells = nixpkgs.lib.genAttrs systems (system: {
        default = import ./shell.nix {
          pkgs = import nixpkgs { inherit system; };
        };
      });
    };
}
