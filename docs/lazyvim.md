# LazyVim cheatsheet

Keys I use for Kotlin, Scala, Markdown, scripts and reading code. `<leader>` is Space. Press Space and wait: which-key
shows every group. When a key is not here, search it: `<leader>sk` (search keymaps).

My config lives in `home/dot_config/nvim/`. Enabled extras are in `lazyvim.json`; add or remove one with `:LazyExtras`.

## The 5 keys to learn first

| Key | Does |
| --- | --- |
| `<leader><space>` | Find a file (project root) |
| `<leader>/` | Grep in the project |
| `<leader>,` | Switch between open buffers |
| `<leader>e` | File tree (toggle) |
| `<leader>sk` | Search any keymap |

## Move around

| Key | Does |
| --- | --- |
| `s` + 2 letters | flash: jump to any visible spot. Works as a motion too: `ds` + 2 letters deletes up to there |
| `S` | flash treesitter: select a syntax node (function, argument, block) |
| `<C-h/j/k/l>` | Move between windows |
| `<S-h>` / `<S-l>` | Previous / next buffer |
| `<leader>bd` | Close buffer |
| `<leader>-` and `<leader>\|` | Split below / right |
| `]]` / `[[` | Next / previous reference of the word under the cursor |
| `<leader>cs` | Outline of symbols (extra `editor.outline`) |

## Read and understand code (LSP)

| Key | Does |
| --- | --- |
| `gd` | Go to definition |
| `gr` | References |
| `gI` | Implementation |
| `gy` | Type definition |
| `K` | Hover docs |
| `<leader>ss` | Symbols in this file |
| `<leader>sS` | Symbols in the workspace |
| `<C-o>` / `<C-i>` | Jump back / forward (your jump list). The key to coming back after `gd` |

## Edit code

| Key | Does |
| --- | --- |
| `<leader>ca` | Code action (quick fix, import, generate) |
| `<leader>cr` | Rename symbol everywhere |
| `<leader>cf` | Format the file or selection |
| `<leader>cd` | Show the diagnostic under the cursor |
| `]d` / `[d` | Next / previous diagnostic |
| `<leader>xx` | All diagnostics list (trouble) |
| `gcc` / `gc` + motion | Comment line / motion. `gc` works in visual mode |
| `gsa` / `gsd` / `gsr` | mini.surround: add / delete / replace a surround. `gsaiw"` wraps the word in quotes |
| `<A-j>` / `<A-k>` | Move the line or selection down / up |
| `<leader>cc` | Run the code lens (Scala: run or test above a function) |

## Completion (insert mode, blink.cmp)

| Key | Does |
| --- | --- |
| `Ctrl-n` / `Ctrl-p` | Next / previous item (also the arrows) |
| `Enter` or `Ctrl-y` | Accept the selected item |
| `Ctrl-space` | Open the menu, or toggle the docs popup |
| `Ctrl-e` | Close the menu |
| `Tab` / `Shift-Tab` | Next / previous snippet field |
| `Ctrl-b` / `Ctrl-f` | Scroll the docs popup |
| `Ctrl-k` | Signature help |

## Search and replace

| Key | Does |
| --- | --- |
| `<leader>sg` | Grep with a live query |
| `<leader>sw` | Grep the word under the cursor (or the selection) |
| `<leader>sr` | Search and replace across files (grug-far) |
| `<leader>ss` | Symbols in the file |
| `<leader>sk` | Keymaps |
| `<leader>sh` | Help pages |
| `<leader>sR` | Resume the last picker |

## Git

| Key | Does |
| --- | --- |
| `<leader>gg` | Lazygit |
| `<leader>gb` | Git blame of the line |
| `<leader>gd` | Git diff of the file |
| `]h` / `[h` | Next / previous changed hunk |
| `<leader>ghs` / `<leader>ghr` | Stage / reset the hunk |
| `<leader>gi` / `<leader>gp` | GitHub issues / pull requests (extra `util.gh`) |

