{
  flake.modules.homeManager.nixvim = { pkgs, ... }: {
    programs.nixvim = {
      plugins = {
        treesitter.enable = true;
        web-devicons.enable = true;
        render-markdown.enable = true;
      };

      extraPackages = with pkgs; [
        imagemagick # non-PNG images
        mermaid-cli # optional: Mermaid diagrams
      ];

      keymaps = [
        {
          mode = "n";
          key = "<leader>mr";
          action = "<cmd>RenderMarkdown toggle<CR>";
          options.desc = "Toggle markdown rendering";
        }
      ];
    };
  };
}
