# neovim-kotlin Specification

## Purpose

TBD - created by archiving change 0001-replace-kotlin-language-server. Update Purpose after archive.

## Requirements

### Requirement: Kotlin language server reads current Kotlin metadata

Neovim SHALL attach a Kotlin language server that reads libraries compiled with the Kotlin version a project uses.

#### Scenario: Project built with Kotlin 2.3

- **WHEN** a Kotlin file of `golfcoach/backend` is opened and the server has finished indexing
- **THEN** no diagnostic says a class "was compiled with an incompatible version of Kotlin"
- **AND** hovering a ktor symbol returns its type or documentation

#### Scenario: Only one Kotlin server attaches

- **WHEN** a Kotlin file is opened
- **THEN** the attached clients include `kotlin_lsp` and do not include `kotlin_language_server`
