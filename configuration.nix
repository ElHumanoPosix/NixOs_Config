{ config, lib, pkgs, ... }:

{
  imports =
    [
	./hardware/hardware-configuration.nix
	./hardware/gpu.nix
 	./storage/nvme.nix
	./wm_dm/gnome/gnome.nix
	./gaming/gaming.nix
	./audio/easyeffects.nix
	./audio/pipewire.nix
	./services/flatpak.nix
	./services/appimage.nix
	./development/packages.nix
	./development/virtualisation.nix
    ];

 ##boot-kernel

 boot.loader.limine.enable = true;
 boot.kernelPackages = pkgs.linuxPackages_latest;

 ##NetWork

 networking.hostName = "g_nixos";
 networking.networkmanager.enable = true;

 time.timeZone = "America/Mexico_City";

 i18n.defaultLocale = "en_US.UTF-8";

 users.users.john_gats_00 = {
	isNormalUser = true;
	extraGroups = [ 
	 "wheel" 
	 "dialout" #Allow access to serial devices (for Arduino dev)

	];
   };

 ##SSH
  programs.gnupg.agent = {
     enable = true;
     enableSSHSupport = true;
 };

 ##Experimental

 nix.settings.experimental-features = [ "nix-command" "flakes" ];

 ##autoclean
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 5d";
  };

  boot.kernelModules = [ "tcp_bbr" ]; # FIX: Network Congestion Control (Helps with packet jitter)
  boot.kernel.sysctl = {
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "fq";
    "net.core.wmem_max" = 1073741824;
    "net.core.rmem_max" = 1073741824;
    "net.ipv4.tcp_rmem" = "4096 87380 1073741824";
    "net.ipv4.tcp_wmem" = "4096 87380 1073741824";
  };

 environment.systemPackages = with pkgs; [
	tonearm
	gimp
        joplin-desktop
        telegram-desktop
        libreoffice-qt
	clapper
	fastfetch
        transmission_4-gtk
        vlc
 ];

 ##NonFree
 nixpkgs.config.allowUnfree = true;

 ##fwupd
 services.fwupd.enable = true;

 system.stateVersion = "26.05";

}

