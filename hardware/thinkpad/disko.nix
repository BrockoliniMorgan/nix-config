{
  disko.devices.disk.main = {
    device = "/dev/disk/by-id/nvme-KBG6AZNV1T02_LA_KIOXIA_6F5PS38DZ2B9";
    content.partitions = {
      luks.size = "500G";
      arch-boot = {
        name = "ARCHBOOT";
        size = "1G";
        type = "EF00";
        priority = 600;
        content = {
          type = "filesystem";
          format = "vfat";
        };
      };
      arch = {
        name = "arch";
        size = "200G";
        priority = 700;
        content = {
          type = "filesystem";
          format = "ext4";
        };
      };
      extra-boot = {
        name = "EXTRABOOT";
        size = "1G";
        type = "EF00";
        priority = 800;
        content = {
          type = "filesystem";
          format = "vfat";
        };
      };
      extra = {
        name = "extra";
        size = "200G";
        priority = 900;
        content = {
          type = "filesystem";
          format = "ext4";
        };
      };
    };
  };
}
