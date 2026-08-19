return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      local treesitter = require("nvim-treesitter")

      treesitter.install({
        "c",
        "cpp",
        "java",
        "go",
        "rust",
        "typescript",
        "tsx",
        "javascript",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "markdown",
        "markdown_inline",
      })

      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "c",
          "cpp",
          "java",
          "go",
          "rust",
          "typescript",
          "typescriptreact",
          "javascript",
          "javascriptreact",
          "lua",
          "vim",
          "markdown",
        },
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
