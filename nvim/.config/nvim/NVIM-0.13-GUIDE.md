# Neovim 0.13: what changed for you

Source: `:help news` (bundled with 0.13.0). Every `:help` tag below works inside nvim.

## 1. Config changes already made

| File | Change | Why |
|---|---|---|
| `lua/config/diagnostics.lua` | Removed your `[d` / `]d` overrides. Added `jump = { on_jump = ... }` to `vim.diagnostic.config`. Dropped `float = true` from `[e` / `]e`. | `float` in `vim.diagnostic.jump()` is deprecated and gets removed in 0.14. It printed a warning on every jump. The built-in `[d` / `]d` now open the float through `on_jump`, and they accept a count (`3]d`). |
| `lua/config/autocommands.lua` | `vim.hl.on_yank()` became `vim.hl.hl_op()` | `on_yank` is deprecated. Same behavior. |
| `lua/lspConfig/init.lua`, `lua/plugins/mini-files.lua` | `buffer = buf` became `buf = buf` in `nvim_create_autocmd` calls | The autocmd key was renamed. The old name still works for now. `vim.keymap.set`'s `buffer` option has not changed. |

Plugin-side warning, nothing to fix in your config: LuaSnip calls `vim.F.if_nil`, which is deprecated (removal in 0.15). Run `:Lazy update`. If `:checkhealth vim.deprecated` still lists LuaSnip afterwards, it is harmless until 0.15.

## 2. Things that behave differently now

**`<C-l>` clashes with multicursor.** In 0.13, `CTRL-L` clears multicursors. You map `<C-l>` to `:wincmd l`, so it can't do that in your config. If you start using multicursor, add a key to clear them:

```lua
vim.keymap.set('n', '<leader>mc', function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace('nvim.multicursor'), 0, -1)
end, { desc = 'Clear multicursors' })
```

**`Q` no longer replays your last macro.** It adds a cursor now. Use `@@` for the old behavior.

**`autoread` updates in real time.** File watchers pick up outside changes immediately. Your `<leader>sy` (`:checktime`) mapping is now mostly redundant, but it does no harm.

**Undo puts the cursor back where it was** before the change, instead of jumping to the start of the changed text.

**`.` after an insert replays the whole insert**, including arrow-key moves inside it. Your arrow keys are mapped only in Normal mode, so nothing else in your setup changes.

**`:restart` (and the new `ZR`) keep your session**: windows and buffers come back. `:restart!` gives the old clean restart.

**Opening a directory** (`nvim .`, `:e some/dir`) shows a built-in listing (`filetype=directory`) even though netrw is disabled. mini.files on `-` / `_` still works as before.

**Statusline grouping rules changed** (`%=` and `%<` inside groups). lualine builds its own string, so you probably won't notice. If the statusline looks misaligned, this change is the likely cause.

**Float borders** now take the background of the float's own `Normal` highlight. Catppuccin floats (hover, diagnostics) may look slightly different.

**Logs moved** to `~/.local/state/nvim/logs/`. The old `nvim.log` and `lsp.log` directly in `~/.local/state/nvim/` are stale and safe to delete.

**Ex mode** is now `1q:` or `:exmode`. `gQ` restores multicursors instead.

## 3. New things worth trying

### Multiple cursors (`:help multicursor`)

| Key | Does |
|---|---|
| `Q` | Toggle a cursor where you are |
| `<C-LeftMouse>` | Toggle a cursor at the click (your `mouse=nv` allows it) |
| `{Visual}Q` | One cursor per selected line |
| `zq*` | A cursor on every match of the word under the cursor |
| `zqw` | A cursor on every word to the end of the buffer |
| `vipzqw` | A cursor on every word in the paragraph |
| `q=` | Toggle "follow" mode: motions move every cursor |
| `gQ` | Bring back the last set of cursors |

Walkthrough: put the cursor on a variable name, press `zq*`, then `gv` to select the match at each cursor, then `c` and type the new name. Every match changes at once. Press `u` once to undo all of them.

### Whole-buffer and line text objects

`al` is the whole buffer and `il` is the current line without surrounding whitespace. `yal`, `dal`, and `cal` do what your `<leader>ya`, `<leader>da`, and `<leader>ca` do. Keep whichever you prefer.

### Treesitter selection

In Visual mode, `]N` / `[N` grow the selection to the next/previous sibling node, for example the next argument or the next statement.

### Smaller additions

- `:Inspect` accepts a range: select lines and run it to see every highlight group on them.
- `:uptime`, and `:log` to open log files.
- `:marks` gained tab completion.
- `:bcd <dir>` sets a working directory for one buffer.
- `:connect ssh://host` attaches to nvim on a remote machine. `:detach!` keeps nvim running if your terminal or SSH connection dies.
- `gf` follows `file://` URIs.
- `z=` (spell suggest) and `:browse oldfiles` now use `vim.ui.select`, so they open in telescope-ui-select.
- The `q:` command-line window is a normal window now. You can switch windows while it's open, and `inccommand` previews work there.
- `'scrolloffpad'` lets `zz` centre the cursor near the end of the file. It pairs well with your `<C-d>zz` / `nzzzv` maps.
- `'shortmess'` flag `u` hides the "1 change; before #3" undo messages.
- `'winpinned'` stops a window from closing unless you close it directly.
- `:sort` is up to 10x faster and `:global` up to 20x faster on big files.
- Treesitter highlighting is 50 to 100% faster on files with many injected languages (markdown with code blocks, HTML with JS).

### Built-in plugin manager

`vim.pack` gained `:packupdate` and `:packdel`. lazy.nvim works fine, so this is only worth a look if you ever want to drop it.

### UI2

Your `require('vim._core.ui2').enable()` still works. It is still experimental. The new `'messagesopt'` items `pager` and `timeout` control the message pager key and how long messages stay on screen.
