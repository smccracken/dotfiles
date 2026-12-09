return {
  "nvim-neo-tree/neo-tree.nvim",
  enabled = true, -- flip this and nvim-tree.lua's `enabled` to switch explorers
  branch = "v3.x",
  lazy = false, -- neo-tree lazy-loads itself
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    window = { width = 35 },
    filesystem = {
      filtered_items = {
        hide_dotfiles = false, -- nvim-tree shows dotfiles by default
        hide_gitignored = false, -- matches git.ignore = false
        hide_by_name = { ".DS_Store" },
      },
    },
    event_handlers = {
      {
        event = "neo_tree_buffer_enter",
        handler = function()
          vim.opt_local.relativenumber = true
        end,
      },
    },
  },
  keys = {
    { "<leader>ee", "<cmd>Neotree toggle<CR>", desc = "Toggle file explorer" },
    { "<leader>ef", "<cmd>Neotree toggle reveal<CR>", desc = "Toggle file explorer on current file" },
    { "<leader>eo", "<cmd>Neotree focus<CR>", desc = "Focus file explorer" },
  },
}
