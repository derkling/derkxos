{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # 1. Essential Plugins
    plugins = with pkgs.vimPlugins; [
      nvim-lspconfig       # Language Server Protocol support
      nvim-treesitter.withAllGrammars # Better syntax highlighting
      telescope-nvim       # The best fuzzy finder
      catppuccin-nvim      # A popular, clean theme
      lualine-nvim         # Fancy status line
      nvim-cmp             # Autocompletion engine
      cmp-nvim-lsp         # LSP source for nvim-cmp
      luasnip              # Snippet engine
    ];

    # 2. Configuration (Lua)
    extraLuaConfig = ''
      -- Set the colorscheme
      vim.cmd.colorscheme "catppuccin"

      -- Quality of life settings
      vim.opt.number = true         -- Show line numbers
      vim.opt.relativenumber = true -- Relative line numbers
      vim.opt.shiftwidth = 2        -- Tab width
      vim.opt.expandtab = true      -- Use spaces instead of tabs

      -- Simple keybind for Telescope
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files, {})

      -- Setup Lualine
      require('lualine').setup()
    '';

    # 3. Add system dependencies (LSPs, formatters, etc.)
    extraPackages = with pkgs; [
      lua-language-server
      nil # Nix language server
      ripgrep # Required for Telescope
    ];
  };
}
