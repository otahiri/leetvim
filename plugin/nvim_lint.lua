vim.pack.add({
	{src = "https://github.com/mfussenegger/nvim-lint"},
})

local status, lint = pcall(require, "lint")
if not status then
  return
end

lint.linters.clangtidy.args = {
	"--quiet",
	"--checks=bugprone-*,clang-analyzer-*,performance-*,readability-*,-readability-magic-numbers",
	"-clang-analyzer-security.insecureAPI.DeprecatedOrUnsafeBufferHandling",
}


require("lint").linters_by_ft = {
	python = {"flake8", "mypy"},
	c = { "clangtidy",},
	cpp = { "clangtidy",},
}


vim.api.nvim_create_autocmd({"BufWritePost", "BufReadPost", "InsertLeave"},
{
	callback = function ()
		require("lint").try_lint()
	end
})

vim.lsp.config.rust_analyzer = {
    cmd = { "rust-analyzer" },
    filetypes = { "rust" },
    root_markers = { "Cargo.toml", "rust-project.json" },
    settings = {
        ["rust-analyzer"] = {
            	checkOnSave = true,
		check = {
                	command = "check",
            	},
        },
    },
}

vim.lsp.enable("rust_analyzer")
