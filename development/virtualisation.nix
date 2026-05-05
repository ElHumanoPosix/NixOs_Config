{config, lib, pkgs, ...}:
{

 environment.systemPackages = with pkgs; [

	podman-compose
];


 ##virtualisation ---> Enable common container config files in /etc/containers
 virtualisation.containers.enable = true;
 	virtualisation = {
	 podman = {
		enable = true;
	};
	 };

 virtualisation.libvirtd.enable = true;
 programs.virt-manager.enable = true;




}
