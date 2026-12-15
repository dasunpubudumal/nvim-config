# nvim config

My personal Neovim configuration. It started from
[kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), then was converted
from `vim.pack` to [lazy.nvim](https://github.com/folke/lazy.nvim) and split into
one file per plugin.

Requires **Neovim 0.12+**.

## Layout

```
~/.config/nvim/
├── init.lua                 loads the modules below, in order
├── lazy-lock.json           pinned plugin versions (commit this)
└── lua/
    ├── config/
    │   ├── options.lua      leader keys and editor options (must load before plugins)
    │   ├── keymaps.lua      basic keymaps and diagnostic config
    │   ├── autocmds.lua     basic autocommands (highlight on yank)
    │   └── lazy.lua         installs lazy.nvim and loads every plugin
    ├── plugins/             one file per plugin, each returning a lazy.nvim spec
    └── kickstart/
        ├── health.lua       `:checkhealth kickstart`
        └── plugins/         optional kickstart examples, enabled in lua/config/lazy.lua
```

## Requirements

- `git`, `make`, `unzip` and a C compiler (for telescope-fzf-native, LuaSnip and treesitter)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (Telescope `find_files` and live grep)
- [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md) (to build parsers)
- A [Nerd Font](https://www.nerdfonts.com/) (`vim.g.have_nerd_font = true` in `lua/config/options.lua`)
- [lazygit](https://github.com/jesseduffield/lazygit) (for `<leader>gg`)
- Language tooling: `go` for gopls, `npm`/`node` for pyright. Mason installs the servers themselves.

On macOS:

```sh
brew install neovim git ripgrep tree-sitter-cli lazygit
brew install --cask font-jetbrains-mono-nerd-font
```

## Install

```sh
git clone <your-repo-url> ~/.config/nvim
nvim
```

On first start lazy.nvim installs itself and every plugin, Mason installs the
language servers, and treesitter downloads its parsers. Run `:checkhealth` if
something looks wrong.

To try it without replacing an existing config, clone it under another name and
pick it with `NVIM_APPNAME`:

```sh
git clone <your-repo-url> ~/.config/nvim-kickstart
NVIM_APPNAME=nvim-kickstart nvim
```

## Plugins

| File | Plugin(s) | What it does |
| --- | --- | --- |
| `colorscheme.lua` | rose-pine (active, transparent), tokyonight (installed, not loaded) | Colorscheme |
| `mini.lua` | mini.nvim | Icons, statusline, `mini.ai` text objects, `mini.surround` |
| `which-key.lua` | which-key.nvim | Pops up pending keymaps |
| `gitsigns.lua` | gitsigns.nvim | Git signs in the gutter, hunk actions |
| `lazygit.lua` | lazygit.nvim | lazygit in a floating window (loads on first use) |
| `diffbandit.lua` | diffbandit.nvim | Diff viewer, merge resolver and git UI (status, log, branches, stashes, rebase). Loads on first use; `build` fetches the optional native core |
| `oil.lua` | oil.nvim | Edit directories like buffers. Hides gitignored files and untracked dotfiles |
| `telescope.lua` | telescope.nvim, telescope-fzf-native | Fuzzy finder |
| `lsp.lua` | nvim-lspconfig, mason, mason-lspconfig, mason-tool-installer, fidget | Language servers: `gopls`, `pyright`, `lua_ls`, `stylua` |
| `conform.lua` | conform.nvim | Formatting. Formats on save for Lua, Python (ruff) and JSON |
| `blink-cmp.lua` | blink.cmp | Autocompletion |
| `luasnip.lua` | LuaSnip | Snippet engine used by blink.cmp |
| `treesitter.lua` | nvim-treesitter (`main` branch) | Highlighting and indentation. Missing parsers install automatically when you open a file |
| `todo-comments.lua` | todo-comments.nvim | Highlights `TODO`, `NOTE`, `FIX`… in comments |
| `guess-indent.lua` | guess-indent.nvim | Detects indentation per file |
| `kickstart/plugins/autopairs.lua` | nvim-autopairs | Auto-closes brackets and quotes |

Optional kickstart examples, off by default. Enable them by uncommenting their
line in `lua/config/lazy.lua`: `debug` (nvim-dap for Go), `indent_line`, `lint`
(nvim-lint) and `neo-tree`.

## Keymaps

Leader is `<Space>`. Press it and wait to see everything in which-key.

| Keys | Action |
| --- | --- |
| `<leader>ff` | Find files (includes hidden files, skips `.git`) |
| `<leader>fg` / `<leader>/` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fh` | Search help |
| `<Tab>` (Telescope normal mode) | Jump between the prompt and the preview |
| `-` | Open the parent directory in oil |
| `<leader>gg` | LazyGit |
| `<leader>j…` | DiffBandit: see [DiffBandit keymaps](#diffbandit-keymaps) |
| `<leader>f` | Format buffer |
| `<leader>q` | Diagnostics to the location list |
| `[d` / `]d` | Previous / next diagnostic (opens a float) |
| `]c` / `[c` | Next / previous git hunk |
| `<leader>h…` | Git hunk actions: `s`tage, `r`eset, `p`review, `b`lame, `d`iff… |
| `<leader>tb` / `<leader>tw` | Toggle line blame / word diff |
| `gd` | LSP go to definition (`<C-t>` or `<C-o>` to jump back) |
| `grn` / `gra` / `grD` | LSP rename / code action / declaration |
| `grr` / `gri` / `grt` / `gO` | LSP references / implementation / type definition / document symbols (Neovim built-ins) |
| `<C-h/j/k/l>` | Move between windows |
| `<Esc><Esc>` | Leave terminal mode |
| `<C-y>` | Accept completion (blink.cmp `default` preset) |

### DiffBandit keymaps

All under `<leader>j`. Lowercase keys are the everyday ones; uppercase are their
less common neighbours. `jd`, `jb` and `jf` open the command line for you to type
the two paths or buffer numbers; the rest run straight away.

| Keys | Command | Action |
| --- | --- | --- |
| `<leader>jd` | `:DiffBandit` | Diff two files |
| `<leader>jb` | `:DiffBanditBuffers` | Diff two buffers |
| `<leader>jf` | `:DiffBanditFolderDiff` | Diff two folders |
| `<leader>jp` | `:DiffBanditFromDiff` | Open a diff/patch |
| `<leader>jO` | `:DiffBanditOrig` | Diff against the original |
| `<leader>jg` | `:DiffBanditGit` | Git changes |
| `<leader>jc` | `:DiffBanditGitCurrent` | Git changes, current file |
| `<leader>jC` | `:DiffBanditCommitPanel` | Commit panel |
| `<leader>jm` | `:DiffBanditGitMenu` | Git menu |
| `<leader>jl` | `:DiffBanditGitLog` | Git log |
| `<leader>jB` | `:DiffBanditGitBranches` | Branches |
| `<leader>js` | `:DiffBanditGitStashes` | Stashes |
| `<leader>jr` | `:DiffBanditGitRebase` | Interactive rebase planner |
| `<leader>jR` | `:DiffBanditGitReflog` | Reflog |
| `<leader>jJ` | `:DiffBanditJjOps` | jj operation log |
| `<leader>jv` | `:DiffBanditGitCommit` | View a commit |
| `<leader>jx` | `:DiffBanditGitCompare` | Compare two refs |
| `<leader>jo` | `:DiffBanditGitCheckout` | Checkout a branch |
| `<leader>jM` | `:DiffBanditMerge` | Merge conflict resolver |
| `<leader>jL` | `:DiffBanditLaunch` | Launch |
| `<leader>jq` | `:DiffBanditClose` | Close the DiffBandit view |
| `<leader>jI` | `:DiffBanditInstallNative` | Install the native core |
| `<leader>jN` | `:DiffBanditNativeStatus` | Native core status |

## Common tasks

**Add a plugin.** Create a file in `lua/plugins/` that returns a spec. It is
picked up automatically:

```lua
-- lua/plugins/example.lua
return {
  'owner/repo',
  opts = {}, -- passed to require('repo').setup(opts)
}
```

Anything that calls `require('<plugin>')` must go inside `config = function() … end`
(or `opts`), never at the top of the file. lazy.nvim reads these files before it
loads any plugin, so a top-level `require` fails with `module '…' not found`.

To turn a plugin off without deleting its file, add `enabled = false`.

**Add a language server.** Add it to the `servers` table in `lua/plugins/lsp.lua`.
Mason installs it on the next start.

**Format on save for another filetype.** Add it to `enabled_filetypes` in
`lua/plugins/conform.lua`, and to `formatters_by_ft` if it needs an external formatter.

**Update plugins.** Run `:Lazy update`, then commit `lazy-lock.json`. Run `:Lazy`
to see plugin status, and `:Mason` for language servers and tools.

## Documentation

- `:help lazy.nvim.txt`: plugin specs, lazy-loading, `:Lazy` commands
- `:help <plugin>`, for example `:help oil`, `:help telescope.builtin`, `:help MiniStatusline`
- `:help 'statusline'`: the `%l`, `%L`, `%v`… codes used in `lua/plugins/mini.lua`
- `<leader>fh`: fuzzy search all help tags
- [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim): the original, heavily commented config this one grew from

## Switching back to the old LazyVim config

The previous LazyVim-based config is kept on this machine under the app name
`nvim-lazyvim`:

| What | Path |
| --- | --- |
| Config | `~/.config/nvim-lazyvim` |
| Plugins, Mason tools | `~/.local/share/nvim-lazyvim` |
| State (undo, shada) | `~/.local/state/nvim-lazyvim` |
| Cache | `~/.cache/nvim-lazyvim` |

Run it alongside this config:

```sh
NVIM_APPNAME=nvim-lazyvim nvim
```

Make it the default again (close all Neovim instances first):

```sh
# set this config aside
mv ~/.config/nvim       ~/.config/nvim-kickstart
mv ~/.local/share/nvim  ~/.local/share/nvim-kickstart
mv ~/.local/state/nvim  ~/.local/state/nvim-kickstart
mv ~/.cache/nvim        ~/.cache/nvim-kickstart

# restore LazyVim
mv ~/.config/nvim-lazyvim       ~/.config/nvim
mv ~/.local/share/nvim-lazyvim  ~/.local/share/nvim
mv ~/.local/state/nvim-lazyvim  ~/.local/state/nvim
mv ~/.cache/nvim-lazyvim        ~/.cache/nvim
```

After that, this config still runs with `NVIM_APPNAME=nvim-kickstart nvim`.

## License

MIT, inherited from kickstart.nvim. See [LICENSE.md](LICENSE.md).
