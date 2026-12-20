{ pkgs, ... }:

{
  packages = with pkgs; [
    nodejs_22
    yarn
  ];

  languages.javascript = {
    enable = true;
    npm.install.enable = true;
    # corepack.enable = true; # if you prefer pnpm/yarn via corepack
  };

  enterShell = ''
    echo "Welcome to your Astro blog devenv"
    node --version
    npm --version
  '';

  scripts.dev.exec = "npm run dev";
  scripts.build.exec = "npm run build";
  scripts.preview.exec = "npm run preview";

  processes.dev.exec = "npm run dev";
}
