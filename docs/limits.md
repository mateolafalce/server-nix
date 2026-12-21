# Limits of this configuration

Nix describes packages, services, and versions. This repo can bring up a machine with this platform.

Intentionally left out:

1. **Data.** Databases, Docker volumes, and uploaded files must be restored separately.
2. **Secrets.** `.env` files, SSH keys, and tokens are not in git.
3. **Application code.** Apps and their process units belong in their own repos.
4. **Exact package rebuilds.** The NixOS target is 26.11. Versions follow nixpkgs, not a specific distro's apt packages.
5. **Hardware.** `hosts/server/hardware-configuration.nix` assumes a virtio disk at `/dev/vda`. On the target, regenerate it with `nixos-generate-config`.

If you only want the toolchain on an existing Linux host, use `nix develop`. That does not reinstall the system or move MySQL/Docker.
