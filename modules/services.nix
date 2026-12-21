{ config, pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    autoPrune.enable = false;
  };

  virtualisation.docker.rootless.enable = false;

  users.users.root.extraGroups = [ "docker" ];

  services.mysql = {
    enable = true;
    package = pkgs.mysql84;
    settings.mysqld = {
      bind-address = "127.0.0.1";
      mysqlx-bind-address = "127.0.0.1";
      character-set-server = "utf8mb4";
      collation-server = "utf8mb4_0900_ai_ci";
    };
  };

  services.caddy = {
    enable = true;
    configFile = ../templates/Caddyfile;
  };

  systemd.services.caddy.serviceConfig.EnvironmentFile = [
    "-/etc/server/caddy.env"
  ];
}
