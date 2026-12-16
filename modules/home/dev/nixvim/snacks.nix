{
  flake.modules.homeManager.nixvim = {
    programs.nixvim = {
      plugins.snacks = {
        enable = true;
        settings = {
          bigfile.enabled = true;
          quickfile.enabled = true;
          image.enabled = true;
          indent.enabled = true;
          input.enabled = true;
        };
      };
    };
  };
}
