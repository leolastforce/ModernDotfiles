---@type LazySpec
return {
  {
    "AstroNvim/astrocore",
    optional = true,
    opts = function(_, opts)
      opts.diagnostics = vim.tbl_deep_extend("force", opts.diagnostics or {}, {
        -- Blue style tips are HINT (4) / INFO (3); only show WARN+ inline and in signs.
        virtual_text = { severity = { min = vim.diagnostic.severity.WARN } },
        signs = { severity = { min = vim.diagnostic.severity.WARN } },
        underline = { severity = { min = vim.diagnostic.severity.WARN } },
      })
    end,
  },
}
