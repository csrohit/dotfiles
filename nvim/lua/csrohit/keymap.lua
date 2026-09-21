
function Map(mode, lhs, rhs, opts)
    local options = { noremap = true, silent = true }
    if opts then
        options = vim.tbl_extend("force", options, opts)
    end
    vim.keymap.set(mode, lhs, rhs, options)
end

-- mapping for normal mode
function Nmap(lhs, rhs, opts)
    Map("n", lhs, rhs, opts)
end

-- mapping for visual mode
function Vmap(lhs, rhs, opts)
    Map("v", lhs, rhs, opts)
end
Nmap("<TAB>", ":bn<CR>", { desc = "Next buffer" })
Nmap("<S-TAB>", ":bp<CR>", { desc = "Previous buffer" })

-- Move Lines
vim.keymap.set("n", "<M-Down>", "<cmd>m .+1<cr>==", { desc = "Move down" })
vim.keymap.set("n", "<M-Up>", "<cmd>m .-2<cr>==", { desc = "Move up" })
vim.keymap.set("i", "<M-Down>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
vim.keymap.set("i", "<M-Up>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
vim.keymap.set("v", "<M-Down>", ":m '>+1<cr>gv=gv", { desc = "Move down" })
vim.keymap.set("v", "<M-Up>", ":m '<-2<cr>gv=gv", { desc = "Move up" })

vim.keymap.set("n", "<M-j>", "<cmd>m .+1<cr>==", { desc = "Move down" })
vim.keymap.set("n", "<M-k>", "<cmd>m .-2<cr>==", { desc = "Move up" })
vim.keymap.set("i", "<M-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
vim.keymap.set("i", "<M-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
vim.keymap.set("v", "<M-j>", ":m '>+1<cr>gv=gv", { desc = "Move down" })
vim.keymap.set("v", "<M-k>", ":m '<-2<cr>gv=gv", { desc = "Move up" })

-- Aerial code outline
Nmap("<leader>cs", "<cmd>AerialToggle!<CR>", { desc = "Toggle Code Outline" })

-- Diagnostics to quickfix/loclist
Nmap("<leader>xx", function() vim.diagnostic.setloclist() end, { desc = "Buffer Diagnostics (loclist)" })
Nmap("<leader>xX", function() vim.diagnostic.setqflist() end, { desc = "Workspace Diagnostics (qflist)" })
Nmap("[d", function() vim.diagnostic.goto_prev() end, { desc = "Prev diagnostic" })
Nmap("]d", function() vim.diagnostic.goto_next() end, { desc = "Next diagnostic" })

-- Quit
Nmap("<leader>qq", "<cmd>qa<CR>", { desc = "Quit All" })

-- Better window navigation (when not using tmux)
Nmap("<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
Nmap("<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
Nmap("n", "nzzzv", { desc = "Next search result centered" })
Nmap("N", "Nzzzv", { desc = "Prev search result centered" })

-- Stay in visual mode after indenting
Vmap("<", "<gv")
Vmap(">", ">gv")

-- Copy file paths to clipboard
Nmap("<leader>cf", function() vim.fn.setreg("+", vim.fn.expand("%:t")) end, { desc = "Copy filename" })
Nmap("<leader>cp", function() vim.fn.setreg("+", vim.fn.expand("%:.")) end, { desc = "Copy relative path" })
Nmap("<leader>cP", function() vim.fn.setreg("+", vim.fn.expand("%:p")) end, { desc = "Copy absolute path" })
