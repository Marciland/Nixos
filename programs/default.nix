{
  imports = [
    ./firefox.nix
    ./steam.nix
  ];

  programs.appimage = {
    enable = true;
    binfmt = true;
  };
}
