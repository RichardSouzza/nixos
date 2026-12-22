{ lib, ... }:

{
  programs.starship = lib.mkForce {
    enable = true;
    enableZshIntegration = true;
    settings = ./starship.toml |> builtins.readFile |> fromTOML;
  };
}
