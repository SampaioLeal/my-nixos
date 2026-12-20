{ lib, pkgs, ... }:
{
  programs.nushell = {
    enable = true;
    loadSessionVariables = true;

    plugins = [ ];

    settings = {};
  };
}
