require("utils.lazyload").on_vim_enter(function()
  vim.pack.add({
    { src = "https://github.com/celeste3z/celeste_comment.nvim", version = vim.version.range("*") },
  })
  require("celeste_comment").setup({
    cms_confs = {
      ["rhai"] = { "// %s" },
      ["systemd"] = { "# %s" },
      ["typescriptreact"] = { "// %s", "{/* %s */}" },
    },
    mappings = {
      -- Line comment by motion (n)
      line_toggle = "",
      -- Line comment current line (n)
      line_toggle_cur = "gcc",
      -- Line comment visual selection (x)
      line_toggle_visual = "gc",
      -- Insert mode line toggle (i), example `{"<M-/>", "<M-_>"}`
      line_toggle_insert = "",

      -- Block comment by motion (n, x)
      block_toggle = "gb",
      -- Block comment current line (n)
      block_toggle_cur = "gbc",
      -- Block comment visual selection (x)
      block_toggle_visual = "gb",

      -- All textobjects below works without treesitter
      -- Linewise textobject outer (o)
      line_textobject = "gc",
      -- Blockwise textobject outer (o)
      block_textobject = "gb",
      -- Auto textobject outer (o, x), example 'ac'
      auto_textobject = "",
      -- Auto textobject inner (o, x), example 'ic'
      auto_textobject_inner = "",

      -- Auto uncomment (n), example `gcu`
      uncomment_auto = "",

      -- Insert comment below (n), example `gco`
      line_add_below = "",
      -- Insert comment above (n), example `gcO`
      line_add_above = "",
      -- Insert comment at end of line (n), example `gcA`
      line_add_eol = "gcA",

      -- Invert comment per line (n, x), example `gcI`
      line_invert = "",
      -- Force add line comment (n, x), example `gCC`
      line_force_add = "",
      -- Force remove line comment (n, x), example `gCU`
      line_force_remove = "",

      -- Paste before/after and force add line/block comment (n)
      -- Line paste is always linewise, and block paste follows the register type
      -- e.g. `gcP` / `gcp` / `gbP` / `gbp`
      line_paste_before = "",
      line_paste_after = "",
      block_paste_before = "",
      block_paste_after = "",
    },
  })
end)
