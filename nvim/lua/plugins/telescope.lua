return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },

 keys = {
    {
      "<leader>ff",
      function()
        require("telescope.builtin").find_files()
      end,
      desc = "Find files",
    },
    {
      "<leader>fg",
      function()
        require("telescope.builtin").live_grep()
      end,
      desc = "Live grep",
    }, 
    {
        "<leader>fb",
        function()
            require("telescope.builtin").buffers({
                sort_mru = true,
                ignore_current_buffer = true
            })
        end,
       desc = "Only search for the currently open buffers i.e files" 
    }
  },

  config = function()
    require("telescope").setup({
        defaults = {
            vimgrep_arguments = {
              'rg',
              '--color=never',
              '--no-heading',
              '--with-filename',
              '--line-number',
              '--column',
              '--smart-case'
            }
        }
    })   
  end
}
