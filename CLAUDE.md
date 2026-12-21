# CLAUDE.md

NixOS flake for a generic Linux application server: SSH, Docker, MySQL 8.4, Caddy, and a toolchain with Node 24, Python 3.12, uv, Rust, PHP 8.3, and GCC/Clang. It exposes two outputs: the NixOS system `server` and a `devShell` with the same toolchain for an existing Linux host.

## Layout

- `flake.nix`: entry point. Defines `nixosConfigurations.server`, `devShells.x86_64-linux.default`, and `formatter` (`nixfmt-rfc-style`).
- `hosts/server/configuration.nix`: hostname, timezone, locale, `stateVersion`, and imports of the three modules.
- `hosts/server/hardware-configuration.nix`: placeholder for a virtio disk at `/dev/vda`. The real one is generated on the target with `nixos-generate-config`.
- `modules/base.nix`: SSH, cron, sysstat, firewall, base packages.
- `modules/toolchain.nix`: languages, build tools, Chromium and Xvfb.
- `modules/services.nix`: Docker, MySQL, Caddy.
- `templates/Caddyfile`: reverse proxy from `{$SITE}` to `127.0.0.1:8080`. `SITE` comes from `/etc/server/caddy.env` (see `templates/caddy.env.example`).
- `docs/limits.md`: what the repo intentionally leaves out.

## Commands

```bash
nix flake check                         # evaluate the flake
nix fmt                                 # format .nix files
nix develop                             # open the toolchain shell
nixos-rebuild build --flake .#server    # build the system without switching
nixos-rebuild switch --flake .#server   # apply on a NixOS host
```

Nix is not always installed where this repo is edited. If `nix` is missing, say so instead of claiming the flake evaluates.

## Rules

- The toolchain is listed twice: in `modules/toolchain.nix` (system) and in the `devShell` package list in `flake.nix`. When you add or remove a package, update both or explain why they differ.
- nixpkgs is pinned to `nixos-26.11` and `system.stateVersion` is `26.11`. Do not change `stateVersion` when bumping nixpkgs.
- No secrets in git: no SSH keys, `.env` files, tokens, or database dumps. `users.users.root.openssh.authorizedKeys.keys` stays empty in the repo. Site-specific values go in files under `/etc/server/` on the target.
- Keep it generic. No hostnames, IPs, domains, or app names of a real deployment. Application code and its systemd units belong in their own repos.
- MySQL binds to `127.0.0.1` only. Keep databases off public interfaces.
- The firewall is disabled in `modules/base.nix`. If you change exposure (ports, bind addresses), call it out in the commit message.
- If a change adds or removes a capability, update the README's "What this provides" and "Files" sections and, if relevant, `docs/limits.md`.
