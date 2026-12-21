# server-nix

NixOS setup for a Linux server with SSH, Docker, MySQL, Caddy, Node, Python, Rust, and PHP.

Limits: [`docs/limits.md`](docs/limits.md).

## What this provides

- Linux x86_64 host, UTC timezone
- OpenSSH, cron, Docker
- MySQL 8.4 on `127.0.0.1:3306`
- Caddy on 80/443, reverse proxy to `127.0.0.1:8080`
- Toolchain: Node 24, Python 3.12, uv, Rust, PHP 8.3 + Composer, GCC/Clang/CMake
- Chromium + Xvfb for browser automation

## Use 1: same toolchain on an existing Linux host

This does not reinstall the machine. It only opens a shell with the packages:

```bash
# install Nix once
sh <(curl -L https://nixos.org/nix/install) --daemon

nix develop
```

## Use 2: new machine on NixOS

1. Install NixOS on the target host.
2. On the target:

```bash
git clone https://github.com/mateolafalce/server-nix.git
cd server-nix
nixos-generate-config --root /mnt   # if you are in the installer
# copy the generated hardware-configuration.nix to hosts/server/
```

3. Put the SSH public key in `hosts/server/configuration.nix`.
4. Create `/etc/server/caddy.env` from `templates/caddy.env.example`.
5. Apply:

```bash
nixos-rebuild switch --flake .#server
```

On a fresh install:

```bash
nixos-install --flake .#server
```

## Files

| Path | Role |
| --- | --- |
| `flake.nix` | Entry point: NixOS system `server` and `devShell` |
| `hosts/server/configuration.nix` | Hostname, locale, SSH keys placeholder |
| `hosts/server/hardware-configuration.nix` | Virtio disk / swap (placeholder) |
| `modules/base.nix` | SSH, firewall, base packages |
| `modules/toolchain.nix` | Node, Python, Rust, PHP, build tools |
| `modules/services.nix` | Docker, MySQL, Caddy |
| `templates/Caddyfile` | Reverse proxy, with `{$SITE}` |

## Secrets

This repo is the configuration, not a backup. It does not include keys, dumps, or `.env` files.
