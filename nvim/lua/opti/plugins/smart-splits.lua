return {
  "mrjones2014/smart-splits.nvim",
  lazy = false,
  dependencies = {
    { "smart-splits-nvim/backend-tmux", main = "smart-splits-backend-tmux" },
  },
  opts = {
    mux = { backend = "smart-splits-backend-tmux" },
    resize = {
      amount = 3,
      ignored_events = { "BufEnter", "WinEnter" },
    },
    move = {
      at_edge = "wrap",
      float = "previous",
      same_row = false,
    },
    swap = { move_cursor = false },
    log = { level = "info" },
  },
  keys = {
    { "<C-Left>", function() require("smart-splits").move_cursor_left() end },
    { "<C-Down>", function() require("smart-splits").move_cursor_down() end },
    { "<C-Up>", function() require("smart-splits").move_cursor_up() end },
    { "<C-Right>", function() require("smart-splits").move_cursor_right() end },
    { "<C-\\>", "<cmd>wincmd p<cr>" },
  },
}
