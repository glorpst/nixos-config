{ inputs, ... }: {

  flake.homeManagerModules.laptopHome =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      dotfiles = "${config.home.homeDirectory}/nixos/config";
      create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

      configs = {
        alacritty = "alacritty";
        foot = "foot";
        hypr = "hypr";
        kitty = "kitty";
        nvim = "nvim";
        vesktop = "vesktop";
        waybar = "waybar";
        zsh = "zsh";

        gtk_theme = "gtk_theme";
        icon_theme = "icon_theme";
      };
    in

    {
      home.stateVersion = "24.05"; # no touch

      programs = {
        home-manager.enable = true;
      };

      services = {
        mako.enable = true;
      };

      imports = [
        inputs.nvf.homeModules.default
      ];

      home.file = {
        ".local/share/themes/ClassicPlatinumStreamlined".source =
          ../../../config/gtk_theme/ClassicPlatinumStreamlined;
        ".local/share/icons/RetroismIcons".source = ../../../config/icon_theme/RetroismIcons;

      };

      gtk = {
        enable = true;

        gtk4.theme = null;

        theme = {
          name = "ClassicPlatinumStreamlined";
          package = null;
        };

        iconTheme = {
          name = "RetroismIcons";
          package = null;
        };
      };

      qt = {
        enable = true;
        platformTheme.name = "gtk3";
        style.name = "gtk3"; # change back to 2 if desired
      };

      programs.git = {
        enable = true;
        settings = {
          user = {
            name = "glorpst";
            email = "128099126+glorpst@users.noreply.github.com";
          };
          init.defaultBranch = "main";
          # pull.rebase = true;
          url."git@github.com:".insteadOf = "https://github.com/";
        };
      };

      programs.tmux = {
        enable = true;
        plugins = with pkgs.tmuxPlugins; [
          sensible
          {
            plugin = rose-pine;
            extraConfig = ''
              # themes
              set -g @rose_pine_variant 'moon' # main, moon, dawn
              set -g @rose_pine_date_time '%H:%M | %a %b %d'
              set -g @rose_pine_host 'on'
              set -g @rose_pine_user 'on'
              set -g @rose_pine_directory 'on'
              set -g @rose_pine_bar_bg_disable 'on'
              set -g @rose_pine_bar_bg_disabled_color_option 'default'
            '';
          }
        ];
        extraConfig = ''
          set -g mouse on
          set -g base-index 1
          set -g pane-base-index 1
          set-window-option -g pane-base-index 1
          set-option -g renumber-windows on
          set-option -g detach-on-destroy off

          bind h select-pane -L
          bind j select-pane -D
          bind k select-pane -U
          bind l select-pane -R

          bind | split-window -h -c "#{pane_current_path}"
          bind - split-window -v -c "#{pane_current_path}"

          bind-key -r f run-shell 'tmux neww ~/nixos/config/tmux/scripts/tmux-sessionizer'

          set -g status-position top
        '';
      };

      home.packages = with pkgs; [
        ripgrep
        nil
        nixpkgs-fmt
        nodejs
        gcc
        gnumake
        gdb
        odin
        rustc
        cargo
        wlr-randr
        hyprland
        hyprpaper
        hyprshot
        quickshell
        nemo
        nwg-look
        wl-clipboard
        mako
        grim
        slurp
        swappy
        dconf
        jq
        socat
        qt5.qtwayland
        qt6.qtwayland
        udiskie
        swaybg
        vesktop

        tmux
        firefox
        alacritty
        foot
        kitty

      ];

      home.sessionVariables = {
        ZDOTDIR = "$HOME/.config/zsh";
        NIXOS_OZONE_WL = "1";
        ELECTRON_OZONE_PLATFORM_HINT = "auto";
      };

      home.file.".zshenv".text = ''export ZDOTDIR="$HOME/.config/zsh"'';

      xdg.configFile = builtins.mapAttrs (name: subpath: {
        source = create_symlink "${dotfiles}/${subpath}";
        recursive = true;
      }) configs;

    };
}
