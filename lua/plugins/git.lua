return {
  {
    -- git blame plugin
    "f-person/git-blame.nvim",
    branch = "main",
    -- dir = "~/git-blame.nvim",
    -- load the plugin at startup
    event = "VeryLazy",
    -- Because of the keys part, you will be lazy loading this plugin.
    -- The plugin wil only load once one of the keys is used.
    -- If you want to load the plugin at startup, add something like event = "VeryLazy",
    -- or lazy = false. One of both options will work.
    opts = {
      enabled = true,
      message_template = "   <author> • <date> • <summary> • <<sha>>",
      date_format = "%r",
      virtual_text_column = 1,
      schedule_event = "CursorHold",
      clear_event = "CursorHoldI",
      delay = 150,
      -- highlight_group = "Question",
    },
    keys = {
      {
        "<leader>gtu",
        "<cmd>GitBlameToggle<cr>",
        desc = "toggle git blame",
      },
      {
        "<leader>gte",
        "<cmd>GitBlameEnable<cr>",
        desc = "enable git blame",
      },
      {
        "<leader>gtd",
        "<cmd>GitBlameDisable<cr>",
        desc = "disable git blame",
      },
      {
        "<leader>gth",
        "<cmd>GitBlameCopySHA<cr>",
        desc = "copy line commit SHA",
      },
      {
        "<leader>gtl",
        "<cmd>GitBlameCopyCommitURL<cr>",
        desc = "copy line commit URL",
      },
      {
        "<leader>gto",
        "<cmd>GitBlameOpenCommitURL<cr>",
        desc = "opens commit in default browser",
      },
      {
        "<leader>gtc",
        "<cmd>GitBlameCopyFileURL<cr>",
        desc = "copy file url to clipboard",
      },
    },
  },
  {
    "folke/which-key.nvim",
    -- default show git blame when open git files
    opts = {
      spec = {
        { "<leader>gt", group = "git blame+" },
        { "<leader>gd", group = "git diff+" },
      },
    },
  },
  {
    "akinsho/git-conflict.nvim",
    version = "*",
    config = true,
  },
  {
    "sindrets/diffview.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    keys = {
      {
        "<leader>gdo",
        "<cmd>DiffviewOpen<cr>",
        desc = "Diffview: open",
      },
      {
        "<leader>gdm",
        "<cmd>DiffviewOpen origin/main<cr>",
        desc = "Diffview: origin/main",
      },
      -- {
      --   "<leader>gdb",
      --   "<cmd>DiffviewOpen origin/HEAD...HEAD --imply-local<cr>",
      --   desc = "Diffview: base branch",
      -- },
      {
        "<leader>gdf",
        "<cmd>DiffviewFileHistory --range=origin/HEAD...HEAD --right-only --no-merges<cr>",
        desc = "Diffview: compare individual commits",
      },
      -- {
      --   "<leader>gdc",
      --   "<cmd>DiffviewClose<cr>",
      --   desc = "Diffview: close",
      -- },
    },
    config = function(_, opts)
      require("diffview").setup(opts)

      local function set_diff_highlights()
        local is_dark = vim.o.background == "dark"

        if is_dark then
          vim.api.nvim_set_hl(0, "DiffAdd", { fg = "none", bg = "#2e4b2e", bold = true })
          vim.api.nvim_set_hl(0, "DiffDelete", { fg = "none", bg = "#4c1e15", bold = true })
          vim.api.nvim_set_hl(0, "DiffChange", { fg = "none", bg = "#45565c", bold = true })
          vim.api.nvim_set_hl(0, "DiffText", { fg = "none", bg = "#996d74", bold = true })
        else
          vim.api.nvim_set_hl(0, "DiffAdd", { fg = "none", bg = "palegreen", bold = true })
          vim.api.nvim_set_hl(0, "DiffDelete", { fg = "none", bg = "tomato", bold = true })
          vim.api.nvim_set_hl(0, "DiffChange", { fg = "none", bg = "lightblue", bold = true })
          vim.api.nvim_set_hl(0, "DiffText", { fg = "none", bg = "lightpink", bold = true })
        end
      end

      set_diff_highlights()

      vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("DiffColors", { clear = true }),
        callback = set_diff_highlights,
      })
    end,
  },
  {
    "NeogitOrg/neogit",
    enabled = false,
    dependencies = {
      "nvim-lua/plenary.nvim", -- required
      "sindrets/diffview.nvim", -- optional - Diff integration

      -- Only one of these is needed.
      -- "nvim-telescope/telescope.nvim", -- optional
      -- "ibhagwan/fzf-lua", -- optional
      -- "echasnovski/mini.pick", -- optional
      "folke/snacks.nvim", -- optional
    },
    config = true,
    opts = {
      mappings = {
        commit_editor = {
          ["<c-s><c-s>"] = "Submit",
          ["<c-s><c-k>"] = "Abort",
        },
        commit_editor_I = {
          ["<c-s><c-s>"] = "Submit",
          ["<c-s><c-k>"] = "Abort",
        },
        rebase_editor = {
          ["<c-s><c-s>"] = "Submit",
          ["<c-s><c-k>"] = "Abort",
        },
        rebase_editor_I = {
          ["<c-s><c-s>"] = "Submit",
          ["<c-s><c-k>"] = "Abort",
        },
      },
    },
    keys = {
      {
        "<leader>gn",
        "<cmd>Neogit<cr>",
        desc = "open neogit",
      },
    },
  },
  {
    {
      "FabijanZulj/blame.nvim",
      -- lazy = false,
      cmd = "BlameToggle",
      -- From: https://github.com/FabijanZulj/blame.nvim?tab=readme-ov-file#configuration
      opts = {
        merge_consecutive = false,
      },
      keys = {
        {
          "<leader>gtt",
          "<cmd>BlameToggle<cr>",
          desc = "Toggle: Blame",
        },
      },
    },
  },
  {
    "esmuellert/codediff.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    keys = {
      {
        "<leader>gdb",
        "<cmd>CodeDiff main...<cr>",
        desc = "CodeDiff: base branch",
      },
      {
        "<leader>gdc",
        "<cmd>CodeDiff close<cr>",
        desc = "CodeDiff: close",
      },
    },
  },
  {
    "georgeguimaraes/review.nvim",
    version = "*",
    dependencies = {
      "esmuellert/codediff.nvim",
      "MunifTanjim/nui.nvim",
    },
    event = "VeryLazy",
    keys = {
      { "<leader>rr", "<cmd>Review<cr>", desc = "Review working tree" },
      { "<leader>rc", "<cmd>Review commits<cr>", desc = "Review commits" },
      { "<leader>rb", "<cmd>Review branch<cr>", desc = "Review branch" },
      { "<leader>rn", ":Review note<cr>", mode = { "n", "v" }, desc = "Review: note here" },
      { "<leader>re", "<cmd>Review edit<cr>", desc = "Review: edit comment" },
      { "<leader>rd", "<cmd>Review delete<cr>", desc = "Review: delete comment" },
      { "<leader>rx", "<cmd>Review export<cr>", desc = "Review: export" },
    },
    opts = {},
  },
}
