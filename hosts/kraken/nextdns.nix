{
  config,
  custom,
  ...
}:
{
  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSOverTLS = "true";
      DNSSEC = "false";
      Domains = [ "~." ];
      FallbackDNS = [ ];
    };
  };

  sops = {
    secrets.nextdns_id = { };

    templates."nextdns-resolved.conf" = {
      path = "/etc/systemd/resolved.conf.d/nextdns.conf";
      owner = "systemd-resolve";
      group = "systemd-resolve";
      content = ''
        [Resolve]
        DNS=45.90.28.0#${custom.systemInfo.host}-${config.sops.placeholder.nextdns_id}.dns.nextdns.io
        DNS=2a07:a8c0::#${custom.systemInfo.host}-${config.sops.placeholder.nextdns_id}.dns.nextdns.io
        DNS=45.90.30.0#${custom.systemInfo.host}-${config.sops.placeholder.nextdns_id}.dns.nextdns.io
        DNS=2a07:a8c1::#${custom.systemInfo.host}-${config.sops.placeholder.nextdns_id}.dns.nextdns.io
      '';
      restartUnits = [ "systemd-resolved.service" ];
    };
  };
}
