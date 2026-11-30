return {
	"folke/snacks.nvim",
	opts = {
		picker = {
			actions = {
				delete_projects = function(picker, _)
					Snacks.picker.actions.close(picker)
					local items = picker:selected({ fallback = true })
					vim.defer_fn(function()
						local ok, err = pcall(function()
							vim.cmd("edit " .. vim.fn.stdpath("state") .. "/shada/main.shada")
							for _, item in ipairs(items) do
								if item and item.file then
									local regex = "^\\S\\(\\n\\s\\|[^\\n]\\)\\{-}"
										.. vim.fn.escape(item.file, "/\\~.*^$[]")
										.. "\\_.\\{-}\\n*\\ze\\(^\\S\\|\\%$\\)"
									vim.cmd("silent! %s/" .. regex .. "//ge")
								end
							end
							vim.cmd("write!")
						end)
						vim.cmd("silent! rshada!")
						vim.cmd("silent! bwipeout!")
						if not ok then
							vim.notify("delete_projects: " .. tostring(err), vim.log.levels.ERROR)
						end
						Snacks.picker.projects()
					end, 100)
				end,
			},
			sources = {
				projects = {
					win = {
						input = {
							keys = {
								["<C-x>"] = { "delete_projects", mode = { "n", "i" } },
							},
						},
						list = {
							keys = {
								["<C-x>"] = { "delete_projects", mode = "n" },
							},
						},
					},
				},
			},
		},
	},
}
