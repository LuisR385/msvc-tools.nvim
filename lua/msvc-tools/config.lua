local M = {}

local defaults = {
	configuration = "Debug",
	platform = "x64",
}

M.option = vim.deepcopy(defaults)

function M.setup(opts)
	M.option = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

return M
