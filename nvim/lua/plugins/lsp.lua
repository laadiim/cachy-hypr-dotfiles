return {
	{
		"williamboman/mason.nvim",
		lazy = false,
		config = function()
			require("mason").setup({
				registries = {
					"github:mason-org/mason-registry",
					"github:Crashdummyy/mason-registry",
				},
			})
		end,
	},

	{
		"williamboman/mason-lspconfig.nvim",
		lazy = false,
		opts = {
			automatic_installation = true,
		},
	},

	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			-- cmp capabilities
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- ========== SERVERS ==========

			-- TypeScript / JavaScript
			vim.lsp.config("ts_ls", {
				capabilities = capabilities,
			})

			-- HTML
			vim.lsp.config("html", {
				capabilities = capabilities,
			})

			-- Lua
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" },
						},
					},
				},
			})

			-- Python
			vim.lsp.config("pyright", {
				capabilities = capabilities,
			})

			-- C++
			vim.lsp.config("clangd", {
				capabilities = capabilities,
			})

			-- C#
			vim.lsp.config("roslyn", {
				capabilities = capabilities,
			})

			-- XML
			vim.lsp.config("lemminx", {
				capabilities = capabilities,
			})

			-- Enable all
			vim.lsp.enable({
				"ts_ls",
				"html",
				"lua_ls",
				"pyright",
				"clangd",
				"roslyn",
				"lemminx",
			})

			-- ========== KEYMAPS ==========

			vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
			vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { desc = "Go to definition" })
			vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, { desc = "Go to references" })
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Open code actions" })
		end,
	},
	{
		"stevearc/conform.nvim",
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					python = { "ruff_format" },

					cpp = { "clang_format" },
					c = { "clang_format" },
					h = { "clang_format" },
					hpp = { "clang_format" },

					lua = { "stylua" },

					xml = { "xmlformatter" },
					svg = { "xmlformatter" },
				},
			})

			-- Format on save
			vim.api.nvim_create_autocmd("BufWritePre", {
				callback = function(args)
					require("conform").format({ bufnr = args.buf })
				end,
			})

			-- Manual format keybind
			vim.keymap.set("n", "<leader>bf", function()
				require("conform").format({
					lsp_fallback = true,
					async = false,
					timeout_ms = 1000,
				})
			end, { desc = "Format buffer" })
		end,
	},
	{
		"mfussenegger/nvim-lint",
		config = function()
			local lint = require("lint")

			lint.linters_by_ft = {
				python = { "ruff" },

				cpp = { "clangtidy" },
				c = { "clangtidy" },
			}

			vim.api.nvim_create_autocmd({ "BufWritePost" }, {
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = function()
			require("nvim-autopairs").setup({
				check_ts = true, -- use treesitter
				enable_check_bracket_line = false,
			})
		end,
	},
}
