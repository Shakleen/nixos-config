-- Extra keymaps; loaded by LazyVim on VeryLazy
local map = vim.keymap.set

-- Half/full page scrolling keeps the cursor line centered
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
map("n", "<C-f>", "<C-f>zz", { desc = "Page down (centered)" })
map("n", "<C-b>", "<C-b>zz", { desc = "Page up (centered)" })

-- Delete to the black hole register (don't clobber the clipboard/registers)
map({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yanking" })

-- Paste over selection without overwriting the unnamed register
map("x", "<leader>p", '"_dP', { desc = "Paste without yanking selection" })
