---@type LazySpec
return {
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require "dap"

      ---Read the Unity debugger IP/port from the Editor log.
      ---@return string? ip
      ---@return string? port
      ---Find Editor.log: Unity 6 writes it to <project>/Logs/Editor.log. Older versions use ~/.config/unity3d/Editor.log.
      ---@return string?
      local function find_editor_log()
        local starts = { vim.fn.getcwd() }
        local bufname = vim.api.nvim_buf_get_name(0)
        if bufname ~= "" then starts[#starts + 1] = vim.fs.dirname(bufname) end
        for _, start in ipairs(starts) do
          local dir = start
          while dir and dir ~= "" do
            local candidate = dir .. "/Logs/Editor.log"
            if vim.fn.filereadable(candidate) == 1 then return candidate end
            local parent = vim.fs.dirname(dir)
            if parent == dir then break end
            dir = parent
          end
        end
        local legacy = vim.fn.expand "~/.config/unity3d/Editor.log"
        if vim.fn.filereadable(legacy) == 1 then return legacy end
        return nil
      end

      ---Read the Unity debugger IP/port from the Editor log.
      ---@return string? ip
      ---@return string? port
      local function unity_debugger_address()
        local log_path = find_editor_log()
        if not log_path then return nil, nil end
        for line in io.lines(log_path) do
          local ip, port = line:match "^Using monoOptions.*address=(%d+%.%d+%.%d+%.%d+):(%d+)"
          if ip and port then return ip, port end
        end
        return nil, nil
      end

      -- unity-dap: built from walcht/unity-dap against net10.0
      dap.adapters.unity = function(cb, config)
        local adapter = {
          type = "executable",
          command = vim.fn.expand "~/.local/share/unity-dap/unity-debug-adapter",
          args = { "--log-level=warn" },
        }
        if config.address and config.port then
          cb(adapter)
          return
        end
        local ip, port = unity_debugger_address()
        local default = (ip and port) and (ip .. ":" .. port) or "127.0.0.1:"
        vim.ui.input({ prompt = "Unity debugger IP:PORT: ", default = default }, function(input)
          if not input or input == "" then input = default end
          local a, p = input:match "^(.-):(%d+)$"
          if not (a and p) then
            vim.notify("unity-dap: invalid IP:PORT", vim.log.levels.ERROR)
            return
          end
          config.address, config.port = a, tonumber(p)
          cb(adapter)
        end)
      end

      dap.configurations.cs = dap.configurations.cs or {}
      local function has_config(name)
        for _, c in ipairs(dap.configurations.cs) do
          if c.name == name then return true end
        end
        return false
      end

      if not has_config "Attach to Unity Editor (auto)" then
        table.insert(dap.configurations.cs, {
          name = "Attach to Unity Editor (auto)",
          type = "unity",
          request = "attach",
          address = function() return (unity_debugger_address()) end,
          port = function()
            local _, port = unity_debugger_address()
            return port and tonumber(port) or nil
          end,
        })
      end

      if not has_config "Attach to Unity Editor/Player (manual IP:PORT)" then
        table.insert(dap.configurations.cs, {
          name = "Attach to Unity Editor/Player (manual IP:PORT)",
          type = "unity",
          request = "attach",
        })
      end
    end,
  },
}
