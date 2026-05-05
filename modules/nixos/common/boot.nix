# 引导配置
{ config, pkgs, ... }:

{
  # systemd-boot 引导加载器
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
    grub.enable = true;
  };
}
