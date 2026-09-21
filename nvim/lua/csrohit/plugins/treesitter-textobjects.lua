return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
        local select = require("nvim-treesitter-textobjects.select")
        local move = require("nvim-treesitter-textobjects.move")
        local swap = require("nvim-treesitter-textobjects.swap")

        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "c", "cpp", "lua", "python", "javascript", "typescript", "rust", "go" },
            callback = function(args)
                local bufnr = args.buf
                local opts = { buffer = bufnr, silent = true }

                local ok, _ = pcall(vim.treesitter.get_parser, bufnr)
                if not ok then return end

                local function map(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", opts, { desc = desc }))
                end

                -- SELECTION: function
                map({ "x", "o" }, "af", function() select.select_textobject("@function.outer", "textobjects") end, "Around function")
                map({ "x", "o" }, "if", function() select.select_textobject("@function.inner", "textobjects") end, "Inside function")

                -- SELECTION: class/struct
                map({ "x", "o" }, "ac", function() select.select_textobject("@class.outer", "textobjects") end, "Around class")
                map({ "x", "o" }, "ic", function() select.select_textobject("@class.inner", "textobjects") end, "Inside class")

                -- SELECTION: parameter/argument
                map({ "x", "o" }, "aa", function() select.select_textobject("@parameter.outer", "textobjects") end, "Around argument")
                map({ "x", "o" }, "ia", function() select.select_textobject("@parameter.inner", "textobjects") end, "Inside argument")

                -- NAVIGATION: function
                map({ "n", "x", "o" }, "]f", function() move.goto_next_start("@function.outer", "textobjects") end, "Next function start")
                map({ "n", "x", "o" }, "[f", function() move.goto_previous_start("@function.outer", "textobjects") end, "Prev function start")
                map({ "n", "x", "o" }, "]F", function() move.goto_next_end("@function.outer", "textobjects") end, "Next function end")
                map({ "n", "x", "o" }, "[F", function() move.goto_previous_end("@function.outer", "textobjects") end, "Prev function end")

                -- NAVIGATION: argument
                map({ "n", "x", "o" }, "]a", function() move.goto_next_start("@parameter.outer", "textobjects") end, "Next argument")
                map({ "n", "x", "o" }, "[a", function() move.goto_previous_start("@parameter.outer", "textobjects") end, "Prev argument")

                -- SWAP: arguments
                map("n", "<leader>a", function() swap.swap_next("@parameter.inner", "textobjects") end, "Swap next argument")
                map("n", "<leader>A", function() swap.swap_previous("@parameter.inner", "textobjects") end, "Swap prev argument")
            end,
        })
    end,
}
