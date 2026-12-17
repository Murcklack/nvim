return {
	-- blink.cmp: автодополнение подтверждается Tab, а не пробелом.
	-- Когда меню補完 закрыто, Tab ведёт себя как обычно (отступ / новая строка).
	{
		"saghen/blink.cmp",
		config = function(_, opts)
			opts.keymap = {
				preset = "enter",
				["<Tab>"] = { "accept", "fallback" },
				["<S-Tab>"] = { "select_prev", "fallback" },
				["<CR>"] = { "accept", "fallback" },
			}
			require("blink.cmp").setup(opts)
		end,
	},
}
