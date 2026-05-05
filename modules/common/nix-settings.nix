# Nix 基础设置 - 所有平台通用
{ lib, pkgs, ... }:

{
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      substituters = [ "https://cache.nixos.org" ];
      trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
    };
    
    # 定期自动清理
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    
    # 自动优化存储
    optimise = {
      automatic = true;
      dates = [ "weekly" ];
    };
  };
  
  # 允许非自由软件
  nixpkgs.config.allowUnfree = true;
}
