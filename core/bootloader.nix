{}: {
  grub = {
    configurationLimit = 5;
    enable = true;
    devices = [ "nodev" ];
    efiSupport = true;
    useOSProber = true;
  };
  efi.canTouchEfiVariables = true;
    }

