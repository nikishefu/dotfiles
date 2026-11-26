return {
	{
		"nvim-treesitter/nvim-treesitter",
		config = function()
			local ts = require("nvim-treesitter")

			ts.setup({
				install_dir = vim.fn.stdpath("data") .. "/site",
			})

			local my_languages = {
				"cpp",
				"css",
				"cmake",
				"python",
				"dockerfile",
				"bash",
				"yaml",
				"go",
				"gosum",
				"gomod",
				"c",
				"lua",
				"vim",
				"query",
				"hyprlang",
				"jq",
				"make",
				"toml",
				"markdown_inline",
				"rust",
				"ssh_config",
				"sql",
				"strace",
				"diff",
				"csv",
				"git_config",
				"gitcommit",
				"gitignore",
				"git_rebase",
				"json",
			}

			ts.install(my_languages)

			local ts_group = vim.api.nvim_create_augroup("NativeTreesitterSetup", { clear = true })

			vim.api.nvim_create_autocmd("FileType", {
				group = ts_group,
				callback = function(args)
					local buf = args.buf
					local lang = vim.treesitter.language.get_lang(args.match)
					if not vim.tbl_contains(my_languages, lang) or not vim.treesitter.get_parser(buf, lang) then
						return
					end

					vim.treesitter.start(buf, lang)
					vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

					for _, win in ipairs(vim.fn.win_findbuf(buf)) do
						vim.wo[win][0].foldmethod = "expr"
						vim.wo[win][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
						vim.wo[win][0].foldlevel = 99
					end
				end,
			})
		end,
	},
	{
		"stevearc/conform.nvim",
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
					rust = { "rustfmt", lsp_format = "fallback" },
					javascript = { "prettierd", "prettier", stop_after_first = true },
					go = { "goimports", "gofumpt" },
					terraform = { "terraform_fmt" },
					json = { "prettier" },
				},
			})
			vim.keymap.set("n", "gq", function()
				require("conform").format()
			end)
		end,
	},
	{
		"mfussenegger/nvim-lint",
		config = function()
			require("lint").linters_by_ft = {
				python = { "ruff" },
				yaml = { "yamllint" },
				terraform = { "tflint" },
			}
			vim.api.nvim_create_autocmd({ "BufWritePost" }, {
				callback = function()
					require("lint").try_lint()
				end,
			})
		end,
	},
	{ "airblade/vim-gitgutter" },
	{
		"fei6409/log-highlight.nvim",
		opts = {},
	},
	{
		"kndndrj/nvim-dbee",
		dependencies = {
			"MunifTanjim/nui.nvim",
		},
		build = function()
			-- Install tries to automatically detect the install method.
			-- if it fails, try calling it with one of these parameters:
			--    "curl", "wget", "bitsadmin", "go"
			require("dbee").install()
		end,
		config = function()
			require("dbee").setup()
			vim.keymap.set("n", "<leader>db", "<cmd>Dbee<CR>", { silent = true })
		end,
	},
}
