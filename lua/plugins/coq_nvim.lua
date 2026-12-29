vim.g.coq_settings = {
	auto_start = "shut-up",
}

vim.pack.add({
	{ src = "https://github.com/ms-jpq/coq_nvim", version = "coq" },
	{ src = "https://github.com", version = "artifacts" },
	{ src = "https://github.com/ms-jpq/coq.thirdparty", version = "3p" },
	"https://github.com",
})

local coq = require("coq")

local servers = { "lua_ls", "config", "pyright" }

for _, server in ipairs(servers) do
	vim.lsp.config(
		server,
		coq.lsp_ensure_capabilities({
			-- Hier optionale server-spezifische Settings eintragen
		})
	)
	vim.lsp.enable(server)
end
