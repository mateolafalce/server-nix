{
  description = "NixOS setup for a Linux server with SSH, Docker, MySQL, Caddy, Node, Python, Rust, and PHP";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      nixosConfigurations.server = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [
          ./hosts/server/hardware-configuration.nix
          ./hosts/server/configuration.nix
        ];
      };

      # Same toolchain on a regular Linux host, without reinstalling the OS.
      devShells.${system}.default = pkgs.mkShell {
        name = "server";
        packages = with pkgs; [
          bash
          cacert
          clang
          cmake
          phpPackages.composer
          curl
          docker-compose
          gcc
          gh
          git
          gnumake
          htop
          jq
          mysql84
          nodejs_24
          openssl
          php83
          pkg-config
          python312
          rustc
          cargo
          rust-analyzer
          tmux
          unzip
          uv
          vim
          wget
          zip
        ];
        shellHook = ''
          echo "server toolchain: node $(node --version)  python $(python3 --version)  rustc $(rustc --version)"
        '';
      };

      formatter.${system} = pkgs.nixfmt-rfc-style;
    };
}
