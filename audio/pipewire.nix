{ lib, config, pkgs, ... }:
{

security.rtkit.enable = true;
services.pulseaudio.enable = false;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  jack.enable = true;
  wireplumber.enable = true;

  # Configuración base de baja latencia
  extraConfig.pipewire."92-low-latency" = {
    "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.quantum" = 512;
      "default.clock.min-quantum" = 256;
      "default.clock.max-quantum" = 1024;
    };
  };

  # Configuración para pipewire-pulse
  extraConfig.pipewire-pulse."92-hotplug-fix" = {
    "pulse.cmd" = [
      { cmd = "load-module"; args = "module-always-sink"; flags = [ "" ]; }
      { cmd = "load-module"; args = "module-switch-on-connect"; flags = [ "" ]; }
    ];
  };
};

# WirePlumber se configura aparte (opción correcta)
services.pipewire.wireplumber.extraConfig = {
  "92-fiio-fix" = {
    "monitor.alsa.rules" = [
      {
        matches = [
          { "device.name" = "~alsa_card.*"; }
        ];
        apply_properties = {
          "api.alsa.period-size" = 512;
          "api.alsa.headroom" = 512;
          "api.alsa.disable-mmap" = false;
          "api.alsa.use-chmap" = false;
        };
      }
      # Regla específica para FiiO
      {
        matches = [
          { "alsa.card_name" = "~*BTR3K*"; }
          { "device.name" = "~alsa_card.*"; }
        ];
        apply_properties = {
          "device.profile" = "output:analog-stereo";
          "api.alsa.period-size" = 256;
          "api.alsa.headroom" = 256;
          "node.nick" = "FiiO BTR3K";
        };
      }
    ];
  };
};
}
