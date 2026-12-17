local cmp = require("cmp")

local function has_words_before()
  local line, col = unpack(vim.api.nvim_win_get_cursor(0))

  if col == 0 then
    return false
  end

  local current_line =
    vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1]

  return current_line:sub(col, col):match("%s") == nil
end

local function accept_copilot()
  if vim.fn.exists("*copilot#Accept") == 0 then
    return false
  end

  local suggestion = vim.fn["copilot#Accept"]("")

  if suggestion == "" then
    return false
  end

  vim.api.nvim_feedkeys(
    suggestion,
    "i",
    true
  )

  return true
end

local function ultisnips_can_jump_forward()
  return vim.fn.exists("*UltiSnips#CanJumpForwards") == 1
    and vim.fn["UltiSnips#CanJumpForwards"]() == 1
end

local function ultisnips_can_jump_backward()
  return vim.fn.exists("*UltiSnips#CanJumpBackwards") == 1
    and vim.fn["UltiSnips#CanJumpBackwards"]() == 1
end

local function ultisnips_jump_forward()
  vim.api.nvim_feedkeys(
    vim.api.nvim_replace_termcodes(
      "<Plug>(ultisnips_jump_forward)",
      true,
      false,
      true
    ),
    "",
    false
  )
end

local function ultisnips_jump_backward()
  vim.api.nvim_feedkeys(
    vim.api.nvim_replace_termcodes(
      "<Plug>(ultisnips_jump_backward)",
      true,
      false,
      true
    ),
    "",
    false
  )
end

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn["UltiSnips#Anon"](args.body)
    end,
  },

  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),

    ["<C-e>"] = cmp.mapping.abort(),

    ["<CR>"] = cmp.mapping.confirm({
      select = false,
    }),

    ["<Tab>"] = cmp.mapping(function(fallback)
      if accept_copilot() then
        return
      end

      if cmp.visible() then
        cmp.select_next_item()
        return
      end

      if ultisnips_can_jump_forward() then
        ultisnips_jump_forward()
        return
      end

      if has_words_before() then
        cmp.complete()
        return
      end

      fallback()
    end, {
      "i",
      "s",
    }),

    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
        return
      end

      if ultisnips_can_jump_backward() then
        ultisnips_jump_backward()
        return
      end

      fallback()
    end, {
      "i",
      "s",
    }),
  }),

  sources = cmp.config.sources({
    {
      name = "nvim_lsp",
    },
    {
      name = "ultisnips",
    },
    {
      name = "path",
    },
  }, {
    {
      name = "buffer",
      keyword_length = 3,
    },
  }),

  completion = {
    completeopt = "menu,menuone,noselect",
  },

  experimental = {
    ghost_text = false,
  },
})
