return {
	-- Отключить всплывающие плашки и inline-текст диагностик Pyright/LSP.
	-- Знаки (значок в колонке номеров) оставляем, чтобы ошибки были видны,
	-- но не отвлекали во время письма.
	{
		"neovim/nvim-lspconfig",
		opts = {
			diagnostics = {
				virtual_text = false, -- нет inline-текста под кодом
				float = false, -- нет плашки-окна снизу справа
				underline = true, -- подчёркивание ошибок оставляем
				update_in_insert = false,
				severity_sort = true,
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.HINT] = " ",
						[vim.diagnostic.severity.INFO] = " ",
					},
				},
			},
		},
	},
}
