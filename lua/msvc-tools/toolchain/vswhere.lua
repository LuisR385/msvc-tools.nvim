local M = {}

function M.find()
	local program_files = vim.env["ProgramFiles(x86)"]

	if not program_files then
		return nil
	end

	local path = vim.fs.joinpath(program_files, "Microsoft Visual Studio", "Installer", "vswhere.exe")

	if vim.fn.executable(path) ~= 1 then
		return nil
	end

	return path
end

function M.get_installation_path()
	local vswhere = M.find()

	if not vswhere then
		return nil
	end

	local result = vim.system({
		vswhere,
		"-latest",
		"-products",
		"*",
		"-requires",
		"Microsoft.VisualStudio.Component.VC.Tools.x86.x64",
		"-property",
		"installationPath",
	}, {
		text = true,
	}):wait()

	if result.code ~= 0 then
		return nil
	end

	local path = vim.trim(result.stdout or "")

	if path == "" then
		return nil
	end

	return path
end

return M
