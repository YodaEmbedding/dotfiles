return {
  "petertriho/nvim-scrollbar",

  opts = {
    providers = {
      gitsigns = true,
    },

    marks = {
      Mark = { highlight = "DiagnosticVirtualTextInfo" },
      Info = false,
      Hint = false,
      Misc = false,
    },

    scrollbar = {
      thumb = {
        highlight = { bg = "#6C5571" },
      },
    },
  },
}
