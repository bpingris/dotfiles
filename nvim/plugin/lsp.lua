vim.lsp.enable({
	"astro",
	"biome",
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
	"ts_go_ls",
	"ty",
	"zls",
	-- "ts_ls",
	-- "vtsls",
})

vim.diagnostic.config({ virtual_text = true })

vim.filetype.add({
	extension = {
		gsx = "gsx",
	},
})
