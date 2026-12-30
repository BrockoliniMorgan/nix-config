{ pkgs }:
{
  bell = "visual";
  viAlias = false;
  vimAlias = false;
  git.enable = true;
  options.autoindent = true;
  globals.mapLeader = " ";
  syntaxHighlighting = true;
  lsp = {
    enable = true;
    formatOnSave = true;
    null-ls.enable = true;
  };
  binds.whichKey.enable = true;
  visuals = {
    highlight-undo.enable = true;
    indent-blankline.enable = true;
  };
  # autocomplete.nvim-cmp.enable = true;
  telescope = {
    enable = true;
    extensions = [
      {
        name = "fzf";
        packages = [ pkgs.vimPlugins.telescope-fzf-native-nvim ];
        setup.fzf.fuzzy = true;
      }
    ];
  };
  options.wrap = false;
  utility.sleuth.enable = true;
  theme = {
    enable = true;
    default = "onedark";
    themes.onedark.enable = true;
  };
  languages = {
    enableFormat = true;
    enableTreesitter = true;
    bash.enable = true;
    go.enable = true;
    markdown.enable = true;
    svelte.enable = true;
    typescript.enable = true;
    html.enable = true;
    tex.enable = true;
    rust = {
      enable = true;
      format.enable = true;
    };
    python = {
      enable = true;
      lsp.servers = [
        "pyright"
      ];
    };
    clang = {
      enable = true;
      cHeader = true;
    };
    nix = {
      enable = true;
      format.type = [ "nixfmt" ];
      lsp.servers = [ "nixd" ];
    };
  };
  keymaps = [
    {
      key = "<leader>at";
      mode = "n";
      action = ''
        function()
          require("cmp").setup.buffer { enabled = false }
        end
      '';
      lua = true;
    }
  ];
}
