{ pkgs, ... }:

{
  packages = with pkgs; [
    nodejs_22
    pnpm
    markdownlint-cli2
    pre-commit
  ];

  languages.javascript = {
    enable = true;
    npm = {
      enable = true;
      install.enable = true;
    };
    # If you prefer pnpm as the default installer, use this instead:
    # pnpm = {
    #   enable = true;
    #   install.enable = true;
    # };
  };

  git-hooks.hooks.markdownlint.settings.configuration = {
    # MD013 = { line_length = 120; code_blocks = false; tables = false; headings = false; };
    MD013 = false;
    # other rules here
  };
  enterShell = ''
    echo "Welcome to your Astro blog devenv"
    node --version
    npm --version
    pnpm --version
  '';

  # The `astro` CLI, available anywhere in the devenv shell
  scripts.astro.exec = ''
    if [ -f node_modules/.bin/astro ]; then
      node_modules/.bin/astro "$@"
    else
      npx astro "$@"
    fi
  '';

  # Blog commands
  scripts.dev.exec = "npm run dev";
  scripts.build.exec = "npm run build";
  scripts.preview.exec = "npm run preview";

  # Serve the built/deployed output (dist/) as a final check
  scripts.serve-dist.exec = "npx serve dist";
  processes.preview-dist.exec = "npx serve dist";

  # Live dev server for `devenv up`
  processes.dev.exec = "npm run dev";

  # Markdown linting for your blog posts
  scripts.lint-md.exec = "markdownlint-cli2 'src/content/**/*.mdx' 'src/content/**/*.md' '*.md'";

  # Git pre-commit hooks
  pre-commit = {
    enable = true;
    hooks = {
      markdownlint = {
        enable = true;
        files = "\\.(md|mdx)$";
      };
      prettier = {
        enable = true;
        files = "\\.(md|mdx|astro|ts|js|json|yaml)$";
        entry = "npx prettier --write";
      };
    };
  };
}
