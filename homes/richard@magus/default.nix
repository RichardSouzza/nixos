{ pkgs, ... }:

{
  imports = [
    (../. + "/richard@magus/chezmoi")
    (../. + "/richard@magus/starship")
    (../. + "/richard@magus/zsh")
  ];

  home.stateVersion = "25.05";

  home.packages = with pkgs; [
    codesearch
    chezmoi
  ];
}
