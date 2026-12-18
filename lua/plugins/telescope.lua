return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    opts = {
      defaults = {
        layout_strategy = 'horizontal',
        layout_config = {
          prompt_position = 'top',
        },
        sorting_strategy = 'ascending',
      },
    },
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function(_, opts)
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader><leader>", builtin.find_files, { desc = "Telescope find files" })
      vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "Telescope live grep" })
      vim.keymap.set("n", "<leader>sw", function()
        builtin.grep_string({ default_text = vim.fn.expand("<cword>") })
      end, { desc = "Telescope grep word under cursor" })
      vim.keymap.set("n", "<leader>,", builtin.buffers, { desc = "Telescope buffers" })

      require('telescope').setup(opts)
    end,
}
