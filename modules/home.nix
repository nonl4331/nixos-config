{
  config,
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.noctalia.homeModules.default ];
  home.stateVersion = "26.11";
  home.packages = with pkgs; [
    acpi
    inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-cli
    bitwarden-desktop
    btop
    cachix
    clang
    claude-code
	emmylua-ls
    fastfetch
    firefox
    mpv
    networkmanagerapplet
    nixd
    nixfmt
    parted
    powertop
    libqalculate
    tailscale
    tree-sitter
    typst
    ripgrep
    rustup
    vesktop
    zathura
    zellij
    zotero
    zsh
  ];
  home.sessionVariables = {
    RUSTUP_HOME = "${config.xdg.dataHome}/rustup";
    CARGO_HOME = "${config.xdg.dataHome}/cargo";
  };
  programs.kitty = {
    enable = true;
    settings = {
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      visual_bell_duration = 0;
      window_alert_on_bell = false;
      bell_on_tab = "no";
    };
  };
  programs.hermes-agent = {
    enable = true;
    desktop.enable = true;
  };
  programs.zsh = {
    enable = true;
    shellAliases.rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config";
  };
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };
  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;
  xdg.configFile."nvim/init.lua".source = ./nvim/init.lua;
  programs.noctalia = {
    enable = true;
    settings = {
      theme = {
        mode = "light";
        builtin = "Catppuccin";
      };
      wallpaper = {
        enabled = true;
        directory = "${config.xdg.userDirs.pictures}/wallpaper";
        automation.enabled = true;
      };
      shell = {
        corner_radius_scale = 0.0;
      };
      bar.default = {
        thickness = 24;
        radius = 0;
      };
      widget.battery = {
        show_label = true;
        type = "battery";
        label_content = "percent";
        device = "auto";
        display_mode = "graphic";
      };
    };
  };
  xdg.userDirs = {
    enable = true;
    desktop = "${config.home.homeDirectory}/desktop";
    documents = "${config.home.homeDirectory}/documents";
    download = "${config.home.homeDirectory}/downloads";
    pictures = "${config.home.homeDirectory}/images";
    videos = "${config.home.homeDirectory}/videos";
    extraConfig.XDG_PROJECTS_DIR = "${config.home.homeDirectory}/projects";
  };
}
