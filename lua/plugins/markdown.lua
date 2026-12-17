return {
  {
    "delphinus/md-render.nvim",
    version = "*",

    dependencies = {
      { "nvim-tree/nvim-web-devicons", version = "*" },
      { "delphinus/budoux.lua", version = "*" },
    },

    keys = {
      {
        "<Leader>mp",
        "<Cmd>MdRender split<CR>",
        desc = "Markdown: side-by-side live preview",
        ft = "markdown",
      },
      {
        "<Leader>mt",
        "<Cmd>MdRender toggle<CR>",
        desc = "Markdown: toggle rendered view",
        ft = "markdown",
      },
      {
        "<Leader>mq",
        "<Cmd>MdRender float<CR>",
        desc = "Markdown: floating preview",
        ft = "markdown",
      },
    },
  },
}
