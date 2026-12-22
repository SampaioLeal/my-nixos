{ ... }:
{
  programs.mise = {
    enable = true;
    enableNushellIntegration = true;
    enableZshIntegration = true;
    globalConfig = {
      tools = {
        node = {
          version = "lts";
        };
        npm = "12";
        pnpm = "12";
        yarn = "4";
        deno = "2";
      };

      settings = {
        os = "linux";
        arch = "x86_64";
        all_compile = false;
        idiomatic_version_file_enable_tools = [
          "node"
          "deno"
        ];
      };

      # env = {
      #   NODE_ENV = "development";
      # };
    };
  };
}
