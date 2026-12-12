{ ... }: {
  home.username = "deck";
  home.homeDirectory = "/home/deck";
  home.packages = [ pkgs.gcc ];
}
