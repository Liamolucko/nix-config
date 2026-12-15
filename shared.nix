# Config that's shared between all my systems.
{ lib, pkgs, ... }:
let
  ciSafe = builtins.getEnv "CI_SAFE" != "";
in
{
  imports = [ ./minimal.nix ];

  environment.systemPackages = [
    pkgs.binaryen
    pkgs.cargo-binutils
    pkgs.cargo-expand
    pkgs.cargo-fuzz
    pkgs.clang-tools
    pkgs.dafny
    pkgs.deno
    pkgs.dotnet-runtime # TODO: is this actually needed (for Dafny)?
    pkgs.elan
    pkgs.emscripten # needed by tree-sitter
    pkgs.gnuplot
    pkgs.inkscape
    pkgs.isabelle
    pkgs.jre_headless # for kotlin-language-server
    pkgs.keymapp
    pkgs.man-pages
    pkgs.nixd
    pkgs.nixfmt
    pkgs.nodejs
    pkgs.pnpm
    pkgs.opam
    pkgs.openfpgaloader
    pkgs.pulldown-cmark
    pkgs.pympress
    pkgs.ruff
    (lib.meta.hiPrio pkgs.rust-analyzer)
    pkgs.samply
    pkgs.surfer
    pkgs.texlab
    (pkgs.texliveSmall.withPackages (ps: [
      ps.biber
      ps.collection-fontsextra
      ps.collection-latexextra
      ps.collection-mathscience
      ps.detex
      ps.epsf
    ]))
    pkgs.tinymist
    pkgs.tree-sitter
    pkgs.typst
    pkgs.usbutils
    pkgs.uv
    # pkgs.verible # broken on macos right now
    # pkgs.veridian # ditto
    pkgs.verilator
    pkgs.vesktop
    pkgs.wabt
    pkgs.wasm-bindgen-cli
    pkgs.wasm-pack
    pkgs.wasm-tools
    pkgs.wgsl-analyzer
    pkgs.z3
  ]
  ++ lib.optionals (!ciSafe) [
    pkgs.drawio
    pkgs.zotero
  ];

  fonts.packages = [ pkgs.gyre-fonts ];

  home-manager.users.liam = import ./home-shared.nix;
}
