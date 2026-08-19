return {
    {
        "stevearc/conform.nvim",

        opts = {
            ----------------------------------------------------------------------
            -- Formatters
            ----------------------------------------------------------------------

            formatters_by_ft = {
                -- C / C++
                c = {
                    "clang_format",
                },

                cpp = {
                    "clang_format",
                },

                -- Java
                java = {
                    "google_java_format",
                },

                -- Lua
                lua = {
                    "stylua",
                },

                -- Go
                go = {
                    "gofmt",
                },

                -- Rust
                rust = {
                    "rustfmt",
                },

                -- JavaScript / TypeScript
                javascript = {
                    "prettier",
                },

                javascriptreact = {
                    "prettier",
                },

                typescript = {
                    "prettier",
                },

                typescriptreact = {
                    "prettier",
                },

                -- Web
                html = {
                    "prettier",
                },

                css = {
                    "prettier",
                },

                scss = {
                    "prettier",
                },

                -- Data/config files
                json = {
                    "prettier",
                },

                jsonc = {
                    "prettier",
                },

                yaml = {
                    "prettier",
                },

                -- Documentation
                markdown = {
                    "prettier",
                },
            },

            ----------------------------------------------------------------------
            -- Format automatically when saving
            ----------------------------------------------------------------------

            format_on_save = {
                timeout_ms = 3000,
                lsp_format = "fallback",
            },
        },

        ------------------------------------------------------------------------
        -- Manual formatting
        ------------------------------------------------------------------------

        keys = {
            {
                "<leader>f",

                function()
                    require("conform").format({
                        async = true,
                        lsp_format = "fallback",
                    })
                end,

                desc = "Format file",
            },
        },
    },
}
