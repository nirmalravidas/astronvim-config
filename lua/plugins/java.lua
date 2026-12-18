local version = "1.43.0"
local jdtls_dir = vim.fn.stdpath "data" .. "/jdtls/" .. version
local jdtls_executable = jdtls_dir .. "/bin/jdtls"
local milestones_url = "https://download.eclipse.org/jdtls/milestones/"
local installing = false

local function install_jdtls()
  if vim.fn.executable(jdtls_executable) == 1 then
    vim.notify("JDTLS " .. version .. " is already installed", vim.log.levels.INFO, { title = "JDTLS" })
    return
  end
  if vim.fn.isdirectory(jdtls_dir) == 1 then
    vim.notify("JDTLS install directory exists but is incomplete: " .. jdtls_dir, vim.log.levels.ERROR, {
      title = "JDTLS",
    })
    return
  end
  if installing then return end
  if not version:match "^%d+%.%d+%.%d+$" then
    vim.notify("Invalid JDTLS version: " .. version, vim.log.levels.ERROR, { title = "JDTLS" })
    return
  end

  installing = true
  local install_parent = vim.fn.fnamemodify(jdtls_dir, ":h")
  vim.fn.mkdir(install_parent, "p")
  local install_dir = install_parent .. "/.install-" .. vim.fn.fnamemodify(vim.fn.tempname(), ":t")
  local archive = install_dir .. ".tar.gz"
  vim.fn.mkdir(install_dir, "p")
  vim.notify("Installing JDTLS " .. version .. "...", vim.log.levels.INFO, { title = "JDTLS" })

  local function fail(message)
    installing = false
    vim.schedule(function()
      vim.fn.delete(install_dir, "rf")
      vim.fn.delete(archive)
      vim.notify(message, vim.log.levels.ERROR, { title = "JDTLS" })
    end)
  end

  local function download_archive(archive_url)
    vim.system(
      { "curl", "--fail", "--location", "--output", archive, archive_url },
      { text = true },
      vim.schedule_wrap(function(download)
        if download.code ~= 0 then return fail("JDTLS download failed: " .. (download.stderr or "")) end

        vim.system(
          { "tar", "-xzf", archive, "-C", install_dir },
          { text = true },
          vim.schedule_wrap(function(extract)
            if extract.code ~= 0 or vim.fn.executable(install_dir .. "/bin/jdtls") ~= 1 then
              return fail("JDTLS extraction failed: " .. (extract.stderr or "launcher not found"))
            end

            local renamed = vim.fn.rename(install_dir, jdtls_dir)
            vim.fn.delete(archive)
            installing = false
            if renamed ~= 0 then
              vim.fn.delete(install_dir, "rf")
              vim.notify("Could not install JDTLS into " .. jdtls_dir, vim.log.levels.ERROR, { title = "JDTLS" })
            else
              vim.notify("JDTLS " .. version .. " installed; restart the Java LSP.", vim.log.levels.INFO, {
                title = "JDTLS",
              })
            end
          end)
        )
      end)
    )
  end

  vim.system(
    { "curl", "--fail", "--location", "--silent", "--show-error", milestones_url .. version .. "/" },
    { text = true },
    vim.schedule_wrap(function(listing)
      if listing.code ~= 0 then return fail("Could not find JDTLS " .. version .. ": " .. (listing.stderr or "")) end

      local escaped_version = version:gsub("%.", "%%.")
      local timestamp = listing.stdout:match("jdt%-language%-server%-" .. escaped_version .. "%-(%d+)%.tar%.gz")
      if not timestamp then return fail("No JDTLS archive found for version " .. version) end

      local archive_url = ("%s%s/jdt-language-server-%s-%s.tar.gz"):format(milestones_url, version, version, timestamp)
      download_archive(archive_url)
    end)
  )
end

return {
  "mfussenegger/nvim-jdtls",

  init = function()
    vim.api.nvim_create_user_command("JdtlsInstall", install_jdtls, {
      desc = "Install the pinned JDTLS version",
    })
  end,

  dependencies = {
    "mfussenegger/nvim-dap",
  },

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
    opts.cmd = { jdtls_executable, "-data", workspace_dir }
    local lombok_jar = vim.fn.stdpath "data" .. "/mason/share/jdtls/lombok.jar"
    if vim.fn.filereadable(lombok_jar) == 1 then table.insert(opts.cmd, 2, "--jvm-arg=-javaagent:" .. lombok_jar) end

    -- Java Debug Adapter bundle
    local debug_jars = vim.fn.glob(
      vim.fn.stdpath "data"
        .. "/mason/packages/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar",
      true,
      true
    )

    opts.init_options = opts.init_options or {}
    opts.init_options.bundles = opts.init_options.bundles or {}

    vim.list_extend(opts.init_options.bundles, debug_jars)

    -- Setup debugger after JDTLS attaches
    local previous_on_attach = opts.on_attach

    opts.on_attach = function(client, bufnr)
      if previous_on_attach then previous_on_attach(client, bufnr) end

      local jdtls = require "jdtls"

      jdtls.setup_dap {
        hotcodereplace = "auto",
      }

      jdtls.setup.add_commands()
    end
  end,
}
