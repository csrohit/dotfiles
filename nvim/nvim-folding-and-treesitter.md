# Neovim folding and Tree-sitter shortcuts

`<leader>` is **Space**. Keys are case-sensitive. Operator-pending mode starts after an operator such as `d` (delete), `c` (change), or `y` (yank).

## Code folding

This config uses nvim-ufo. It tries Tree-sitter first and falls back to indentation. Folds start expanded and the fold column is hidden.

| Normal mode | Action |
| --- | --- |
| `za` | Toggle the fold under the cursor |
| `zc` / `zo` | Close / open one fold level under the cursor |
| `zC` / `zO` | Close / open folds recursively under the cursor |
| `zM` / `zR` | Close / open all folds in the current window using nvim-ufo |
| `zj` / `zk` | Jump to the start of the next fold / the end of the previous fold |
| `zv` | Open enough folds to reveal the cursor line |
| `zi` | Toggle folding in the current window |

For a quick outline, press `zM`, move to the section you want, and press `zo`. Press `zR` to expand everything again. See `:help fold-commands` for more built-in commands.

## Tree-sitter text objects

| Object | Around | Inside |
| --- | --- | --- |
| Function | `af` | `if` |
| Class or struct where supported | `ac` | `ic` |
| Argument or parameter | `aa` | `ia` |

Use these in Visual or operator-pending mode. From Normal mode, `vaf` selects a function, `yaf` yanks it, and `cia` changes the inside of an argument.

| Keys | Action | Modes |
| --- | --- | --- |
| `]f` / `[f` | Jump to the next / previous function start | Normal, Visual, operator-pending |
| `]F` / `[F` | Jump to the next / previous function end | Normal, Visual, operator-pending |
| `]a` / `[a` | Jump to the next / previous argument start | Normal, Visual, operator-pending |
| `Space a` / `Space A` | Swap the current argument with the next / previous one | Normal |

These mappings are buffer-local for C, C++, Lua, Python, JavaScript, TypeScript, Rust, and Go. They require a parser when the buffer's `FileType` event runs, and each action depends on the language's text-object queries. TypeScript, Rust, and Go are outside this config's automatic parser install list.

## Tree-sitter highlighting and Flash

| Keys | Action | Modes |
| --- | --- | --- |
| `Space t T` | Toggle Tree-sitter highlighting for the current buffer | Normal |
| `S` | Use Flash labels to select a syntax node around the cursor | Normal, Visual, operator-pending |
| `R` | Search for text with Flash, then select a syntax node around a match | Visual, operator-pending |

Try `yR`, type a search pattern, then choose a Flash label to yank the matching syntax node. Run `:InspectTree` to see the current buffer's syntax tree.

## Check a mapping

In a source file, press `Space ?` to see the current buffer's local mappings. Run `:verbose nmap ]f` to check the function motion, `:verbose xmap af` to check Visual selection, or `:verbose nmap zM` to check the nvim-ufo mapping.

Config files: [nvim-ufo](lua/csrohit/plugins/ufo.lua), [Tree-sitter parsers](lua/csrohit/plugins/treesitter.lua), [text objects](lua/csrohit/plugins/treesitter-textobjects.lua), [Flash](lua/csrohit/plugins/flash.lua), [Snacks](lua/csrohit/plugins/snacks.lua), [which-key](lua/csrohit/plugins/which-key.lua), and [leader key](lua/csrohit/options.lua).
