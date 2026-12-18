local M = {}

local vswhere = require("msvc-tools.toolchain.vswhere")

-- find vswhere installation_path
function M.find()
	local installation_path = vswhere.get_installation_path()

	if not installation_path then
		return nil, "Visual Studio was not found."
	end

	local candidates = {
		vim.fs.joinpath(installation_path, "MSBuild", "Current", "Bin", "amd64", "MSBuild.exe"),

		vim.fs.joinpath(installation_path, "MSBuild", "Current", "Bin", "MSBuild.exe"),
	}

	for _, path in ipairs(candidates) do
		if vim.fn.executable(path) == 1 then
			return path
		end
	end

	return nil, "MSBuild.exe was not found."
end

function M.create_command(solution_path, opts)
	opts = opts or {}

	local executable, err = M.find()

	if not executable then
		return nil, err
	end

	return {
		executable,
		solution_path,
		-- build target
		"/t:" .. (opts.target or "Build"),

		-- what is build configuration
		"/p:Configuration=" .. (opts.configuration or "Debug"),
		-- what is platform
		"/p:Platform=" .. (opts.platform or "x64"),

		"/m",
	}
end

return M
