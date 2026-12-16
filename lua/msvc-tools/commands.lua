local M = {}

local config = require("msvc-tools.config")

function M.register()
	vim.api.nvim_create_user_command("MSVCInfo", function()
		vim.print(config.option)
	end, {})
end

return M
