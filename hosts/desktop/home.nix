{ config, pkgs, inputs, ... }:

{

  home.username = "baldr";
  home.homeDirectory = "/home/baldr_new";

  # git 相关配置
  programs.git = {
    enable = true;
    settings = {
    user.name = "GuangmingYao";
    user.email = "YGM_Baldr@163.com";
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true; # Ensures proper fish shell integration
  };

  programs.fzf = {
    enable = true;
    defaultOptions = [ "--height 40%" "--layout reverse" ];
  };

  programs.fish = {
    shellAliases = {
        # ll = "eza -l";
        # la = "eza -a";
        # ls = "eza";
        "tree" = "eza --tree";
        "ld" = "eza -ld */ --no-quotes --time-style long-iso";
        "lla" = "eza -lah --no-quotes --time-style long-iso";
        "ll" = "eza -lh --no-quotes --time-style long-iso";
        "llr" = "eza -lhr --no-quotes --time-style long-iso";
        "lls" = "eza -lh -s size --no-quotes --time-style long-iso";
        "llt" = "eza -lh -s time --no-quotes --time-style long-iso";
        "lltr" = "eza -lhr -s time --no-quotes --time-style long-iso";
    };
    interactiveShellInit = "starship init fish | source";
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;
    enableZshIntegration = true;
    settings = {
      include = [ "starship.rs/presets/nerd-font-symbols.toml" ];
      # Optional: Customize specific symbols
      nix_shell = {
        symbol = " ";
        format = "[$symbol$state]($style) ";
      };
    };
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 13.0;
    };
    themeFile = "Catppuccin-Mocha";
    settings = {
      cursor_trail = 200;
      background_opacity = 0.85;

      strip_trailing_spaces = "smart";
      macos_option_as_alt = "yes";
      macos_quit_when_last_window_closed = true;
      copy_on_select = "yes";
      confirm_os_window_close = 0;
      scrollback_lines = 10000;
      enable_audio_bell = false;
      mouse_hide_wait = 60;
      update_check_interval = 0;

      ## Tabs
      tab_title_template = "{index}";
      active_tab_font_style = "normal";
      inactive_tab_font_style = "normal";
      tab_bar_style = "powerline";
      tab_powerline_style = "round";
      active_tab_foreground = "#1e1e2e";
      active_tab_background = "#cba6f7";
      inactive_tab_foreground = "#bac2de";
      inactive_tab_background = "#313244";
    };
  };




  home.stateVersion = "25.11";
}
