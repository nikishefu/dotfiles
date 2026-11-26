return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				on_colors = function(colors)
					colors.bg = "#181818"
					colors.bg_dark = "#151515"
					colors.bg_dark1 = "#0d0d0d"
					colors.bg_float = colors.bg
					colors.bg_highlight = "#282828"
					colors.bg_popup = colors.bg
					colors.bg_search = "#3d59a1"
					colors.bg_sidebar = colors.bg
					colors.bg_statusline = colors.bg
					colors.bg_visual = colors.bg_highlight

					colors.fg = "#eeeeff"
					colors.comment = "#6873a0"
				end,

				on_highlights = function(highlights, colors)
					highlights.ColorColumn.bg = "#171717"
					highlights.TabLine = { bg = "#1f1f1f", fg = colors.fg }
					highlights.TabLineSel = { bg = colors.red, fg = "#000000" }
				end,

				styles = {
					-- Background styles. Can be "dark", "transparent" or "normal"
					sidebars = "transparent", -- style for sidebars, see below
					floats = "transparent", -- style for floating windows
				},
			})
			vim.cmd([[ colorscheme tokyonight-night ]])
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("lualine_config.evil_lualine")
		end,
	},
	{ "danilamihailov/beacon.nvim" },
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			indent = { enabled = true },
			scroll = { enabled = true },
			quickfile = { enabled = true },
			bigfile = { enabled = true },
			dim = { enabled = true },
			toggle = { enabled = true },
			words = { enabled = true },
			lazygit = { enabled = true },
		},
		keys = {
			{
				"<leader>sc",
				function()
					Snacks.picker.colorschemes()
				end,
				desc = "Colorschemes",
			},
			{
				"]]",
				function()
					Snacks.words.jump(vim.v.count1)
				end,
				desc = "Next Reference",
				mode = { "n", "t" },
			},
			{
				"[[",
				function()
					Snacks.words.jump(-vim.v.count1)
				end,
				desc = "Prev Reference",
				mode = { "n", "t" },
			},
			{
				"<leader>lg",
				function()
					Snacks.lazygit()
				end,
				desc = "Lazygit",
			},
		},
		init = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				callback = function()
					-- Setup some globals for debugging (lazy-loaded)
					_G.dd = function(...)
						Snacks.debug.inspect(...)
					end
					_G.bt = function()
						Snacks.debug.backtrace()
					end
					vim.print = _G.dd -- Override print to use snacks for `:=` command

					-- Create some toggle mappings
					Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
					Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
					Snacks.toggle.diagnostics():map("<leader>ud")
					Snacks.toggle.inlay_hints():map("<leader>uh")
					Snacks.toggle.indent():map("<leader>ug")
					Snacks.toggle.dim():map("<leader>sd")
				end,
			})
		end,
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
}
