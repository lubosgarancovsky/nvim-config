# Neovim config

Personal Neovim configuration: lazy.nvim, Mason, native LSP, Blink completion,
Tree-sitter, Snacks UI, Git tools and optional local AI completion.

**Leader key: `Space`.** Press `Space` and wait to see keymap hints (which-key).

## Requirements

| Tool                    | Why                                                                   |
| ----------------------- | --------------------------------------------------------------------- |
| Neovim 0.12+            | Distro packages can lag; install Neovim with mise (below).            |
| tree-sitter-cli 0.26.1+ | Compiles Tree-sitter parsers.                                         |
| git, curl, tar, unzip   | Plugin bootstrap, Mason downloads, AI health check.                   |
| C compiler + make       | Builds Tree-sitter parsers.                                           |
| Node.js + npm           | Mason installs JS-based servers (ts_ls, ESLint, Tailwind, prettierd). |
| Go                      | Go projects, neotest-golang.                                          |
| Python 3                | Python projects, neotest-python, ruff.                                |
| ripgrep (`rg`)          | Grep-based pickers. Required.                                         |
| fd                      | Optional picker source.                                               |
| lazygit                 | `<leader>gg`.                                                         |
| gh                      | GitHub issue pickers (`<leader>gi`, needs `gh auth login`).           |
| ec                      | Conflict resolver (`<leader>gc`).                                     |
| Nerd Font               | Icons. Without it, the UI shows placeholder glyphs.                   |
| Clipboard provider      | `wl-clipboard` (Wayland) or `xclip` (X11). macOS has one built in.    |

Language servers and formatters are installed automatically by Mason on first
launch. Project test runners (Vitest, Jest, pytest, CTest) belong to your
projects, not to this config. There is no DAP debugger.

## Install

Assumes **mise** is installed (`curl https://mise.run | sh` if not).

### 1. System packages

macOS — Xcode Command Line Tools provide git, clang and make:

```sh
xcode-select --install
```

Fedora:

```sh
sudo dnf install git gcc gcc-c++ make curl tar unzip wl-clipboard
```

Use `xclip` instead of `wl-clipboard` on X11.

### 2. Tools via mise

```sh
mise use -g aqua:neovim/neovim tree-sitter ripgrep fd lazygit gh node go python
```

The `ec` conflict resolver is not on the default mise backends. Add it to
`~/.config/mise/config.toml`:

```toml
"github:chojs23/ec" = { version = "latest", bin = "ec" }
```

then run `mise install`. On macOS, `brew install ec` also works.

### 3. Nerd Font

