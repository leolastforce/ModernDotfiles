---@type LazySpec
return {
  {
    "okuuva/auto-save.nvim",
    version = "^1.0.0",
    lazy = false,
    opts = {
      enabled = true,
      debounce_delay = 1000,
      trigger_events = {
        immediate_save = { "BufLeave", "FocusLost", "QuitPre", "VimSuspend" },
        -- Don't save mid-insert on every idle pause: avoids LSP format-on-save
        -- fighting the cursor and avoids extra writes while Unity is unfocused.
        defer_save = { "InsertLeave" },
        cancel_deferred_save = { "InsertEnter" },
      },
      condition = function(buf)
        local bo = vim.bo[buf]
        if bo.buftype ~= "" or not bo.modifiable then return false end
        if vim.api.nvim_buf_get_name(buf) == "" then return false end
        local excluded_filetypes = {
          -- usually read-only or UI-only; also useful if nvim is used for commit messages
          "gitcommit",
          "help",
          "lazy",
          "neo-tree",
          "prompt",
          "TelescopePrompt",
          "toggleterm",
        }
        return not vim.tbl_contains(excluded_filetypes, bo.filetype)
      end,
    },
  },
}
