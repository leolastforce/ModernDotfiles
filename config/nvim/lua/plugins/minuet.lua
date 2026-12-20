---@type LazySpec

-- Stable session id for OpenCode Go request routing / prompt caching (one per Neovim process).
local opencode_session = "ses_minuet_"
  .. vim.fn.sha256(table.concat({ vim.uv.os_getpid(), vim.uv.hrtime(), tostring(math.random(1, 1e9)) }, ":")):sub(1, 32)
return {
  {
    "milanglacier/minuet-ai.nvim",
    lazy = false,
    opts = {
      provider = "openai_compatible",
      request_timeout = 2.5,
      throttle = 1500,
      debounce = 600,
      provider_options = {
        openai_compatible = {
          name = "OpenCode Go",
          end_point = "https://opencode.ai/inference/go/openai/v1/chat/completions",
          model = "deepseek-v4.1-flash-fast",
          -- The api key is read from my Pi config which is obviously censored
          -- If you are cloning my setup, there is a very likely chance you may want to change this lol 
          api_key = function()
            local ok, lines = pcall(vim.fn.readfile, vim.fn.expand "~/.pi/agent/auth.json")
            if not ok then return nil end
            local decoded, data = pcall(vim.json.decode, table.concat(lines, "\n"))
            if not decoded or type(data) ~= "table" then return nil end
            return vim.tbl_get(data, "opencode-go", "key")
          end,
          optional = {
            max_tokens = 56,
            top_p = 0.9,
            -- disable thinking to avoid first token latency
            thinking = { type = "disabled" },
          },
          -- OpenCode Go asks clients to identify themselves with a stable
          -- session id so routing / prompt caching works.
          transform = {
            function(data)
              data.headers["User-Agent"] = "minuet-ai.nvim/1.0"
              data.headers["x-opencode-session"] = opencode_session
              return data
            end,
          },
        },
      },
      virtualtext = {
        -- Only auto-suggest in C# for now; manual invocation still works anywhere.
        auto_trigger_ft = { "cs" },
        keymap = {
          -- `<Tab>` is handled below through blink's keymap chain.
          accept = nil,
          accept_line = "<A-a>",
          accept_word = "<A-w>",
          dismiss = "<A-e>",
          prev = "<A-[>",
          next = "<A-]>",
        },
      },
    },
  },
  {
    "saghen/blink.cmp",
    optional = true,
    opts = function(_, opts)
      local function minuet_accept()
        local ok, mv = pcall(require, "minuet.virtualtext")
        if ok and mv.action.is_visible() then
          mv.action.accept()
          return true
        end
        return false
      end
      if opts.keymap and type(opts.keymap["<Tab>"]) == "table" then
        table.insert(opts.keymap["<Tab>"], 1, minuet_accept)
      end
    end,
  },
}
