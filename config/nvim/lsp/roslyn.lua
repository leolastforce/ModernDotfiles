---@type vim.lsp.Config
return {
  settings = {
    ["csharp|code_lens"] = {
      dotnet_enable_references_code_lens = false,
      dotnet_enable_tests_code_lens = false,
    },
  },
}
