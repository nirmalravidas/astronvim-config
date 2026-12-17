return {
  "mfussenegger/nvim-jdtls",

  opts = function(_, opts)
    local markers = {
      "pom.xml",
      "build.gradle",
      "build.gradle.kts",
      "settings.gradle",
      "settings.gradle.kts",
      "mvnw",
      "gradlew",
      ".git",
    }

    -- Detect the current Java file's project root
    local file = vim.api.nvim_buf_get_name(0)
    local root_dir = vim.fs.root(file, markers)

    -- Standalone Java file fallback
    if not root_dir then root_dir = vim.fn.fnamemodify(file, ":p:h") end

    -- Independent workspace for each project/directory
    local workspace_dir = vim.fn.stdpath "data" .. "/site/java/workspaces/" .. vim.fn.sha256(root_dir)

    vim.fn.mkdir(workspace_dir, "p")

    opts.root_dir = root_dir
    opts.workspace_dir = workspace_dir

    -- Update JDTLS workspace argument
    for i, arg in ipairs(opts.cmd or {}) do
      if arg == "-data" then
        opts.cmd[i + 1] = workspace_dir
        break
      end
    end
  end,
}
