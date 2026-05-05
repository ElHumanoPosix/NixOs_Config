{config, lib, pkgs, ...}:

{
	
 services = {

	displayManager.gdm.enable = true;
	desktopManager.gnome.enable = true;
	gnome.core-apps.enable = true;
	gnome.core-developer-tools.enable = true;

 };

 environment.systemPackages = with pkgs; [


	rewaita
	
	gnomeExtensions.blur-my-shell
	gnomeExtensions.just-perfection
	gnomeExtensions.open-bar
	gnomeExtensions.user-themes
	gnomeExtensions.appindicator
	gnomeExtensions.vitals
	gnomeExtensions.quick-settings-audio-panel
	gnome-tweaks
	gnome-terminal
];

 programs.kdeconnect = {
	enable = true;
	package = pkgs.gnomeExtensions.gsconnect;
 };

 networking.firewall = rec {
	allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
	allowedUDPPortRanges = allowedTCPPortRanges;
 };

programs.dconf.profiles.user.databases = [
    {
      settings = {
        "org/gnome/mutter" = {
          experimental-features = [
            "scale-monitor-framebuffer" # Enables fractional scaling (125% 150% 175%)
            "variable-refresh-rate" # Enables Variable Refresh Rate (VRR) on compatible displays
            "xwayland-native-scaling" # Scales Xwayland applications to look crisp on HiDPI screens
            "autoclose-xwayland" # automatically terminates Xwayland if all relevant X11 clients are gone
          ];
        };
      };
    }
  ];

}
