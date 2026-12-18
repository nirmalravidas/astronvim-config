# AstroNvim Template

**NOTE:** This is for AstroNvim v7+

A template for getting started with [AstroNvim](https://github.com/AstroNvim/AstroNvim)

## 🛠️ Installation

#### Make a backup of your current nvim and shared folder

```shell
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

#### Create a new user repository from this template

Press the "Use this template" button above to create a new repository to store your user configuration.

You can also just clone this repository directly if you do not want to track your user configuration in GitHub.

#### Clone the repository

```shell
git clone https://github.com/nirmalravidas/astronvim-config ~/.config/nvim
```

#### Start Neovim

```shell
nvim
```

## Debugging

Run `:JdtlsInstall` before opening a Java file to install the pinned JDTLS 1.43.0
release. Mason installs DAP adapters for Java, Python, C/C++/Rust,
JavaScript/TypeScript, Go, PHP, C#, Bash, Kotlin, Dart, Haskell, Elixir, and
Erlang; Neovim Lua can be debugged by starting the target instance with
`<leader>dl` and attaching from another Neovim with `<leader>dL`. No single
debugger supports literally every language, and each requires its adapter and,
where applicable, compiler/runtime.

Use `<F5>` to start or continue debugging, `<leader>db` to toggle a breakpoint,
and `<leader>dv` to toggle the DAP UI.

To change the JDTLS version later, edit `version` and `archive_url` near the top
of `lua/plugins/java.lua`. Set the version and URL to the same release, using
the archive filename and build timestamp listed on the
[official Eclipse JDTLS releases page](https://download.eclipse.org/jdtls/milestones/).
Then run `:JdtlsInstall` and restart the Java LSP.
