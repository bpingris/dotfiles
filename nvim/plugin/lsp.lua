vim.lsp.enable({
	"astro",
	"biome",
	"blood",
	"clangd",
	"gopls",
	"gsx",
	"jsonls",
	"lua_ls",
	"marksman",
	"ols",
	"oxfmt",
	"oxlint",
	"postgres-lsp",
	"ruff",
	"stylua",
	-- "tailwindcss",
	"templ",
	"terraformls",
	"tsc",
	"ty",
	"zls",
})

vim.diagnostic.config({ virtual_text = true })

vim.filetype.add({
	extension = {
		gsx = "gsx",
	},
})
