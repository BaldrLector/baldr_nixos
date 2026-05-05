# 跨平台通用配置入口
{ config, pkgs, ... }:

{
  imports = [
    ./nix-settings.nix
  ];
}
