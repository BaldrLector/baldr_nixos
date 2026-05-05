# 本地化配置 - 中文环境
{ config, pkgs, ... }:

{
  # 时区设置
  time.timeZone = "Asia/Shanghai";

  # 国际化配置
  i18n = {
    defaultLocale = "en_US.UTF-8";
    supportedLocales = [ 
      "zh_CN.UTF-8/UTF-8" 
      "en_US.UTF-8/UTF-8" 
    ];
    
    extraLocaleSettings = {
      LC_ADDRESS = "zh_CN.UTF-8";
      LC_IDENTIFICATION = "zh_CN.UTF-8";
      LC_MEASUREMENT = "zh_CN.UTF-8";
      LC_MONETARY = "zh_CN.UTF-8";
      LC_NAME = "zh_CN.UTF-8";
      LC_NUMERIC = "zh_CN.UTF-8";
      LC_PAPER = "zh_CN.UTF-8";
      LC_TELEPHONE = "zh_CN.UTF-8";
      LC_TIME = "zh_CN.UTF-8";
    };
  };

  # Fcitx5 输入法配置
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        qt6Packages.fcitx5-chinese-addons
        qt6Packages.fcitx5-configtool
        rime-data 
        fcitx5-rime
        fcitx5-gtk
        librime
      ];
    };
  };
}
