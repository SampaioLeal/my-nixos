{
  pkgs,
  config,
  inputs,
  ...
}:
{
  programs.claude-code = {
    enable = true;
    # Versão mais nova que a do nixpkgs; ver home/programs/claude-code-latest/package.nix
    package = pkgs.callPackage ./claude-code-latest/package.nix { };
  };
}
