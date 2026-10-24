{ ... }: {
  home.username = "jack";
  home.homeDirectory = "/home/jack";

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
