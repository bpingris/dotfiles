-- Rex hands ctrl-h / ctrl-j / ctrl-k / ctrl-l to Neovim while it has focus, so
-- these mappings move between splits first. When there is no split that way,
-- they ask Rex to focus the pane next to this one instead.

local rex = vim.fn.exepath("rex")
local block = vim.env.REX_BLOCK or ""
if rex == "" or block == "" then
	return
end

local function focus_pane(direction)
	local listing = vim.fn.system({ rex, "client", "ls", "-s", block, "--json" })
	if vim.v.shell_error ~= 0 then
		return
	end

	local ok, decoded = pcall(vim.json.decode, listing)
	if not ok or type(decoded) ~= "table" then
		return
	end

	for _, candidate in ipairs(decoded.clients or {}) do
		if candidate.info and candidate.info.kind == "app" then
			vim.fn.system({ rex, "-C", candidate.client_id, "do", "pane.focus." .. direction })
			return
		end
	end
end

local splits = { h = "left", j = "down", k = "up", l = "right" }

for key, direction in pairs(splits) do
	vim.keymap.set({ "n", "v" }, "<C-" .. key .. ">", function()
		-- A picker or another floating window owns the key while it is open.
		if vim.api.nvim_win_get_config(0).relative ~= "" then
			return
		end

		local window = vim.api.nvim_get_current_win()
		vim.cmd("wincmd " .. key)
		if vim.api.nvim_get_current_win() == window then
			focus_pane(direction)
		end
	end, { silent = true, desc = "Go to the " .. direction .. " split or pane" })
end
