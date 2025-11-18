local cmp = require("cmp")
local luasnip = require("luasnip")
local defaults = require("cmp.config.default")()
local auto_select = true

vim.api.nvim_set_hl(0, "CmpGhostText", { link = "Comment", default = true })

-- Minimal icons for completion kinds
local icons = {
  Text = "",
  Method = "ƒ",
  Function = "",
  Constructor = "",
  Field = "ﰠ",
  Variable = "",
  Class = "",
  Interface = "ﰮ",
  Module = "",
  Property = "",
  Unit = "",
  Value = "",
  Enum = "了",
  Keyword = "",
  Snippet = "﬌",
  Color = "",
  File = "",
  Reference = "",
  Folder = "",
  EnumMember = "",
  Constant = "",
  Struct = "",
  Event = "",
  Operator = "ﬦ",
  TypeParameter = ""
}

return {
  auto_brackets = {},
  completion = {
    completeopt = "menu,menuone,noinsert" .. (auto_select and "" or ",noselect"),
  },
  preselect = auto_select and cmp.PreselectMode.Item or cmp.PreselectMode.None,
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)  -- This enables snippet expansion
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
    ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = auto_select }),
    ["<C-y>"] = cmp.mapping.confirm({ select = true }),
    ["<S-CR>"] = cmp.mapping.confirm({ behavior = cmp.ConfirmBehavior.Replace }),
    ["<C-CR>"] = function(fallback)
      cmp.abort()
      fallback()
    end,
    ["<Tab>"] = cmp.mapping(function(fallback)
      if luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  sources = cmp.config.sources({
    { name = "lazydev" },
    { name = "nvim_lsp" },
    { name = "luasnip" },   -- <-- add luasnip source here
    { name = "path" },
  }, {
    { name = "buffer" },
  }),
  formatting = {
    format = function(entry, item)
      if icons[item.kind] then
        item.kind = icons[item.kind] .. " " .. item.kind
      end

      local widths = {
        abbr = vim.g.cmp_widths and vim.g.cmp_widths.abbr or 40,
        menu = vim.g.cmp_widths and vim.g.cmp_widths.menu or 30,
      }

      for key, width in pairs(widths) do
        if item[key] and vim.fn.strdisplaywidth(item[key]) > width then
          item[key] = vim.fn.strcharpart(item[key], 0, width - 1) .. "…"
        end
      end

      return item
    end,
  },
  experimental = {
    ghost_text = vim.g.ai_cmp and {
      hl_group = "CmpGhostText",
    } or false,
  },
  sorting = defaults.sorting,
}

