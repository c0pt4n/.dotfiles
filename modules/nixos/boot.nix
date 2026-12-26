{ lib, ... }: {
  boot = {
    tmp = {
      useTmpfs = true;
      tmpfsSize = "50%";
      cleanOnBoot = true;
    };
    kernelModules = [ "tcp_bbr" ];
    kernel.sysctl = {
      "vm.max_map_count" = 2147483642;
      "vm.dirty_background_bytes" = 33554432;
      "vm.dirty_bytes" = 134217728;
      "vm.swappiness" = 100;
      "vm.vfs_cache_pressure" = 50;
      "net.core.default_qdisc" = "fq";
      "net.ipv4.tcp_congestion_control" = "bbr";
      "net.ipv4.tcp_mtu_probing" = 1;
      "net.ipv4.tcp_slow_start_after_idle" = 0;
      "net.core.netdev_max_backlog" = 4000;
    };
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        enable = true;
        configurationLimit = lib.mkDefault 10;
        consoleMode = lib.mkDefault "max";
      };
    };
    supportedFilesystems = {
      btrfs = lib.mkDefault true;
      ntfs = lib.mkDefault true;
      vfat = lib.mkDefault true;
      exfat = lib.mkDefault true;
      ext4 = lib.mkDefault true;
    };
  };
}
