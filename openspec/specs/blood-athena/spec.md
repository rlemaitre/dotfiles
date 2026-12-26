# blood-athena Specification

## Purpose

TBD - created by archiving change 0002-add-blood-athena. Update Purpose after archive.

## Requirements

### Requirement: Blood is available on athena only

athena SHALL provide the Blood toolchain, its agent skill and Neovim support; nabla-mac-raphael SHALL provide none of them.

#### Scenario: Toolchain on athena

- **WHEN** `blood --version` runs on athena
- **THEN** it prints 0.0.23
- **AND** `blood new` then `blood test` in a scratch folder passes

#### Scenario: Skill on athena

- **WHEN** `~/.claude/skills/blood/SKILL.md` is read on athena
- **THEN** it exists and comes from tag `v0.0.23`

#### Scenario: Other machine

- **WHEN** `mise run render nabla-mac-raphael` renders the data and ignore file
- **THEN** no Blood package, skill or `blood.lua` appears

### Requirement: Neovim understands Blood files

Neovim on athena SHALL detect, indent, highlight, fold and serve `.blood` files with the Blood language server.

#### Scenario: Open a Blood file

- **WHEN** a `.blood` file of a `blood new` project is opened headless
- **THEN** the filetype is `blood`, tree-sitter is active, and the attached clients include `blood`
