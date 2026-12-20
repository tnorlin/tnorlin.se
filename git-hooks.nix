git-hooks = {
  enable = true;
  hooks = {
    markdownlint = {
      enable = true;
      files = "\\.(md|mdx)$";
      settings = {
        configuration = {
          MD013 = {
            line_length = 120;
            code_blocks = false;
            tables = false;
            headings = false;
          };
        };
      };
    };
    prettier = {
      enable = true;
      files = "\\.(md|mdx|astro|ts|js|json|yaml)$";
      entry = "npx prettier --write";
    };
  };
};
