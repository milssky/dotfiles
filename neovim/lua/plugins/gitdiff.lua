return {
  'sindrets/diffview.nvim',
  dependencies = 'nvim-lua/plenary.nvim',
  keys = {
    { '<leader>Dv', '<cmd>DiffviewOpen<CR>', desc = 'Open Diffview' },
    { '<leader>Dc', '<cmd>DiffviewClose<CR>', desc = 'Close Diffview' },
    { '<leader>Dh', '<cmd>DiffviewFileHistory<CR>', desc = 'File History' },
  },
  opts = {
    enhanced_diff_hl = true,
    watch_index = true,
    view = {
      default = {
        layout = 'diff2_horizontal',
      },
      merge_tool = {
        layout = 'diff3_mixed',
        disable_diagnostics = true,
        winbar_info = true,
      },
    },
  },
}
