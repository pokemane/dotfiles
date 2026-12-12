{ pkgs, config, ... }: {
  home.stateVersion = "26.05";  # pin to whatever's current when you start; don't bump casually later
  home.packages = with pkgs; [ ripgrep fzf rustc cargo uv fd nodejs neovim gh codex cloc ];
  programs.git.enable = true;
  programs.home-manager.enable = true;
  # programs.zsh, programs.neovim, etc.
  xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim";
  programs.fish.enable = true;
  programs.fish.plugins = [
    { name = "tide"; src = pkgs.fishPlugins.tide.src; }
  ];
  programs.lazygit.enable = true;
  programs.direnv = {
    enable = true;
    # caches `use flake` evaluation and pins the devShell as a GC root,
    # so entering a project dir is instant and nix-collect-garbage can't
    # rip the shell out from under you
    nix-direnv.enable = true;
  };
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.package = pkgs.nix;
}
