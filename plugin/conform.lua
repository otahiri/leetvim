vim.pack.add({
	{src = "https://github.com/stevearc/conform.nvim"},
})
require("conform").setup({
    formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        lua = { "stylua" },
        python = { "uv", "run", "black", "isort" },
        rust = { "rustfmt", lsp_format = "fallback" },
	htmldjango = {"djlint"},
	html = {"prettier"},
	bash = {"shfmt"},
    },
    formatters = {
	    black = {
	    prepend_args = { "--line-length", "79", "--target-version", "py310" },
	},
    }
})

vim.keymap.set({ "n", "x" }, "<leader>cf", function() require("conform").format({ async = true, timeout_ms = 3000 }) end, {desc =  "Format Injected Langs"})
