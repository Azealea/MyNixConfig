{
  config,
  lib,
  ...
}: {
  services.logind.settings.Login.HandlePowerKey = "ignore";
  services.power-profiles-daemon.enable = true;

  boot.resumeDevice = lib.mkIf (config.swapDevices != []) (builtins.head config.swapDevices).device;

  services.upower = {
    enable = true;
    usePercentageForPolicy = true;
    percentageLow = 20;
    percentageCritical = 10;
    percentageAction = 8;
    criticalPowerAction = "Hibernate";
  };
}
