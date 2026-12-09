{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "btw";
  networking.networkmanager.enable = true;
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  time.timeZone = "America/Sao_Paulo";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_BR.UTF-8";
    LC_IDENTIFICATION = "pt_BR.UTF-8";
    LC_MEASUREMENT = "pt_BR.UTF-8";
    LC_MONETARY = "pt_BR.UTF-8";
    LC_NAME = "pt_BR.UTF-8";
    LC_NUMERIC = "pt_BR.UTF-8";
    LC_PAPER = "pt_BR.UTF-8";
    LC_TELEPHONE = "pt_BR.UTF-8";
    LC_TIME = "pt_BR.UTF-8";
  };
  
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.displayManager.defaultSession = "hyprland";

  programs.hyprland = {
      enable = true;
      xwayland.enable = true;
  };

  programs.firefox.enable = true;

  services.flatpak.enable = true;

  programs.fish.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users."bed" = {
    isNormalUser = true;
    shell = pkgs.fish;
    description = "bed";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
kitty
fastfetch
noctalia
mpv
eog
obs-studio
discord
cava
lavat
tty-clock
nemo
btop
nwg-look
prismlauncher
git
wget
kdePackages.kdenlive
cmatrix
vscodium
  ];

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true; 
   };

  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.devmon.enable = true;

  fileSystems."/mnt/otuka" = {
    device = "/dev/disk/by-uuid/211ed32d-abdc-40ec-8c27-16e1088e4bb5";
    fsType = "ext4";
    options = [
      "defaults"
      "nofail"
    ];
  };

  system.stateVersion = "26.05";

}
