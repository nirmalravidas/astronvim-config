return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "rcarriga/nvim-dap-ui",
    },
    config = function()
      local dap = require "dap"
      local dapui = require "dapui"

      dapui.setup()
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
    end,
    keys = {
      {
        "<F5>",
        function() require("dap").continue() end,
        desc = "Debug: Start / Continue",
      },
      {
        "<F10>",
        function() require("dap").step_over() end,
        desc = "Debug: Step Over",
      },
      {
        "<F11>",
        function() require("dap").step_into() end,
        desc = "Debug: Step Into",
      },
      {
        "<F12>",
        function() require("dap").step_out() end,
        desc = "Debug: Step Out",
      },
      {
        "<leader>db",
        function() require("dap").toggle_breakpoint() end,
        desc = "Debug: Toggle Breakpoint",
      },
      {
        "<leader>dB",
        function() require("dap").set_breakpoint(vim.fn.input "Condition: ") end,
        desc = "Debug: Conditional Breakpoint",
      },
      {
        "<leader>du",
        function() require("dap").repl.toggle() end,
        desc = "Debug: Toggle REPL",
      },
      {
        "<leader>dr",
        function() require("dap").repl.open() end,
        desc = "Debug: Open REPL",
      },
      {
        "<leader>dt",
        function() require("dap").terminate() end,
        desc = "Debug: Terminate",
      },
      {
        "<leader>dv",
        function() require("dapui").toggle() end,
        desc = "Debug: Toggle UI",
      },
    },
  },
  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = { "mason-org/mason.nvim", "mfussenegger/nvim-dap" },
    event = "VeryLazy",
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, {
        "python",
        "codelldb",
        "delve",
        "js",
        "php",
        "coreclr",
        "bash",
        "javadbg",
        "kotlin",
        "dart",
        "haskell",
        "elixir",
        "erlang",
      })
      opts.handlers = opts.handlers or {}
    end,
  },
  {
    "jbyuki/one-small-step-for-vimkind",
    dependencies = { "mfussenegger/nvim-dap" },
    keys = {
      {
        "<leader>dl",
        function() require("osv").launch { port = 8086 } end,
        desc = "Debug: Start Neovim Lua server",
      },
      {
        "<leader>dL",
        function() require("dap").continue() end,
        desc = "Debug: Attach to Neovim Lua",
      },
    },
    config = function()
      local dap = require "dap"

      dap.adapters.nlua = function(callback, config)
        callback {
          type = "server",
          host = config.host or "127.0.0.1",
          port = config.port or 8086,
        }
      end
      dap.configurations.lua = {
        {
          type = "nlua",
          request = "attach",
          name = "Attach to Neovim Lua",
          host = "127.0.0.1",
          port = 8086,
        },
      }
    end,
  },
}
