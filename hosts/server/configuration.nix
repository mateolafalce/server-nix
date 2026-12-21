{ config, pkgs, lib, ... }:
{
  imports = [
    ../../modules/base.nix
    ../../modules/toolchain.nix
    ../../modules/services.nix
  ];

  networking.hostName = "server";
  time.timeZone = "UTC";
  i18n.defaultLocale = "C.UTF-8";

  # SSH keys stay out of this repo. Copy them to the target machine.
  users.users.root.openssh.authorizedKeys.keys = [ ];

  system.stateVersion = "26.11";
}
