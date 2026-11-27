{
  description = "A shareable Markdown to Word project template";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = inputs:
    (import ./template/flake.nix).outputs inputs // {
      templates = rec {
        default = markdown-docx;
        markdown-docx = {
          path = ./template;
          description = "Markdown to Word with Pandoc, cross-references and fish";
        };
      };
    };
}
