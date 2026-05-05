# 音频配置 - PipeWire
{ config, pkgs, ... }:

{
  # 禁用 PulseAudio，使用 PipeWire
  services.pulseaudio.enable = false;
  
  # 启用实时 kit
  security.rtkit.enable = true;
  
  # PipeWire 配置
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # jack.enable = true;  # 如需 JACK 支持，取消注释
  };
}
