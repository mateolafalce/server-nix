{ config, pkgs, ... }:
let
  php = pkgs.php83.withExtensions (
    { enabled, all }:
    enabled
    ++ (with all; [
      bcmath
      curl
      gd
      intl
      mbstring
      mysqli
      pdo
      pdo_mysql
      pdo_sqlite
      sqlite3
      xml
      zip
    ])
  );
in
{
  environment.systemPackages = with pkgs; [
    # Build tools
    clang
    cmake
    gcc
    gnumake
    libclang
    openssl
    pkg-config
    libopus

    # Languages and package managers
    nodejs_24
    python312
    python312Packages.pip
    uv
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
    php
    phpPackages.composer

    # Daily CLI
    git
    gh
    htop
    mysql84
    caddy

    # Browser automation
    chromium
    xvfb-run
  ];
}
