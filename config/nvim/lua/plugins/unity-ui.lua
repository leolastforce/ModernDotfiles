---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    optional = true,
    init = function()
      -- Unity UI Toolkit filetypes
      vim.filetype.add {
        extension = {
          uss = "uss",
          -- UXML is XML for LSP / treesitter / syntax purposes
          uxml = "xml",
        },
      }

      -- USS is CSS-like: reuse the CSS treesitter parser for highlighting
      vim.treesitter.language.register("css", "uss")

      local unity_code_native = vim.fn.expand "~/.local/share/unity-code-native/unity_code_native"
      vim.lsp.config("unity_uss", {
        name = "unity_uss",
        -- The server also runs a UDP monitor that keeps it alive after LSP stdin closes;
        -- let Nvim force-stop it shortly after asking it to shut down.
        exit_timeout = 1000,
        filetypes = { "uss" },
        root_dir = function(bufnr, on_dir)
          local root = vim.fs.root(bufnr, function(name, _) return name == "ProjectSettings" end)
          if root then on_dir(root) end
        end,
        cmd = function(dispatchers, config)
          return vim.lsp.rpc.start({ unity_code_native, config.root_dir }, dispatchers)
        end,
      })
      vim.lsp.config("lemminx", {
        on_init = function(client)
          local root = client.config.root_dir or client.root_dir
          if not root then return end
          local schema = vim.fs.joinpath(root, "UIElementsSchema", "UnityEngine.UIElements.xsd")
          if vim.fn.filereadable(schema) ~= 1 then return end
          client.settings = vim.tbl_deep_extend("force", client.settings or {}, {
            xml = {
              validation = { enabled = false },
              fileAssociations = {
                { pattern = "**/*.uxml", systemId = vim.uri_from_fname(schema) },
              },
            },
          })
          client:notify("workspace/didChangeConfiguration", { settings = client.settings })
        end,
      })
    end,
    opts = {
      servers = { "unity_uss", "lemminx" },
    },
  },
}
