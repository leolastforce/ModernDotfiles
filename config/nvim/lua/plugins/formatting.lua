---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    optional = true,
    opts = {
      formatting = {
        format_on_save = { enabled = false },
        -- true disables formatting for every LSP client
        disabled = true,
      },
      on_attach = function(client)
        -- Strip formatting capabilities so nothing (manual :lua vim.lsp.buf.format,
        -- mappings, plugin actions) can format through an LSP client either.
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
        client.server_capabilities.documentOnTypeFormattingProvider = nil
      end,
    },
  },
}
