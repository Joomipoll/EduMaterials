# Changelog

All notable changes to this manuscript are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to a manuscript-adapted version of
[Semantic Versioning](https://semver.org/spec/v2.0.0.html):

- **MAJOR** — changes that alter the main argument, conclusions, or the chapter
  structure in a way that affects citation of the work.
- **MINOR** — new sections, new proofs, new examples, or substantial revisions of
  existing material without changing the main thesis.
- **PATCH** — typographical corrections, errata, rendering fixes, bibliography updates.

## [Unreleased]

### Added
- Shared root `assets/` directory with unified LaTeX templates (`preamble.tex`, `frontmatter.tex`, `colophon.tex`), Lua metadata filter (`gost-meta.lua`), and `fonts/` placeholder.
- LuaLaTeX PDF rendering pipeline configured with `scrbook` ($60\times 90/16$ page geometry), $\mathcal{AMS}\text{-}\LaTeX$ math packages (`amsmath`, `amsthm`, `amssymb`), and `Libertinus` OpenType font family.
- Unified GOST-compliant typography and cross-referencing rules (`1.25cm` paragraph indentation, endash caption delimiters, left-aligned table captions) across all languages.
- Multilingual Quarto profile architecture (`_quarto.yml` defaulting to English, `_quarto-ru.yml` with GOST R 7.0.4-2020 UDC/BBK metadata, and `_quarto-no.yml` for Norwegian Bokmål) for both `linear_algebra` and `math_analysis`.
- Standardized textbook callout block localizations (`Definition`, `Example`, `Important`, `Self-Check Questions`) across `en`, `ru`, and `nb`.
- CC BY 4.0 license attribution in frontmatter and colophon templates.

### Changed
- Reorganized book chapter directories into language-specific subdirectories (`chapters/en/`, `chapters/ru/`, `chapters/no/`).
- Updated `Makefile` to support multilingual rendering and previewing via the `LANG` variable (`LANG ?= en`).

### Removed
- Redundant per-book `assets/fonts/` directories in favor of the centralized root `assets/` structure.

## [0.1.0] — 2026-11-27,28

### Added
- Initial repository structure.
- `Makefile` with `pdf`, `books`, `preview`, `check`, `clean` targets.
- Initial `linear_algebra` and `math_analysis` directories.

### Notes
- First commit of the project scaffold; no substantive academic content yet.

---

<!--
Example of an entry for subsequent issues:

## [1.0.0] — 2027-03-01

### Added
- Chapter 3: "Nynorsk terminology in mathematical texts" (`chapters/03-nynorsk.qmd`).
- Appendix B: Table of notation.

### Changed
- Theorem 2.4 restated in a form that does not assume compactness; proof adjusted.
- Bibliography migrated from `natbib` to `biblatex` (see `_quarto.yml`).

### Fixed
- Overfull `\hbox` in Example 2.2 caused by a long `\marginnote{}` (issue #17).
- Incorrect page reference in the index (p. 47 → p. 49).

### Removed
- Obsolete `assets/fonts/FoundersGrotesk/` — replaced by `TeX Gyre Heros`.

[Unreleased]: https://github.com/username/repo/compare/v0.1.0...HEAD
[1.0.0]: https://github.com/username/repo/compare/v0.1.0...v1.0.0
-->
