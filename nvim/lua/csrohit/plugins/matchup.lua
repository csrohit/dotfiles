-- Improve matching-pair navigation and highlighting with %, including C/C++
-- preprocessor chains such as #if, #else, #elif, and #endif.
return {
    "andymass/vim-matchup",
    init = function()
        vim.g.matchup_matchparen_offscreen = { method = "popup" }
    end,
}
