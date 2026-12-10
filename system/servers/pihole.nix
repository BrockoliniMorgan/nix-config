# TODO: Test
{
  services.pihole-ftl = {
    openFirewallDNS = true;
    openFirewallDHCP = true;
    openFirewallWebserver = true;
    lists = [
      {
        url = "https://easylist.to/easylist/easylist.txt";
      }
    ];
    settings.dns.upstreams = [
      "8.8.8.8"
      "1.1.1.1"
    ];
    privacyLevel = 3;
  };
  services.pihole-web.ports = [ 8080 ];
}
