# KDE Plasma 6 桌面环境配置
{ config, pkgs, ... }:

{
  # 启用 X11（即使主要使用 Wayland，某些应用仍需要）
#   services.xserver.enable = true;

  # SDDM 显示管理器
  services.displayManager.sddm.enable = true;
  
  # KDE Plasma 6
  services.desktopManager.plasma6.enable = true;

  # 键盘布局
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # 打印服务
  services.printing.enable = true;

  # 启用 Firefox
  programs.firefox.enable = true;
}
