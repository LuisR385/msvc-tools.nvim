local M = {}

local config = require("msvc-tools.config")
local commands = require("msvc-tools.commands")

function M.setup(opts)
	config.setup(opts)
	commands.register()

	vim.notify("msvc-tools initialized")
end

return M
