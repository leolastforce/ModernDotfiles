---@type LazySpec
return {
  {
    -- Roslyn language server client. Finds the `roslyn-language-server`
    -- dotnet global tool on PATH (~/.dotnet/tools -> ~/.local/bin symlink)
    -- and autodetects the .sln / .csproj for the opened C# buffer.
    "seblyng/roslyn.nvim",
    ft = "cs",
  },
  {
    -- Hide Roslyn's "N references"/"N tests" CodeLens lines.
    -- AstroLSP renders CodeLens as virtual text above methods.
    "AstroNvim/astrolsp",
    optional = true,
    opts = {
      features = { codelens = false },
    },
  },
}
