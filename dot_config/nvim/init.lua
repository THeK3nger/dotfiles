-- Use Oil instead of the builtin directory browser.
vim.g.loaded_nvim_dir_plugin = 1

require("keybindings")
require("options")

require("config.lazy")

vim.o.guifont = "JetBrainsMono Nerd Font"
vim.cmd.colorscheme("catppuccin")

vim.diagnostic.config({
	virtual_text = false,
	severity_sort = true,
	float = { border = "rounded", source = true },
})

-- Autoreload files. Useful if they get changed by coding agents in the background.
vim.o.autoread = true
