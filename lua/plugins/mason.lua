-- NixOS: tools come from the Nix configuration, Mason's prebuilt binaries don't run there
if vim.uv.fs_stat("/etc/NIXOS") then
	return
end

vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
})

-- "append": tools installed by the system take precedence
require("mason").setup({ PATH = "append" })

-- Installed only if `exe` is missing and everything in `needs` is available
local tools = {
	{ exe = "lua-language-server", pkg = "lua-language-server" },
	{ exe = "bash-language-server", pkg = "bash-language-server", needs = { "npm" } },
	{ exe = "shellcheck", pkg = "shellcheck" }, -- used by bash-language-server for warnings
	{ exe = "nil", pkg = "nil", needs = { "cargo", "nix" } }, -- its build calls `nix`
	{ exe = "stylua", pkg = "stylua" },
}

local function executable(exe)
	return vim.fn.executable(exe) == 1
end

local missing = vim.tbl_filter(function(tool)
	return not executable(tool.exe) and vim.iter(tool.needs or {}):all(executable)
end, tools)

if #missing == 0 then
	return
end

local registry = require("mason-registry")
registry.refresh(vim.schedule_wrap(function()
	for _, tool in ipairs(missing) do
		local ok, pkg = pcall(registry.get_package, tool.pkg)
		if ok and not pkg:is_installed() and not pkg:is_installing() then
			vim.notify("Mason: installing " .. tool.pkg)
			pkg:install()
		end
	end
end))
