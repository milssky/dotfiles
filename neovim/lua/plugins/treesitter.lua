return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local treesitter = require('nvim-treesitter')

      treesitter.setup({})
      treesitter.install({ 'python' })

      local highlight_group = vim.api.nvim_create_augroup('TreesitterHighlight', { clear = true })
      vim.api.nvim_create_autocmd('FileType', {
        group = highlight_group,
        callback = function(args)
          local has_parser = pcall(vim.treesitter.start, args.buf)
          if has_parser then
            vim.bo[args.buf].syntax = ''
          end
        end,
      })
    end,
  },
}
