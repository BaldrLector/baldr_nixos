# Desktop 主机配置
# 导入硬件配置和主机特定的系统设置
{ config, pkgs, inputs,... }:

{
  imports = [
    ./hardware.nix
  ];

  nixpkgs.config.allowUnfree = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Recommended for Steam/Wine
  };

  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    open=true;
  };
  #nixpkgs.config.cudaSupport = true;

  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
    ];
    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = [ "JetBrainsMono Nerd Font" ];
      };
    };
  };

  environment.systemPackages = with pkgs; [

    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default

    cudatoolkit
    linuxPackages.nvidia_x11
#     cudaPackages.cuda_cudart
#     cudaPackages.cuda_nvcc
#     cudaPackages.cuda_cccl
#     cudaPackages.cudnn

    vim
    neovim
    neovide
    kitty
    tabby
    fzf
    zoxide
    yazi
    zsh
    fish
    oh-my-zsh
    starship

    wget
    tree
    git
    curl
    fastfetch
    zip
    xz
    unzip
    p7zip
    ripgrep # recursively searches directories for a regex pattern
    jq # A lightweight and flexible command-line JSON processor
    yq-go # yaml processor https://github.com/mikefarah/yq
    eza # A modern replacement for ‘ls’
    autojump

    # networking tools
    mtr # A network diagnostic tool
    iperf3
    dnsutils  # `dig` + `nslookup`
    ldns # replacement of `dig`, it provide the command `drill`
    aria2 # A lightweight multi-protocol & multi-source command-line download utility
    socat # replacement of openbsd-netcat
    nmap # A utility for network discovery and security auditing
    ipcalc  # it is a calculator for the IPv4/v6 addresses

    # misc
    cowsay
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg

    # nix related
    nix-output-monitor

    # productivity
    hugo # static site generator
    glow # markdown previewer in terminal

    btop  # replacement of htop/nmon
    iotop # io monitoring
    iftop # network monitoring

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    # system tools
    sysstat
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb
    tmux

    python3
    conda
    openjdk
    gcc
    cmake
    ninja
    llvm
    clang
    clang-tools
    nodejs
    cargo
    go

    # Hyprland Stuff
    power-profiles-daemon
    wofi 
    rofi
    hyprlauncher
    hyprpaper
    hyprlock
    hypridle
    hyprpolkitagent
    pyprland
    hyprlang
    hyprshot
    hyprcursor
    mesa
    nwg-displays
    nwg-look
    waypaper
    waybar
    hyprland-qt-support

    clash-verge-rev
    podman
    podman-compose

  ];
  programs.niri.enable = true;
  programs.xwayland.enable = true;

  programs.clash-verge = {
    enable = true;
    serviceMode = true;
    tunMode = true;
    autoStart = true;
  };

  programs.hyprland = {
    enable = true;
    # set the flake package
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  };


  system.stateVersion = "25.11";
}
