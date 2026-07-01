-----------------------------------------------------------
-- Treesitter configuration file
----------------------------------------------------------

-- Plugin: nvim-treesitter
-- URL: https://github.com/nvim-treesitter/nvim-treesitter

local status_ok, nvim_treesitter = pcall(require, 'nvim-treesitter')
if not status_ok then
  return
end

vim.treesitter.query.set('vim', 'highlights', '')

-- See: `:TSInstall` and `:TSLog` commands
local ensureInstalled = {
  'angular', 'awk', 'bash', 'c', 'c_sharp', 'cmake', 'cpp', 'css', 'csv',
  'go', 'haskell', 'html', 'http', 'java', 'javascript', 'json', 'lua',
  'luadoc', 'make', 'markdown', 'markdown_inline', 'nix', 'perl', 'python',
  'ruby','rust', 'sql', 'toml', 'typescript', 'yaml'
}

-- Install missing parsers and update installed ones when their shipped queries
-- change, so startup stays compatible across Neovim and nvim-treesitter
-- upgrades. Building parsers requires the tree-sitter CLI.
if vim.fn.executable('tree-sitter') == 1 then
  nvim_treesitter.install(ensureInstalled)
  nvim_treesitter.update(ensureInstalled)
else
  vim.notify('nvim-treesitter: tree-sitter CLI not found, parsers not installed or updated',
    vim.log.levels.WARN)
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitterStart', { clear = true }),
  callback = function(args)
    if args.match == 'vim' then
      return
    end

    -- Enable treesitter highlighting and indentation if a parser is available
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
