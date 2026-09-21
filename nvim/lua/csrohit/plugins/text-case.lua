return {
  "johmsalas/text-case.nvim",
  config = function()
    require("textcase").setup({})
  end,
  keys = {
    { "gac", function() require("textcase").current_word("to_camel_case") end,    desc = "To camelCase" },
    { "gap", function() require("textcase").current_word("to_pascal_case") end,   desc = "To PascalCase" },
    { "gas", function() require("textcase").current_word("to_snake_case") end,    desc = "To snake_case" },
    { "gau", function() require("textcase").current_word("to_constant_case") end, desc = "To CONSTANT_CASE" },
    { "gad", function() require("textcase").current_word("to_dash_case") end,     desc = "To dash-case" },
    { "gat", function() require("textcase").current_word("to_title_case") end,    desc = "To Title Case" },
    {
      "ga.",
      function()
        local textcase = require("textcase")
        local options = {
          "to_camel_case", "to_pascal_case", "to_snake_case",
          "to_dash_case", "to_constant_case", "to_dot_case",
          "to_phrase_case", "to_title_case", "to_path_case",
        }
        Snacks.picker.select(options, { prompt = "Select Text Case" }, function(choice)
          if choice then
            textcase.current_word(choice)
          end
        end)
      end,
      desc = "Select Text Case",
    },
  },
}
