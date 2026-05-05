{ config, lib, pkgs, ... }:

{
/*  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
*/


###Games00
 fileSystems."/home/john_gats_00/Documents/.partitions/Games00"={
	device = "/dev/disk/by-uuid/fbe8388f-e037-40da-b35e-98e5241fc9fc";
	fsType = "btrfs";
	options = [
	 "defaults"
	 "noatime"
	 "compress=zstd:1"
	 "ssd"
	 "discard=async"
	 "space_cache=v2"
	];
 };


##Multimedia00
 fileSystems."/home/john_gats_00/Documents/.partitions/Multimedia00" = {
	device = "/dev/disk/by-uuid/ccc39d54-6e04-4066-9a2f-11a9a8dd9e66";
	fsType = "btrfs";
	options = [
	 "defaults"
	 "noatime"
	 "compress=zstd:1"
	 "ssd"
	 "discard=async"
	 "space_cache=v2"
	];
 };

}
