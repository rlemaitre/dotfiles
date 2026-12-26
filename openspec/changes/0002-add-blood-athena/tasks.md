## 1. Toolchain and skill (one commit)

- [ ] 1.1 Add `github:anomalyco/blood@0.0.23` to `mise.athena` and `{repo: anomalyco/blood, skill: blood, pin: v0.0.23}`
  to `gh_skills.athena`; descriptions in `docs/tool-descriptions.yaml`; `mise run docs`.
  Verify: `chezmoi apply`, then `blood --version` prints 0.0.23 and `blood new` + `blood test` pass in a scratch
  folder. If not, switch to the fallback in `design.md` and tell Raph.
- [ ] 1.2 Read the installed skill (`~/.claude/skills/blood/SKILL.md`) against the repo's. Verify: same file, tag v0.0.23.

## 2. LazyVim (one commit)

- [ ] 2.1 Probe script opens a `.blood` file headless and prints filetype, tree-sitter state and LSP clients. Verify:
  fails before (no filetype `blood`).
- [ ] 2.2 Add `lua/plugins/blood.lua` (runtime, parser, `FileType` autocmd, `vim.lsp.config("blood")`) and
  an athena-only rule in `.chezmoiignore`. Verify: probe shows filetype `blood`, highlighter active, client `blood`.
- [ ] 2.3 Section "Blood" in `docs/lazyvim.md`. Verify: `mise run check` links pass.

## 3. Done

- [ ] 3.1 `mise run check` passes (renders both machines: nabla has no Blood).
- [ ] 3.2 Commit the OpenSpec change first, then 1 and 2. No push.
