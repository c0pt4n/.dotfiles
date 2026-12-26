{
  inputs,
  pkgs,
  lib,
  config,
  custom,
  ...
}:
let
  hm = config.home-manager.users.${custom.systemInfo.user};
  cfg = hm.programs.noctalia;
in
{
  imports = [
    ./hardware.nix
    ./file-system.nix
    ./boot.nix
    #./nextdns.nix
    inputs.noctalia-greeter.nixosModules.default
  ];

  networking.hostName = custom.systemInfo.host;
  system.stateVersion = custom.systemInfo.stateVersion;

  networking.networkmanager.enable = true;

  networking = {
    wireless = {
      enable = true;
      scanOnLowSignal = true;
    };
    firewall = {
      allowedTCPPorts = [
        22000 # Syncthing TCP sync
        53317 # LocalSend TCP transfer
      ];
      allowedUDPPorts = [
        22000 # Syncthing QUIC sync
        21027 # Syncthing discovery
        53317 # LocalSend UDP discovery
      ]
      ++ lib.optional config.services.tailscale.enable config.services.tailscale.port;
      trustedInterfaces = lib.optional config.services.tailscale.enable config.services.tailscale.interfaceName;
      checkReversePath = false;
    };
  };

  environment.systemPackages = lib.mkIf (!config.networking.firewall.checkReversePath) (
    with pkgs;
    [
      wireguard-tools
      proton-vpn
      v2raya
    ]
  );

  security.polkit.enable = true;

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      hplipWithPlugin
    ];
  };

  services.logind = {
    enable = true;
    settings = {
      Login = {
        HandlePowerKey = "ignore";
        HandleLidSwitch = "lock";
        HandleLidSwitchDocked = "lock";
        HandleLidSwitchExternalPower = "lock";
      };
    };
  };

  services.udev = {
    enable = true;
    extraRules = ''
      # IO Scheduler
      # HDD
      ACTION=="add|change", KERNEL=="sd[a-z]*", ENV{DEVTYPE}=="disk", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
      # SSD
      ACTION=="add|change", KERNEL=="sd[a-z]*|mmcblk[0-9]*", ENV{DEVTYPE}=="disk", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="mq-deadline"
      # NVMe SSD
      ACTION=="add|change", KERNEL=="nvme[0-9]*", ENV{DEVTYPE}=="disk", ATTR{queue/scheduler}="none"
    '';
  };

  services.tailscale = {
    enable = true;
    extraSetFlags = [ "--ssh" ];
  };

  systemd.services.tailscaled.wantedBy = lib.mkIf config.services.tailscale.enable (lib.mkForce [ ]);

  services.power-profiles-daemon.enable = true;

  services.upower = {
    enable = true;
    usePercentageForPolicy = true;
    allowRiskyCriticalPowerAction = false;
    percentageLow = 20;
    percentageCritical = 10;
    percentageAction = 5;
    timeLow = 1200;
    timeCritical = 300;
    timeAction = 120;
    criticalPowerAction = "HybridSleep";
  };

  services.fwupd.enable = true;

  services.openssh.enable = false;
  systemd.services.sshd.wantedBy = lib.mkIf config.services.openssh.enable (lib.mkForce [ ]);

  programs.dconf.enable = true;

  programs.mango.enable = true;

  programs.niri.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
    package = pkgs.appimage-run;
  };

  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
  };

  programs.gpu-screen-recorder.enable = cfg.enable;

  services.displayManager.noctalia-greeter = {
    enable = cfg.enable;
    greeter-args = "";
    settings = {
      session.default = "mango";
      keyboard.layout = "us";
      idle.timeout = 600;
      appearance.hide_logo = true;
      cursor = {
        package = pkgs.nordzy-cursor-theme;
        name = "Nordzy-cursors";
        size = 32;
      };
    };
  };
}
