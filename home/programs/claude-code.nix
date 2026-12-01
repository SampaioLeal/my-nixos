{
  pkgs,
  config,
  inputs,
  ...
}:
{
  programs.claude-code = {
    enable = true;
  };
}
