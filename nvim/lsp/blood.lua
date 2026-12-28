---@brief
---
--- https://github.com/anomalyco/blood
---
--- Blood's language server, `blood lsp` over stdio. Read-only today:
--- diagnostics, hover, go-to-definition, document and workspace symbols,
--- folding ranges. No completion, formatting, rename, or references yet.
---
--- Requires `blood` on PATH. workspace.blood is checked before package.blood
--- so workspace members attach at the workspace root.

---@type vim.lsp.Config
return {
	cmd = { "blood", "lsp" },
	filetypes = { "blood" },
	root_dir = function(bufnr, on_dir)
		local name = vim.api.nvim_buf_get_name(bufnr)
		local root = vim.fs.root(name, "workspace.blood")
			or vim.fs.root(name, "package.blood")
			or vim.fs.root(name, ".git")
		if root then
			on_dir(root)
		end
	end,
}
