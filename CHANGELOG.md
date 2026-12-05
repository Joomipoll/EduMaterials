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
- Shared root `assets/` directory with unified LaTeX preamble (`assets/latex/preamble.tex`) defining custom colors (`bookaccent`, `bookink`), KOMA-Script headings, and paragraph indentation (`1.25em`).
- LuaLaTeX PDF rendering pipeline configured with `scrbook` (A5 paper size, `10pt` font, `1.12` line stretch).
- Introductory English chapter scaffolds for both books (`linear_algebra/chapters/en/01-vectors-and-matrices.qmd` and `math_analysis/chapters/en/01-real-numbers-and-sequences.qmd`) and updated book roadmaps in `index.qmd`.
- Russian sample chapter (`linear_algebra/chapters/ru/ch01.qmd`) and preface (`linear_algebra/index.ru.qmd`) demonstrating math environments, callouts, and TikZ diagrams.
- Community and contribution standards (`.github/CODE_OF_CONDUCT.md`, `.github/ISSUE_TEMPLATE/`, `.github/PULL_REQUEST_TEMPLATE.md`) and `LICENSE.md` (CC BY 4.0).

### Changed
- Standardized book configurations around a single `_quarto.yml` per book using top-level `lang` (`en`, `ru`, `no`) and unified `_book/` output directory.
- Reorganized book chapter directories into language-specific subdirectories (`chapters/en/`, `chapters/ru/`, `chapters/no/`).
- Simplified `Makefile` targets (`all`, `pdf`, `check`, `preview`, `clean`) to render directly from each book's `_quarto.yml` without external `LANG` profile overrides.
- Updated `README.md` with current build instructions and single-language configuration guidelines.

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