## Kotlin

- Language server: JetBrains `kotlin-lsp` (Homebrew formula), set in `lua/plugins/kotlin.lua`. The fwcd
  `kotlin_language_server` of the LazyVim extra cannot read libraries built with Kotlin 2.2 or newer.
- It is an early build that expires: keep it current with `brew upgrade`.
- Formatting and lint: `ktlint` (Mason).
- It needs a Gradle project at the root (`settings.gradle.kts`). In a loose `.kt` file, features are limited.

## Blood (athena only)

- Language server: `blood lsp` (from the mise `blood` toolchain), set in `lua/plugins/blood.lua`. It is read-only:
  diagnostics, hover (`K`), go to definition, symbols and folds. No format, rename or references yet.
- Highlight and folds: tree-sitter parser from `anomalyco/tree-sitter-blood`. Filetype, indent and queries are copies
  of Blood's `editors/nvim` at the pinned version (`ftdetect/`, `ftplugin/`, `indent/`, `lua/blood/`, `queries/blood/`):
  copy them again when the pin in `packages.yaml` changes.
- Update the toolchain through the pin, never with `blood update` (it manages `~/.blood`, not mise).
- The server wants a `package.blood` or `workspace.blood` at the project root (`blood new` creates one).

## Scala

- Server: Metals through `nvim-metals`, started on `scala`, `sbt` and `java` files. Java, coursier and sbt come from
  mise.
- First open of a project: Metals asks to import the build. Accept, then wait for indexing.

| Key | Does |
| --- | --- |
| `<leader>me` | Metals commands menu (import build, restart, doctor) |
| `<leader>mc` | Compile cascade |
| `<leader>mh` | Hover worksheet |

## Markdown

| Key | Does |
| --- | --- |
| `<leader>cp` | Preview in the browser (toggle) |
| `<leader>um` | Toggle the rendered view inside nvim (render-markdown) |
| `<leader>cf` | Format the file |

Lint comes from `markdownlint-cli2` with `~/.markdownlint-cli2.jsonc`.

## AsciiDoc

No LazyVim extra exists for it. Files wrap and spell-check like Markdown (`autocmds.lua`).

| Key | Does |
| --- | --- |
| `<leader>cp` | Preview in the browser (refreshes on save) |
| `<leader>cP` | Stop the preview |

## Text and scripts

- `:%s/old/new/gc` replaces with confirmation. `:g/pattern/d` deletes matching lines.
- `<C-v>`, select, `I`, type, `<Esc>` is multi-line insert. `A` appends at the end, `$A` for ragged lines.
- `.` repeats the last change; `q` + letter records a macro, `@` + letter plays it, `@@` repeats it.
- `<leader>uw` toggles wrap, `<leader>us` toggles spelling, `<leader>ul` toggles line numbers.

## Housekeeping

| Command | Does |
| --- | --- |
| `:Lazy` | Plugins: update, sync, profile |
| `:LazyExtras` | Turn language packs on or off |
| `:Mason` | LSP servers and tools managed by Mason |
| `:LspInfo` | Servers attached to this buffer |
| `:checkhealth` | Find setup problems |
| `<leader>l` | Open Lazy |

Incremental builds run in a terminal split, not in nvim: `./gradlew -t compileKotlin` (or `-t test`) for Gradle,
`sbt ~compile` for Scala. Both rerun on every change.

After a change in `~/.config/nvim`, run `chezmoi re-add <file>`, or edit the repo and `chezmoi apply`
(see [maintenance](maintenance.md)).

## Learning plan

1. Week 1: use only `<leader><space>`, `<leader>/`, `gd`, `gr`, `<C-o>`, `K`. Read code with them.
2. Week 2: add `<leader>ca`, `<leader>cr`, `<leader>cf`, `]d`, `s` (flash).
3. Week 3: add `<leader>gg`, `]h`, `gsa`, `<leader>sr`.
4. When a key feels slow, open `<leader>sk`, search the action, and note the key here.
