return {
{
  "echasnovski/mini.pairs",
  version = false, -- always use latest
  event = "InsertEnter", -- load when you start typing
  config = function()
    require("mini.pairs").setup()
  end,
}
}
