return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = {
        enabled = true,
        exclude = { "go" }, -- Disables inlay hints only for Go files
      },
      servers = {
        gopls = {
          settings = {
            gopls = {
              -- Searches deep into all loaded dependencies and stdlib packages
              symbolScope = "all",
              -- Tells gopls to adjust your workspace to the outermost go.mod root
              expandWorkspaceToModule = true,
              -- Prevents indexing heavy directories you don't need
              directoryFilters = { "-**/node_modules", "-**/.git", "-**/pkg/mod" },
              -- silence the "at least one file in a package should have a package comment [default]"
              analyses = { ST1000 = false },
            },
          },
        },
      },
    },
  },
}
