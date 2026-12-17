return {
	-- blink.cmp: Tab принимает дополнение, Enter — нет (переход на новую строку).
	-- preset "enter" по умолчанию вешает на <CR> accept, поэтому явно выключаем его.
	{
		"saghen/blink.cmp",
		opts = function(_, opts)
			opts.keymap = opts.keymap or {}
			opts.keymap.preset = "enter"
			opts.keymap["<CR>"] = false -- Enter не принимает вариант дополнения
			opts.keymap["<Tab>"] = { "accept", "fallback" } -- Tab принимает, если меню открыто
			opts.keymap["<S-Tab>"] = { "select_prev", "fallback" }
			return opts
		end,
	},
}
