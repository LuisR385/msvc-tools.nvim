local M = {}

function M.find(start_path)
	local solutions = vim.fs.find(function(name)
		return name:lower():match("%.sln$") ~= nil
	end, {
		path = start_path,
		upward = true,
		type = "file",
		limit = 1,
	})
	return solutions[1]
end

return M
