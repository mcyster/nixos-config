{ lib, config, pkgs, ... }:

{
  options.my.services.smartd.enable = lib.mkEnableOption "SMART disk health monitoring (smartd)";

  config = lib.mkIf config.my.services.smartd.enable {
    services.smartd.enable = true;

    # Provide the smartctl CLI for on-demand disk health checks.
    environment.systemPackages = [ pkgs.smartmontools ];
  };
}
