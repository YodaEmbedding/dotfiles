local utils = require("utils")

---@format disable

-- Disable defaults
pcall(vim.keymap.del, "n", "gra")
pcall(vim.keymap.del, "n", "gri")
pcall(vim.keymap.del, "n", "grn")
pcall(vim.keymap.del, "n", "grr")

local sel = utils.jump_window_with_wrap
local sel_opts = { silent = true, noremap = true }

local mappings = {
  -- Formatting
  { "n", "<F8>", ":set textwidth=72<CR>" },           -- Format width
  { "n", "<F9>", ":set textwidth=79<CR>" },           -- Format width
  { "x", "gq", "<Esc>:let tw=&tw<CR>:set tw=72<CR>gvgq:let &tw=tw<CR>" },  -- Format width (72-char)
  { "n", "gs", "vip:sort<CR>" },                      -- Sort
  { "x", "gs", ":sort<CR>" },                         -- Sort
  { "n", "<Leader><Space>", ":FixWhitespace<CR>" },   -- Strip trailing whitespace

  -- Macros
  { "n", "<F5>", "@q", {silent = true} },             -- Macro run q
  { "n", "<F6>", "@@", {silent = true} },             -- Macro run previous
  { "x", "<F5>", ":normal @q<CR>", {silent = true} }, -- Macro run q
  { "x", "<F6>", ":normal @@<CR>", {silent = true} }, -- Macro run previous

  -- Pasting
  { "x", "p", 'p:let @"=@0<CR>', {silent = true} },   -- Paste blackhole
  { "i", "<C-v>", '<C-o>"+p' },                       -- Paste clipboard

  -- Buffers
  { "n", "<S-Tab>", ":e#<CR>" },                      -- Previous buffer

  -- Save, quit, kill
  { "n", "zx", ":qa<CR>" },                           -- Quit
  { "n", "zX", ":qa!<CR>" },                          -- Quit
  { "n", "<C-s>", ":up<CR>" },                        -- Save
  { "n", "<Space>s", ":up<CR>" },                     -- Save
  { "c", "w!!", "w !sudo tee > /dev/null %" },        -- Save as sudo
  { "c", "x!!", "x !sudo tee > /dev/null %" },        -- Save as sudo

  -- Navigation
  { "n", "<Space>;",  "," },                          -- Repeat f/t (reverse)

  -- Search
  { "n", "<leader>/", [[/\<\><Left><Left>]] },          -- Search whole word
  { "x", "&", '"hy:%s/<C-r>h//gc<Left><Left><Left>' },  -- Substitute selection

  { "n", "<Space>/", [[/\v]] },                         -- Very magic regex
  { "n", "<Space>?", [[:%s/\v]] },                      -- Very magic regex
  { "x", "<Space>?", [[:s/\v]] },                       -- Very magic regex

  -- Misc
  { "x", ".", ":normal .<CR>", {silent = true} },     -- Dot repeat
  { "n", "<Leader>w", utils.toggle_wrap },            -- Toggle wrap
  { "n", "<Leader>e", ":e %:h/" },                    -- Edit file at cwd

  -- Jumplist
  { "n", "<C-P>", "<C-I>",                            -- Next jump in jumplist
    cond = not _G.plugin_loaded("before.nvim"),
  },

  -- Add <count>jk motions to jumplist
  { "n", "j", "(v:count >= 1 ? 'm`' . v:count : '') . 'j'", {expr = true} },
  { "x", "j", "(v:count >= 1 ? 'm`' . v:count : '') . 'j'", {expr = true} },
  { "n", "k", "(v:count >= 1 ? 'm`' . v:count : '') . 'k'", {expr = true} },
  { "x", "k", "(v:count >= 1 ? 'm`' . v:count : '') . 'k'", {expr = true} },

  -- Don't add {} motions to jumplist
  { "n", "{", "<Cmd>execute 'keepjumps normal! ' . v:count1 . '{'<CR>", {silent = true} },
  { "n", "}", "<Cmd>execute 'keepjumps normal! ' . v:count1 . '}'<CR>", {silent = true} },

  -- Don't add () motions to jumplist
  { "n", "(", "<Cmd>execute 'keepjumps normal! ' . v:count1 . '('<CR>", {silent = true} },
  { "n", ")", "<Cmd>execute 'keepjumps normal! ' . v:count1 . ')'<CR>", {silent = true} },

  -- Windows
  { "n", "<Space>D",  "<C-w>c" },                     -- Close window
  { "n", "<C-c>", "<C-w>c" },                         -- Close window

  -- Window selection
  { "n", "<C-w>h",    sel("h", "l"), sel_opts },      -- Select left
  { "n", "<C-w>j",    sel("j", "k"), sel_opts },      -- Select down
  { "n", "<C-w>k",    sel("k", "j"), sel_opts },      -- Select up
  { "n", "<C-w>l",    sel("l", "h"), sel_opts },      -- Select right

  { "n", "<C-left>",  sel("h", "l"), sel_opts },      -- Select left
  { "n", "<C-down>",  sel("j", "k"), sel_opts },      -- Select down
  { "n", "<C-up>",    sel("k", "j"), sel_opts },      -- Select up
  { "n", "<C-right>", sel("l", "h"), sel_opts },      -- Select right

  { "n", "<C-h>",     sel("h", "l"), sel_opts },      -- Select left
  { "n", "<C-j>",     sel("j", "k"), sel_opts },      -- Select down
  { "n", "<C-k>",     sel("k", "j"), sel_opts },      -- Select up
  { "n", "<C-l>",     sel("l", "h"), sel_opts },      -- Select right

  { "i", "<C-h>",     sel("h", "l"), sel_opts },      -- Select left
  { "i", "<C-j>",     sel("j", "k"), sel_opts },      -- Select down
  { "i", "<C-k>",     sel("k", "j"), sel_opts },      -- Select up
  { "i", "<C-l>",     sel("l", "h"), sel_opts },      -- Select right
}

for _, mapping in ipairs(mappings) do
  if mapping.cond ~= false then
    vim.keymap.set(unpack(mapping))
  end
end

-- High real-estate, but unused: <Del>, <Ins>
