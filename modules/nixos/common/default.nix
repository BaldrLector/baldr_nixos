# NixOS 通用配置入口
# 导入所有 NixOS 通用模块
{ config, pkgs, ... }:

{
  imports = [
    ./boot.nix
    ./locale.nix
    ./networking.nix
    ./sound.nix
    ./users.nix
  ];
}
