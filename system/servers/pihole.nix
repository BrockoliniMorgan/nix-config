# TODO: Test
{
  services.pihole-ftl.lists = [
    {
      url = "https://easylist.to/easylist/easylist.txt";
    }
  ];
  services.pihole-web.ports = [ 8080 ];
}
