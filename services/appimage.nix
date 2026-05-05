{config, lib, pkgs, ...}:

{

 environment.systemPackages = with pkgs; [
	steam-run
	appimage-run
	glib
	binutils
	bintools
	
];

 programs.appimage = {

        enable = true;
        binfmt = true;
 };

 programs.appimage.package = pkgs.appimage-run.override {
        extraPkgs = pkgs: [
         pkgs.libpng
         pkgs.libxkbfile

        ]; 
 };

}
