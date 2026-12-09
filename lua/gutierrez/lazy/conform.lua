return {
    "stevearc/conform.nvim",
    opts = {},
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                c = { "clang-format" },
                python = { "pycln", "isort", "black" },
                cpp = { "clang-format" },
                lua = { "stylua" },
                go = { "gofmt" },
                javascript = { "prettier" },
                typescript = { "prettier" },
                typescriptreact = { "prettier" },
                rust = { "rustfmt" },
                elixir = { "mix" },
            },
            formatters = {
                ["clang-format"] = { prepend_args = { "-style=file", "-fallback-style=LLVM" } },
                ["stylua"] = { prepend_args = { "--indent-type", "Spaces" } },
                ["gofmt"] = { prepend_args = { "-s" } },
            },
        })

        vim.keymap.set("n", "<leader>c", function()
            require("conform").format({
                bufnr = 0,
                timeout_ms = 5000,
                lsp_format = "fallback",
            })
        end)
    end,
}
