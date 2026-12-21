{ config, pkgs, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.kernel.sysctl."vm.swappiness" = 10;

  networking.firewall.enable = false;

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "yes";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  services.cron.enable = true;
  services.sysstat.enable = true;

  environment.systemPackages = with pkgs; [
    bash
    cacert
    coreutils
    curl
    findutils
    gawk
    gnugrep
    gnused
    gzip
    hostname
    jq
    less
    procps
    rsync
    tmux
    unzip
    util-linux
    vim
    wget
    zip
  ];

  programs.bash.enable = true;
}
