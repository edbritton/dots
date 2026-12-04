return {
	{
		"terminal-title",
		virtual = true,
		config = function()
			if vim.env.TERM_PROGRAM ~= "Apple_Terminal" then
				return
			end

			vim.o.title = true
			vim.o.titlestring =
				"%{expand('%:t') ==# '' ? 'Neovim' : 'Neovim – ' . (expand('%:t') ==# 'neo-tree filesystem [1]' ? expand('%:p:h') : expand('%:t'))}"

			vim.api.nvim_create_autocmd("VimLeave", {
				callback = function()
					io.stdout:write("\27]2;\007")
					io.stdout:flush()
				end,
			})
		end,
	},
}
