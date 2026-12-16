return {
	{
		"ajbucci/ipynb.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"neovim/nvim-lspconfig",
			-- "nvim-tree/nvim-web-devicons", -- optional, для иконок языков в границах ячеек
			-- "folke/snacks.nvim",           -- optional, для инлайн-рендера картинок (уже есть в lazy)
		},
		-- ft = { "ipynb" },  -- загружается при запуске nvim, доступны команды :Notebook*
		opts = {
			keymaps = {
				-- Навигация (Notebook mode)
				next_cell = "]]",
				prev_cell = "[[",
				-- Навигация (оба режима)
				jump_to_cell = "<leader>kj",
				-- Операции с ячейками (Notebook mode)
				cut_cell = "dd",
				paste_cell_below = "p",
				paste_cell_above = "P",
				move_cell_down = "<M-j>",
				move_cell_up = "<M-k>",
				-- Операции с ячейками (оба режима)
				add_cell_above = "<leader>ka",
				add_cell_below = "<leader>kb",
				make_markdown = "<leader>km",
				make_code = "<leader>ky",
				make_raw = "<leader>kr",
				fold_toggle = "<leader>kf",
				-- Выполнение (оба режима)
				execute_cell = "<C-CR>",
				execute_and_next = "<S-CR>",
				execute_and_insert = "<M-CR>",
				execute_all_below = nil,
				menu_execute_cell = "<leader>kx",
				menu_execute_and_next = "<leader>kX",
				-- Вывод (оба режима)
				open_output = "<leader>ko",
				clear_output = "<leader>kc",
				clear_all_outputs = "<leader>kC",
				-- Ядро (оба режима)
				interrupt_kernel = "<C-c>",
				kernel_interrupt = "<leader>ki",
				kernel_restart = "<leader>k0",
				kernel_start = "<leader>ks",
				kernel_shutdown = "<leader>kS",
				kernel_info = "<leader>kn",
				-- Инспектор переменных (оба режима)
				variable_inspect = "<leader>kh",
				cell_variables = "<leader>kv",
				toggle_auto_hover = "<leader>kH",
			},
			border_hints = {
				enabled = true,
				show_on_hover = true,
				show_on_edit = true,
			},
			kernel = {
				auto_connect = false,
				show_status = true,
				python_path = nil, -- авто-поиск .venv / venv / system python
			},
			images = {
				enabled = true,
				cache_dir = vim.fn.stdpath("cache") .. "/ipynb.nvim",
			},
			inspector = {
				close = { "q", "<Esc>" },
				inspect = { "K", "<CR>" },
				auto_hover = {
					enabled = false,
					delay = 500,
				},
			},
			folding = {
				hide_output = false,
			},
			format = {
				enabled = true,
				trailing_blank_lines = 0,
			},
			shadow = {
				location = "workspace", -- LSP видит файлы проекта (включая lab02_tests.py)
				dir = ".ipynb.nvim",    -- подпапка в корне проекта для теневого буфера
			},
		},
		config = function(_, opts)
			require("ipynb").setup(opts)
		end,
	},
}
