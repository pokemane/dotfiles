{ pkgs, ... }: {
  home.stateVersion = "24.05";  # pin to whatever's current when you start; don't bump casually later
  home.packages = with pkgs; [ ripgrep fzf ];
  programs.git.enable = true;
  # programs.zsh, programs.neovim, etc.
}
