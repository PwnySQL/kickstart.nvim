-- Use XML syntax highlighting
-- vim.defer_fn(function()
--   vim.cmd 'set syntax=xml'
-- end, 0)
-- Redundant because this configures treesitter to use XML highlighting.
vim.treesitter.language.register('xml', { 'hdev' })

-- Add custom commands in registers.
-- Use \x1b as escape sequence for ^[ (ESC)
-- Use \x15 as escape sequence for ^U (clear indentation in insert mode)
-- Use \x0D as escape sequence for ^M (carriage return)
-- Use \x12 as escape sequence for ^R (Ctrl+R)
-- Copy the whitespace inside whichever XML tag starts the line above:
--   Match everything except > to the first >
--   Reset the returned match start using \zs
--   Capture any whitespace afterwards
local hdev_indent = "\x12=matchstr(getline(line('.')-1), '^[^>]*>\\zs[[:blank:]]*')\x0D"
vim.fn.setreg('l', 'o\x15<l>' .. hdev_indent .. '</l>\x1bF<i', 'c')
-- Inline @c so it remains transparent to @@ when invoked in the @r macro.
local c_macro = 'o\x15<c>' .. hdev_indent .. '* </c>\x1bF<i'
vim.fn.setreg('c', c_macro, 'c')
vim.fn.setreg('r', 'k/^<c>.\\{70,\\}$\x0D70|F cl</c>\x1blD' .. c_macro .. '\x12"\x1bld$', 'c')
