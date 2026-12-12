{ config, pkgs, lib, ... }: {
  home.username = "jack";
  home.homeDirectory = "/home/jack";

  # niri + friends: plain files in the repo (live-editable via out-of-store
  # symlink), installed via pacman. No dms/quickshell.
  xdg.configFile."niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/niri/config.kdl";
  xdg.configFile."waybar".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/waybar";
  xdg.configFile."wlogout".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/wlogout";
  xdg.configFile."mako".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/mako";
  xdg.configFile."fuzzel".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/fuzzel";
  xdg.configFile."kitty/kitty.conf".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/kitty/kitty.conf";
  xdg.configFile."kitty/carbonfox.conf".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/kitty/carbonfox.conf";
  xdg.configFile."tmux/tmux.conf".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/tmux/tmux.conf";

  # Tide is installed as a nix plugin, so fisher's install hook never runs and
  # the prompt comes up blank (no tide_* universal vars). Fire the install event
  # once per activation, then apply the tracked settings and carbonfox colors.
  # fish_variables itself stays untracked runtime state; these files are the backup.
  xdg.configFile."fish/tide_settings.fish".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/fish/tide_settings.fish";
  xdg.configFile."fish/carbonfox_tide.fish".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/fish/carbonfox_tide.fish";

  home.activation.tideSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run ${pkgs.fish}/bin/fish -c '
      set fish_function_path ${pkgs.fishPlugins.tide.src}/functions $fish_function_path
      source ${pkgs.fishPlugins.tide.src}/conf.d/_tide_init.fish
      emit _tide_init_install
      source "$HOME/.config/fish/tide_settings.fish"
      source "$HOME/.config/fish/carbonfox_tide.fish"
      set -q tide_left_prompt_items tide_pwd_bg_color; or exit 1
    '
  '';

  # CachyOS's own fish integration (aliases, done.fish, fastfetch greeting) —
  # desktop-only, deck doesn't run CachyOS. Sourced unconditionally (not
  # interactiveShellInit) to match how config.fish sources it today.
  programs.fish.shellInit = ''
    source /usr/share/cachyos-fish-config/cachyos-config.fish
    set -gx SSH_AUTH_SOCK /run/user/(id -u)/ssh-agent.socket
  '';

  # peon-ping hook control, desktop-only for now.
  programs.fish.functions.peon = ''
    bash "$HOME/.claude/hooks/peon-ping/peon.sh" $argv
  '';
}
