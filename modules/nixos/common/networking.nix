# 网络配置
{ config, pkgs, ... }:

{
  # 主机名
  networking.hostName = "nixos";
  
  # NetworkManager 管理网络
  networking.networkmanager.enable = true;
  
  # 禁用 wpa_supplicant，由 NetworkManager 处理
  # networking.wireless.enable = true;

  # 代理配置（默认禁用，需要时取消注释）
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # 防火墙配置（保持默认）
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # networking.firewall.enable = false;
}
