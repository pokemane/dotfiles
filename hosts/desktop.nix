{ config, ... }: {
  home.username = "jack";
  home.homeDirectory = "/home/jack";

  # niri + friends: plain files in the repo (live-editable via out-of-store
  # symlink), installed via pacman. No dms/quickshell.
  xdg.configFile."niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/niri/config.kdl";
  xdg.configFile."waybar".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/waybar";
  xdg.configFile."mako".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/mako";
  xdg.configFile."fuzzel".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/fuzzel";
  xdg.configFile."kitty/kitty.conf".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/kitty/kitty.conf";
  xdg.configFile."kitty/carbonfox.conf".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/kitty/carbonfox.conf";
  xdg.configFile."tmux/tmux.conf".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/tmux/tmux.conf";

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
