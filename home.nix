{ pkgs, config, ... }: {
  home.stateVersion = "26.05";  # pin to whatever's current when you start; don't bump casually later
  home.packages = with pkgs; [ ripgrep fzf gcc rustc cargo uv fd nodejs neovim gh _1password-cli _1password-gui ];
  programs.git.enable = true;
  programs.home-manager.enable = true;
  # programs.zsh, programs.neovim, etc.
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim";
  programs.fish.enable = true;
  programs.fish.plugins = [
    { name = "tide"; src = pkgs.fishPlugins.tide.src; }
  ];
  programs.lazygit.enable = true;
}
