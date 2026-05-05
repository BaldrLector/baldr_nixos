# 用户配置
{ config, pkgs, ... }:

{
  # 用户配置
  users.users.baldr = {
    isNormalUser = true;
    description = "Baldr";
    group = "baldr";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [
      kdePackages.kate
      firefox
      google-chrome
      blender
      vscode
      claude-code
      kiro
#       code-cursor
      cherry-studio
    ];
  };
  users.groups.baldr = {};


  users.users.baldr2 = {
  isNormalUser = true;
  description = "Baldr";
  group = "baldr2";
  password = "0408";
  extraGroups = [
    "networkmanager"
    "wheel"
  ];
  packages = with pkgs; [
    kdePackages.kate
    firefox
    google-chrome
    blender
    vscode
    claude-code
    kiro
    cherry-studio
  ];
  };
  users.groups.baldr2 = {};

}
