# EduMaterials

> [!WARNING]
> The files in {math_analysis,linear_algebra}/chapters/{en,ru} contain placeholder text. Do not take this content seriously.

A home for constructivist mathematics textbooks. Each subject is an independent [Quarto](https://quarto.org/) book, typeset for A5 print with a restrained visual style inspired by Soviet-era technical publications. This is a design reference, not a claim of formal GOST compliance.

## Books

- [Linear algebra](linear_algebra/) — a developing introduction to vectors, linear systems, vector spaces, and linear maps.
- [Mathematical analysis](math_analysis/) — a developing introduction to real numbers, sequences, limits, and calculus.

Both manuscripts are scaffolds rather than finished textbooks. The current language setting is English. Each book can be set to English (`en`), Russian (`ru`), Norwegian Bokmål (`nb`) by changing the top-level `lang` in its `_quarto.yml`. A book has one primary language at a time; this setting does not translate its text.

## Build PDFs

Install [Quarto](https://quarto.org/docs/get-started/) and a LaTeX distribution that includes LuaLaTeX (for example, TeX Live). From the repository root:

```sh
make check
make pdf
make preview BOOK=linear_algebra
make clean
```