{ pkgs, config, ... }:

let
  user = import ./src/user.nix;
  version = "26.11";
in
{
  imports = [
    ./hardware-configuration.nix
    ./src/audio.nix
    ./src/desktop.nix
    ./src/editor.nix
    ./src/fonts.nix
    ./src/git.nix
    ./src/input.nix
    ./src/languages.nix
    ./src/packages.nix
    ./src/shell.nix
    ./src/terminal.nix
    ./src/timezone.nix
  ];

  environment.sessionVariables = {
    GOPATH = "$HOME/.go";
    #MESA_GL_VERSION_OVERRIDE = "4.3";
    #MESA_GLSL_VERSION_OVERRIDE = "430";
    LIBVA_DRIVER_NAME = "iHD";
  };

  hardware = {
    enableRedistributableFirmware = true;
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
        intel-compute-runtime
      ];
    };
  };

  boot = {
    loader.grub = {
      enable = true;
      efiSupport = false;
      device = "nodev";
      useOSProber = true;
      configurationLimit = 3;
    };
    extraModulePackages = with config.boot.kernelPackages; [ v4l2loopback ];
    kernelModules = [ "v4l2loopback" ];
    kernelParams = [ "threadirqs" "i915.enable_guc=3" ];
  };

  networking = {
    hostName = "X230T";
    wireless.enable = true;
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowedTCPPorts = [ ];
      allowedUDPPorts = [ ];
    };
  };

  nix.settings.auto-optimise-store = true;
  nixpkgs.config.allowUnfree = true;
  powerManagement.cpuFreqGovernor = "performance";
  system = {
    stateVersion = version;
    autoUpgrade = {
      enable = true;
      channel = "https://channels.nixos.org/nixos-${version}";
      dates = "08:00";
      operation = "switch";
      runGarbageCollection = true;
    };
  };

  services = {
    openssh = {
      enable = true;
      settings.AcceptEnv = [
        "LANG"
        "LC_*"
        "LC_ALL"
        "LANGUAGE"
        "XMODIFIERS"
      ];
    };
    libinput.enable = true;
    printing.enable = true;
  };

  security.sudo = {
    enable = true;
    extraConfig = ''
      Defaults lecture = never
      Defaults pwfeedback
    '';
  };

  users.users.${user.name} = {
    isNormalUser = true;
    description = user.name;
    extraGroups = [
      "networkmanager"
      "video"
      "wheel"
    ];
  };

  documentation = {
    enable = true;
    dev.enable = true;
    doc.enable = true;
    info.enable = true;
    nixos = {
      enable = true;
      includeAllModules = true;
    };
    man = {
      man-db.enable = true;
      mandoc.enable = false;
      cache = {
        enable = true;
        generateAtRuntime = true;
      };
    };
  };
}
