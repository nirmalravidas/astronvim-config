return {
  {
    "3rd/image.nvim",
    build = false, -- Skips rock build since lua51-magick is installed via pacman
    opts = {
      backend = "kitty",
      processor = "magick_cli", -- Uses the system imagemagick CLI cleanly
      integrations = {
        markdown = {
          enabled = true,
          clear_in_insert_mode = false,
          only_render_image_at_cursor = false,
        },
      },
      max_width_window_percentage = nil,
      max_height_window_percentage = 50,
      window_overlap_clear_enabled = true,
    },
  },
  {
    "kawre/leetcode.nvim",
    build = ":TSUpdate html",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "3rd/image.nvim",
    },
    opts = {
      lang = "cpp", -- Change to your preferred default language
      image_support = true, -- Enables diagram rendering
      plugins = {
        non_standalone = true, -- Allows opening :Leet even when other buffers are active
      },
    },
  },
}
