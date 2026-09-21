-- Color nested delimiters such as (), {}, and [] so matching scopes are easier
-- to visually distinguish in C, C++, and other Tree-sitter backed buffers.
return {
    "HiPhish/rainbow-delimiters.nvim",
    event = { "BufReadPost", "BufNewFile" },
}
