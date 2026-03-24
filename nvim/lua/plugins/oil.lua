return {
	{
		"stevearc/oil.nvim",
		lazy = false,
		dependencies = { { "nvim-mini/mini.icons", opts = {} } },

		opts = {
			default_file_explorer = true,
			skip_confirm_for_simple_edits = true,
			view_options = {
				show_hidden = true,
				is_always_hidden = function(name, _)
					return name == "node_modules" or name == ".git"
				end,
			},
		},

		config = function(_, opts)
			require("oil").setup(opts)

			vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>", { desc = "Open Oil file explorer" })
		end,
	},
}
