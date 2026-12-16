{
  description = "Kuliah — catatan, laporan, dan perkakas perkuliahan";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      eachSystem =
        f:
        nixpkgs.lib.genAttrs systems (system: f (import nixpkgs { inherit system; }));
    in
    {
      # Versi di bawah mengikuti `mise.toml`. Kalau salah satu naik, naikkan
      # keduanya atau hapus daftar ini dan biarkan mise yang memegang pin.
      devShells = eachSystem (pkgs: {
        default = pkgs.mkShell {
          name = "kuliah";

          packages = with pkgs; [
            typst
            pandoc
            poppler
            imagemagick
            oxipng
            nodejs_24
            pre-commit
            markdownlint-cli2
            uv
            officecli
            restic
          ];

          shellHook = ''
            echo "Mode kuliah aktif — $(typst --version | cut -d' ' -f2) · node $(node --version)"
          '';
        };
      });
    };
}
