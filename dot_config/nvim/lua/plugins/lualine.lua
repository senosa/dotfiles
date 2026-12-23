return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    table.insert(opts.sections.lualine_c, 5, {
      function()
        return "削除済み"
      end,
      cond = function ()
        if vim.uv.fs_stat(vim.api.nvim_buf_get_name(0)) then
          vim.b.file_seen = true
          return false
        end
        return vim.b.file_seen == true
      end,
      color = function ()
        return { fg = Snacks.util.color("DiagnosticError"), gui = "bold" }
      end,
    })
  end,
}
