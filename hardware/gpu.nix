{config, lib, pkgs, ...}:
{

 ##Lact Config
 systemd.packages = with pkgs; [ lact ];
 systemd.services.lactd.wantedBy = [ "multi-user.target" ];


 hardware.amdgpu.overdrive.enable = true;
 hardware.amdgpu.overdrive.ppfeaturemask = "0xffffffff";
 boot.kernelParams = ["amdgpu.ppfeaturemask=0xffffffff"]; 

 hardware.graphics = {

        enable = true;
        enable32Bit = true;
 };

}
