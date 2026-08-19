return {
    {
        "neovim/nvim-lspconfig",

        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",

            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",

            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",

            "j-hui/fidget.nvim",
        },

        config = function()
            ----------------------------------------------------------------------
            -- Completion capabilities
            ----------------------------------------------------------------------

            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Give all language servers nvim-cmp completion capabilities.
            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            ----------------------------------------------------------------------
            -- Lua LSP configuration
            ----------------------------------------------------------------------

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = {
                            version = "LuaJIT",
                        },

                        diagnostics = {
                            globals = {
                                "vim",
                            },
                        },

                        workspace = {
                            library = vim.api.nvim_get_runtime_file("", true),
                            checkThirdParty = false,
                        },
                    },
                },
            })

            ----------------------------------------------------------------------
            -- Mason
            ----------------------------------------------------------------------

            require("mason").setup()

            require("mason-lspconfig").setup({
                ensure_installed = {
                    -- C / C++
                    "clangd",

                    -- Java
                    "jdtls",

                    -- Lua
                    "lua_ls",

                    -- Rust
                    "rust_analyzer",

                    -- Go
                    "gopls",

                    -- JavaScript / TypeScript
                    "vtsls",

                    -- Web
                    "tailwindcss",
                },

                automatic_enable = true,
            })

            ----------------------------------------------------------------------
            -- LSP progress
            ----------------------------------------------------------------------

            require("fidget").setup({})

            ----------------------------------------------------------------------
            -- Completion
            ----------------------------------------------------------------------

            local cmp = require("cmp")
            local luasnip = require("luasnip")

            local cmp_select = {
                behavior = cmp.SelectBehavior.Select,
            }

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },

                mapping = cmp.mapping.preset.insert({
                    ["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
                    ["<C-n>"] = cmp.mapping.select_next_item(cmp_select),

                    ["<C-y>"] = cmp.mapping.confirm({
                        select = true,
                    }),

                    ["<C-Space>"] = cmp.mapping.complete(),
                }),

                sources = cmp.config.sources({
                    {
                        name = "nvim_lsp",
                    },
                    {
                        name = "luasnip",
                    },
                    {
                        name = "path",
                    },
                }, {
                    {
                        name = "buffer",
                    },
                }),
            })

            ----------------------------------------------------------------------
            -- Diagnostics
            ----------------------------------------------------------------------

            vim.diagnostic.config({
                float = {
                    focusable = false,
                    style = "minimal",
                    border = "rounded",
                    source = "always",
                    header = "",
                    prefix = "",
                },
            })
        end,
    },
}
