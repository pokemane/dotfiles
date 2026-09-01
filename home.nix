{ pkgs, ... }: {
  home.stateVersion = "26.05";  # pin to whatever's current when you start; don't bump casually later
  home.packages = with pkgs; [ ripgrep fzf ];
  programs.git.enable = true;
  programs.home-manager.enable = true;
  # programs.zsh, programs.neovim, etc.
}
