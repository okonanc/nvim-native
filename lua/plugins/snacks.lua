vim.pack.add({
	"https://github.com/folke/snacks.nvim",
	"https://github.com/folke/which-key.nvim",
})

local s = require("snacks")
local wk = require("which-key")

s.setup({})
wk.setup({})

vim.keymap.set("n", "<leader>?", function()
	wk.show()
end, { desc = "Keybindings anzeigen" })

vim.keymap.set("n", "<leader>sk", function()
	s.picker.keymaps()
end, { desc = "Keybindings durchsuchen" })
