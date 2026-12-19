{ config, inputs, pkgs, ... }:
{
  imports = [ inputs.umbriel.homeModules.default inputs.noctalia.homeModules.default ];
  home.stateVersion = "26.11";
  home.packages = with pkgs; [
    acpi
    inputs.antigravity-nix.packages.${pkgs.stdenv.hostPlatform.system}.google-antigravity-cli
    bitwarden-desktop
    btop
    cachix
    clang
    claude-code
    fastfetch
    firefox
    mpv
    networkmanagerapplet
    parted
    powertop
    libqalculate
    tailscale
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
  programs.umbriel = {
    enable = true;
    settings = {
      output = {
        HDMI-A-1 = {
	  scale = 2;
	};
      };
      general = {
	xwayland = true;
	xwayland_native_resolution = true;
	show_cheatsheet = false;
	autostart = ["noctalia"];
      };
      input.focus.follows_mouse = "always";
      appearance = {
        opaque_fullscreen = true;
	blur.enabled = false;
        prefer_no_csd = true;
	corner_radius = 0;
      };
      layout.gap = 16;
      keybinds = {
	"Mod+Return" = { action = "spawn kitty"; repeat = false; };
	"Mod" = "spawn noctalia msg panel-toggle launcher";
	"Mod+Q" = { action = "window-close"; repeat = false; };
	"Mod+Escape" = "session-quit";
	"Mod+Shift+Escape" = { action = "shortcuts-inhibit-toggle"; allow_when_inhibited = true; repeat = false; };

	"XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up"; allow_when_locked = true; };
	"XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down"; allow_when_locked = true; };
	"XF86AudioMute" = { action = "spawn noctalia msg volume-mute"; allow_when_locked = true; repeat = false; };
	"XF86AudioPlay" = { action = "spawn noctalia msg media toggle"; allow_when_locked = true; repeat = false; };
	"XF86AudioNext" = { action = "spawn noctalia msg media next"; allow_when_locked = true; };
	"XF86AudioPrev" = { action = "spawn noctalia msg media previous"; allow_when_locked = true; };
	"XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up"; allow_when_locked = true; };
	"XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down"; allow_when_locked = true; };

	"Mod+Left" = "window-focus-left";
	"Mod+Down" = "window-focus-down";
	"Mod+Up" = "window-focus-up";
	"Mod+Right" = "window-focus-right";
	"Mod+H" = "window-focus-left";
	"Mod+J" = "window-focus-down";
	"Mod+K" = "window-focus-up";
	"Mod+L" = "window-focus-right";
	"Mod+F1" = "window-focus-next";
	"Mod+Shift+Left" = "column-move-left";
	"Mod+Shift+Down" = "window-move-down";
	"Mod+Shift+Up" = "window-move-up";
	"Mod+Shift+Right" = "column-move-right";

	"Mod+T" = { action = "window-toggle-floating"; repeat = false; };
	"Mod+Shift+T" = { action = "window-focus-switch-floating"; repeat = false; };
	"Mod+P" = { action = "window-toggle-pinned"; repeat = false; };
	"Mod+M" = { action = "window-toggle-maximize-to-edges"; repeat = false; };
	"Mod+F" = { action = "window-toggle-fullscreen"; repeat = false; };
	"Mod+Ctrl+F" = { action = "window-toggle-maximize"; repeat = false; };
	"Mod+R" = "window-cycle-primary-extent";
	"Mod+Shift+R" = "window-cycle-primary-extent-back";
	"Mod+Minus" = "window-modify-primary-extent -0.02";
	"Mod+Equal" = "window-modify-primary-extent +0.02";
	"Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
	"Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
	"Mod+Comma" = "window-consume-left";
	"Mod+Period" = "window-consume-right";
	"Mod+Ctrl+Comma" = "window-consume-from-left";
	"Mod+Ctrl+Period" = "window-consume-from-right";
	"Mod+W" = { action = "column-toggle-tabbed"; repeat = false; };
	"Mod+Alt+Right" = "column-focus-tab-next";
	"Mod+Alt+Left" = "column-focus-tab-previous";
	"Mod+WheelUp" = "window-focus-left";
	"Mod+WheelDown" = "window-focus-right";
	"Mod+O" = { action = "overview-toggle"; repeat = false; };

	"Mod+Ctrl+Page_Down" = "workspace-move-to-output-next";
	"Mod+Ctrl+Page_Up" = "workspace-move-to-output-previous";
	"Mod+1" = "workspace-switch 1";
	"Mod+2" = "workspace-switch 2";
	"Mod+3" = "workspace-switch 3";
	"Mod+4" = "workspace-switch 4";
	"Mod+5" = "workspace-switch 5";
	"Mod+6" = "workspace-switch 6";
	"Mod+7" = "workspace-switch 7";
	"Mod+8" = "workspace-switch 8";
	"Mod+9" = "workspace-switch 9";
	"Mod+Shift+1" = "window-move-to-workspace 1";
	"Mod+Shift+2" = "window-move-to-workspace 2";
	"Mod+Shift+3" = "window-move-to-workspace 3";
	"Mod+Shift+4" = "window-move-to-workspace 4";
	"Mod+Shift+5" = "window-move-to-workspace 5";
	"Mod+Shift+6" = "window-move-to-workspace 6";
	"Mod+Shift+7" = "window-move-to-workspace 7";
	"Mod+Shift+8" = "window-move-to-workspace 8";
	"Mod+Shift+9" = "window-move-to-workspace 9";

	"Mod+Shift+Space" = { action = "window-move-to-scratchpad"; repeat = false; };
	"Mod+Space" = "scratchpad-toggle";
	"Mod+Ctrl+Space" = { action = "window-restore-from-scratchpad"; repeat = false; };
	"Mod+Tab" = "scratchpad-focus-next";
      };
    };
  };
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
    extraConfig.XDG_PROJECTS_DIR= "${config.home.homeDirectory}/projects";
  };
}
