{config, lib, pkgs, ...}:
{

 environment.systemPackages = with pkgs; [
	protege
	vim
	wget
	git
	meson
	ninja
	nodejs
	gettext
	arduino-ide
	fritzing
	(python3.withPackages (python-pkgs: with python-pkgs; [
	 pandas
	 requests
	]))

 ];

}

