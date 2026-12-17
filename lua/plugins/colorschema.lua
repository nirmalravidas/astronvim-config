-- Theme selection
local theme = "github_dark_dimmed"

-- Available themes:
-- "catppuccin"
-- "nordic"
-- "sonokai"
-- "kanagawa"
-- "nightfox"
-- "github_dark"
-- "github_dark_dimmed"
-- "github_dark_default"
-- "github_dark_high_contrast"
-- "github_light"
-- "github_light_default"
-- "islands-dark"

return {
  -- Catppuccin
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
    },
  },

  -- Nordic
  {
    "AlexvZyl/nordic.nvim",
    name = "nordic",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = {
        bg = false,
        float = false,
      },
    },
  },

  -- Sonokai
  {
    "sainnhe/sonokai",
    name = "sonokai",
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.sonokai_style = "atlantis"
      vim.g.sonokai_transparent_background = 0
    end,
  },

  -- Kanagawa
  {
    "rebelot/kanagawa.nvim",
    name = "kanagawa",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
      theme = "wave",
    },
  },

  -- Nightfox
  {
    "EdenEast/nightfox.nvim",
    name = "nightfox",
    lazy = false,
    priority = 1000,
    opts = {
      options = {
        transparent = false,
      },
    },
  },

  -- GitHub Theme
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    opts = {
      options = {
        transparent = false,
        sidebars = {
          enable = true,
          list = {},
        },
        floats = false,
      },
    },
  },

  -- Islands Dark
  {
    "vcraescu/islands-dark.nvim",
    name = "islands-dark",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = false,
      terminal_colors = true,
      styles = {
        comments = { italic = true },
        keywords = { bold = false },
        functions = { italic = false },
        variables = { italic = false },
      },
    },
    config = function(_, opts) require("islands-dark").setup(opts) end,
  },

  -- AstroNvim Theme
  {
    "AstroNvim/astrotheme",
    optional = true,
  },

  -- Centralized Theme & Transparency Controller
  {
    "AstroNvim/astroui",
    opts = {
      colorscheme = theme,
    },
    init = function()
      -- Default transparency state
      vim.g.transparent_enabled = true

      -- Highlight groups controlled by transparency
      local transparent_groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "FloatTitle",
        "FloatFooter",
        "SignColumn",
        "EndOfBuffer",
        "LineNr",
        "FoldColumn",
        "MsgArea",
        "WinSeparator",
        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeEndOfBuffer",
        "TelescopeNormal",
        "TelescopeBorder",
        "TelescopePromptNormal",
        "TelescopeResultsNormal",
        "TelescopePreviewNormal",
      }

      local function apply_transparency()
        if not vim.g.transparent_enabled then return end

        for _, group in ipairs(transparent_groups) do
          vim.api.nvim_set_hl(0, group, {
            bg = "NONE",
          })
        end
      end

      -- Apply transparency whenever colorscheme changes
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = apply_transparency,
      })

      -- Transparency toggle command
      vim.api.nvim_create_user_command("TransparencyToggle", function()
        vim.g.transparent_enabled = not vim.g.transparent_enabled

        -- Reload current theme to restore original highlights
        local current_theme = vim.g.colors_name

        if current_theme then vim.cmd.colorscheme(current_theme) end

        apply_transparency()

        vim.notify(
          "Transparency " .. (vim.g.transparent_enabled and "Enabled" or "Disabled"),
          vim.log.levels.INFO,
          { title = "Theme Settings" }
        )
      end, {
        desc = "Toggle theme transparency",
      })
    end,
  },
}
