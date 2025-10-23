
-- [[
--
--  djnn's nvim config
--
--  https://djnn.sh
--
-- ]]


-- SET ASDF PROVIDERS FIRST
-- vim.g['python3_host_prog'] = '~/.asdf/shims/python3'
-- vim.g['node_host_prog'] = '~/.asdf/shims/node'


require('plugins')
require('opts')
require('maps')
require('commands')
require('lsp')
require('themes')

-- [[
--
--  PLUGINS
--
-- ]]


-- tree sitter config
require'nvim-treesitter.configs'.setup {
    -- A list of parser names, or "all" (the listed parsers MUST always be installed)
    ensure_installed = 'all',

    -- Install parsers synchronously (only applied to `ensure_installed`)
    sync_install = false,

    -- Automatically install missing parsers when entering buffer
    auto_install = true,

    -- List of parsers to ignore installing (or "all")
    ignore_install = { },

    highlight = {
        enable = true,
        disable = { "glsl" },
    },

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    additional_vim_regex_highlighting = false,
}


local cmp = require('cmp')

cmp.setup {
    expand = function(args)
        require('luasnip').lsp_expand(args.body)
      end,
    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }),
    }),
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },
      { name = 'luasnip' },
    }, {
        { name = 'buffer' },
    })
}


-- [[
--
-- AUTORUNS
--
-- ]]

-- Fix out-of-sync Syntax Highlight (at a performance cost)
vim.cmd [[autocmd BufEnter *.{js,jsx,ts,tsx} :syntax sync fromstart]]
vim.cmd [[autocmd BufLeave *.{js,jsx,ts,tsx} :syntax sync clear]]


-- Highlights comment in json files
vim.cmd [[autocmd FileType json syntax match Comment +\/\/.\+$+]]

-- Disables automatic commenting on newline
vim.cmd [[autocmd FileType * setlocal formatoptions-=c formatoptions-=r formatoptions-=o]]

-- Automatically deletes all trailing whitespace on save
vim.cmd [[autocmd BufWritePre * %s/\s\+$//e]]

-- Sets visual mode display color
vim.cmd [[autocmd FileType * :hi Visual ctermbg=DarkGrey ctermfg=LightGrey]]

