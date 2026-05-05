{ config, lib, pkgs, ... }:

{

 environment.systemPackages = with pkgs; [
	adwsteamgtk
	mangohud
	protonup-ng
	heroic
	lact
	mangojuice
	arrpc
	vesktop
];

 ##Steam
 programs = {

	steam.enable = true;
	steam.protontricks.enable = true;
	gamemode.enable = true;
	steam.gamescopeSession.enable = true;
 };

##OBS config
  programs.obs-studio = {
    enable = true;

    plugins = with pkgs.obs-studio-plugins; [
      wlrobs
      obs-backgroundremoval
      obs-pipewire-audio-capture
      obs-vaapi #optional AMD hardware acceleration
      obs-gstreamer
      obs-vkcapture
    ];
  };
}