Install a Nerd Font (JetBrainsMono, MesloLGS, ...) from
[nerdfonts.com](https://www.nerdfonts.com/font-downloads) and set it as your
terminal font.

### 4. First launch

```sh
git clone https://github.com/lubosgarancovsky/nvim-config.git ~/.config/nvim
nvim
```

lazy.nvim, Mason and Tree-sitter install themselves on first run. Wait for it
and check `:Lazy`, `:Mason` and `:messages`. Parser installation is
asynchronous; reopen a file if highlighting did not start.

Optional:

```sh
gh auth login                      # GitHub issue pickers
export LLAMA_API_KEY=***          # enables AI completion (see below)
```

## Configuration you should know about

There is no local override file. Machine-specific values live in these files:

| File                     | What to edit                                                                                                   |
| ------------------------ | -------------------------------------------------------------------------------------------------------------- |
| `lua/plugins/snacks.lua` | `excluded` / `included` control which files the picker and explorer show. `header` is the dashboard ASCII art. |
| `lua/utils/llama.lua`    | AI setup: `M.server` (llama.cpp URL) and `M.default_model`.                                                    |
| `lua/plugins/lsp.lua`    | `ensure_installed` lists every LSP server and formatter Mason installs; per-server settings below it.          |
| `lua/plugins/code.lua`   | `formatters_by_ft` maps filetypes to formatters.                                                               |
| `lua/config/options.lua` | Editor options.                                                                                                |
| `lua/config/keymaps.lua` | Global keymaps.                                                                                                |

Note: `included` in `snacks.lua` makes gitignored files such as `.env`
searchable. Remove entries you do not want in search results.

## AI completion (llama.cpp)

AI is automatic, with no configuration file to enable. At startup the config
queries `<server>/v1/models` with curl (1 s timeout). If the server answers,
minuet-ai.nvim enables itself and offers ghost-text completion. If it does
not, Neovim starts normally with no AI.

- Server URL and model: `M.server` and `M.default_model` in `lua/utils/llama.lua`.
- Auth: `LLAMA_API_KEY` environment variable, sent as a Bearer token. The value
  must match your llama.cpp server configuration.
- The model must support fill-in-the-middle completion via `/v1/completions`
  with the `<|fim_prefix|>` / `<|fim_suffix|>` / `<|fim_middle|>` template
  (the default llama.cpp server template). The prompt also embeds the current
  filename and filetype as a comment header.
- Keys: `<A-A>` accept, `<A-a>` accept line, `<A-z>` accept all lines,
  `<A-]>` / `<A-[>` next / previous suggestion, `<A-e>` dismiss. Your terminal
  must transmit Alt combinations.
- Completion requests send the surrounding buffer content to the server over
  plain HTTP. Do not use this on untrusted networks.

## Plugins

| Plugin                                              | What it does                                                                     |
| --------------------------------------------------- | -------------------------------------------------------------------------------- |
| lazy.nvim                                           | Plugin manager. Bootstraps itself on first launch.                               |
| catppuccin, tokyodark, cendre                       | Color schemes. Default: catppuccin mocha.                                        |
| themery.nvim                                        | Theme picker with live preview (`<leader>ut`).                                   |
| snacks.nvim                                         | Dashboard, file explorer, fuzzy picker, terminal, LazyGit integration.           |
| which-key.nvim                                      | Shows keymap hints after pressing the leader key.                                |
| lualine.nvim                                        | Global statusline.                                                               |
| bufferline.nvim                                     | Buffer tabs.                                                                     |
| noice.nvim                                          | Modern UI for messages, the command line and notifications.                      |
| nvim-web-devicons                                   | File icons.                                                                      |
| nvim-treesitter (+ context)                         | Syntax highlighting, folding, and a sticky scope header.                         |
| blink.cmp                                           | Completion engine with ghost text. `Tab` / `S-Tab` navigate and accept.          |
| LuaSnip + friendly-snippets                         | Snippet engine and community snippet collections.                                |
| minuet-ai.nvim                                      | Local AI completion via llama.cpp. Enables itself when the server is reachable.  |
| mason.nvim + mason-lspconfig + mason-tool-installer | Auto-installs the LSP servers and formatters listed in `lua/plugins/lsp.lua`.    |
| nvim-lspconfig                                      | LSP server configurations.                                                       |
| conform.nvim                                        | Formatting on save and on `<leader>cf`.                                          |
| trouble.nvim                                        | Diagnostics list.                                                                |
| todo-comments.nvim                                  | Highlights and lists TODO comments.                                              |
| grug-far.nvim                                       | Search and replace across files.                                                 |
| aerial.nvim                                         | Symbol outline sidebar.                                                          |
| render-markdown.nvim                                | Renders Markdown in place.                                                       |
| nvim-colorizer.lua                                  | Inline color value previews.                                                     |
| rainbow-delimiters.nvim                             | Colored brackets.                                                                |
| nvim-autopairs                                      | Auto-close brackets and quotes.                                                  |
| nvim-ts-autotag                                     | Auto-close and rename HTML/JSX tags.                                             |
| nvim-ufo                                            | Tree-sitter based folding.                                                       |
| flash.nvim                                          | Jump to any visible position with two keys.                                      |
| mini.move                                           | Move lines and selections with `Alt+h/j/k/l`.                                    |
| overseer.nvim                                       | Task runner for project commands.                                                |
| persistence.nvim                                    | Save and restore editing sessions per directory.                                 |
| gitsigns.nvim                                       | Git signs in the gutter; stage, reset, preview and blame hunks.                  |
| diffview.nvim                                       | Diff and file history views.                                                     |
| ec                                                  | Terminal merge-conflict resolver (`<leader>gc`). Needs the external `ec` binary. |
| neotest + adapters                                  | Run Vitest, Jest, Python, Go and CTest tests from the editor.                    |

Shared dependencies (plenary.nvim, nui.nvim, nvim-nio, promise-async,
FixCursorHold.nvim, mini.nvim, blink.lib) are installed automatically.

Suggested models for AI completion:

- [mellum-4b](https://huggingface.co/JetBrains/Mellum-4b-base-gguf)
- [Quark](https://huggingface.co/neutronai-code/Quark-12B-A2.5B-v0.7-GGUF)

## Keymaps

`<leader>` is `Space`. LSP keys work in any buffer with an attached server.

### Navigation and motion

| Key                              | Action                                                    |
| -------------------------------- | --------------------------------------------------------- |
| `s` / `S`                        | Flash jump / Tree-sitter jump                             |
| `<C-Space>`                      | Incremental Tree-sitter selection                         |
| `<C-h/j/k/l>`                    | Focus window left/down/up/right                           |
| `<Tab>` / `<S-Tab>`, `[b` / `]b` | Cycle buffers                                             |
| `<Esc>`                          | Clear search highlight (`<Esc>` also exits terminal mode) |
| `Alt+h/j/k/l`                    | Move line or selection                                    |
| `zR` / `zM`                      | Open / close all folds                                    |

### Find and search

| Key                         | Action                        |
| --------------------------- | ----------------------------- |
| `<leader>ff`                | Find files                    |
| `<leader>fg`                | Grep text                     |
| `<leader>fb` / `<leader>fr` | Find buffers / recent files   |
| `<leader>fp`                | Find projects                 |
| `<leader>fh`                | Find help                     |
| `<leader>fk` / `<leader>fc` | Find keymaps / commands       |
| `<leader>fd`                | Find diagnostics              |
| `<leader>ft`                | Find TODO comments            |
| `<leader>sw`                | Grep word under cursor        |
| `<leader>ss`                | Search current buffer lines   |
| `<leader>sr`                | Search and replace (grug-far) |

### Buffers and windows

| Key                         | Action                                   |
| --------------------------- | ---------------------------------------- |
| `<leader>bb`                | Pick buffer                              |
| `<leader>bd` / `<leader>bo` | Delete buffer / other buffers            |
| `<leader>e`                 | File explorer                            |
| `<leader>wv` / `<leader>wh` | Split vertical / horizontal              |
| `<leader>wd` / `<leader>wo` | Close window / keep only this one        |
| `<leader>w=`                | Equalize windows                         |
| `<leader>w>` `<` `+` `-`    | Resize window (also `Alt+.` `,` `=` `-`) |

### LSP and code

| Key                         | Action                                                 |
| --------------------------- | ------------------------------------------------------ |
| `gd` / `gD` / `gi` / `gr`   | Definition / declaration / implementation / references |
| `K`                         | Hover documentation                                    |
| `<leader>ca` / `<leader>cr` | Code action / rename                                   |
| `<leader>cf`                | Format buffer                                          |
| `<leader>cd`                | Line diagnostics                                       |
| `[d` / `]d`                 | Previous / next diagnostic                             |
| `<leader>co`                | Organize imports (TypeScript)                          |
| `<leader>cM` / `<leader>cu` | Add missing / remove unused imports (TypeScript)       |
| `<leader>cF`                | Fix all supported diagnostics (TypeScript)             |
| `<leader>uh`                | Toggle inlay hints                                     |
| `<leader>cs`                | Symbol outline (Aerial)                                |
| `<leader>xx` / `<leader>xX` | Diagnostics list: all / current buffer                 |

### Git

| Key                         | Action                             |
| --------------------------- | ---------------------------------- |
| `<leader>gg`                | LazyGit                            |
| `<leader>gi` / `<leader>gI` | GitHub issues: open / all          |
| `<leader>go` / `<leader>gB` | Open repository / file in Git host |
| `<leader>gb`                | Blame line                         |
| `<leader>gd` / `<leader>gD` | Open / close diff view             |
| `<leader>gh` / `<leader>gH` | File history / repository history  |
| `[h` / `]h`                 | Previous / next hunk               |
| `<leader>gp`                | Preview hunk                       |
| `<leader>gs` / `<leader>gr` | Stage / reset hunk                 |
| `<leader>gS` / `<leader>gR` | Stage / reset buffer               |
| `<leader>gc`                | Resolve merge conflict (ec)        |

### Tests and tasks

| Key                                        | Action                              |
| ------------------------------------------ | ----------------------------------- |
| `<leader>tt` / `<leader>tf` / `<leader>ta` | Run nearest / file / all tests      |
| `<leader>ts` / `<leader>to` / `<leader>tS` | Test summary / output / stop        |
| `<leader>rr` / `<leader>rt` / `<leader>ra` | Run task / task list / quick action |

### UI, sessions, terminal

| Key                                        | Action                                               |
| ------------------------------------------ | ---------------------------------------------------- |
| `<leader>ut`                               | Theme picker                                         |
| `<leader>uc`                               | Toggle colorizer                                     |
| `<leader>qs` / `<leader>ql` / `<leader>qd` | Restore session / last session / do not save current |
| `<C-/>`                                    | Toggle terminal                                      |

### AI completion

| Key                         | Action                               |
| --------------------------- | ------------------------------------ |
| `<A-A>` / `<A-a>` / `<A-z>` | Accept suggestion / line / all lines |
| `<A-]>` / `<A-[>`           | Next / previous suggestion           |
| `<A-e>`                     | Dismiss                              |

## Supported languages

| Language                            | LSP                            | Formatter    | Tests             |
| ----------------------------------- | ------------------------------ | ------------ | ----------------- |
| TypeScript / JavaScript / TSX / JSX | ts_ls, eslint-lsp, tailwindcss | prettierd    | Vitest, Jest      |
| Lua                                 | lua-language-server            | stylua       | —                 |
| Python                              | pyright, ruff                  | ruff         | pytest            |
| Go                                  | gopls (gofumpt)                | via gopls    | go test           |
| C / C++                             | clangd                         | clang-format | CTest             |
| CSS / SCSS                          | css-lsp                        | prettierd    | —                 |
| JSON                                | json-lsp                       | prettierd    | —                 |
| YAML                                | yaml-language-server           | prettier\*   | —                 |
| Markdown                            | harper-ls (prose)              | prettierd    | —                 |
| HTML                                | tailwindcss                    | prettierd    | —                 |
| Bash                                | —                              | shfmt        | —                 |
| SQL, Dockerfile, Make, TOML, regex  | —                              | —            | highlighting only |

\* Mason installs `prettierd`, not `prettier`. YAML formatting falls back to
the YAML language server. Install `prettier` yourself (`npm i -g prettier`) if
you want the dedicated formatter.

### Add another language

1. **Parser:** add the language to `parsers` in `lua/plugins/treesitter.lua`.
2. **LSP:** add the Mason package to `ensure_installed` in `lua/plugins/lsp.lua`,
   and add server settings under `servers` if needed.
3. **Formatter:** add a filetype mapping to `formatters_by_ft` in
   `lua/plugins/code.lua`.
4. **Optional:** add a neotest adapter in `lua/plugins/neotest.lua`.

Example, Rust: add `"rust"` to the parser list, add `rust-analyzer` to
`ensure_installed`, and map `rust = { "rustfmt" }` in `formatters_by_ft`.

