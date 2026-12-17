return {
	-- blink.cmp: автодополнение подтверждается только Tab.
	-- Enter и пробел не принимают вариант — они переводят строку / вставляют пробел.
	-- Когда меню закрыто, Tab ведёт себя как обычно (отступ / новая строка).
	{
		"saghen/blink.cmp",
		config = function(_, opts)
			opts.keymap = {
				preset = "enter",
				["<Tab>"] = { "accept", "fallback" },
				["<S-Tab>"] = { "select_prev", "fallback" },
			}
			require("blink.cmp").setup(opts)
		end,
	},
}
