# CSNA — Computer Science in New Age

*A LaTeX source repository for the CSNA (Computer Science in New Age) book series.*

**CSNA** (*Computer Science in New Age*) is a book-series project that aims to present computer science, in book form, as a complete and walkable landscape of knowledge, for everyone willing to understand it. This repository holds the LaTeX sources and the shared build configuration for all books in the series.

## Requirements

- **TeX Live** — provides `xelatex` / `xdvipdfmx`; `lualatex` is an optional recipe.
- **texmake** 0.1.0 — a Rust build tool; the configuration schema is documented in the first-line comment of the root `texmake.toml`.
- **Fonts**:
  - By default the `CSNABook` class uses the `concrete` preset from `fontsetup`; it ships with TeX Live.
  - `\documentclass[ncm]{CSNABook}` switches to the `fontsetup` default (New Computer Modern).
  - `\documentclass[times]{CSNABook}` uses Times Ten and MTPro2 Math, which need to be installed on the system:
    - **Times Ten** (`TimesTen.ttf` / `TimesTenItalic.ttf` / `TimesTenBold.ttf` / `TimesTenBoldItalic.ttf`);
    - **MTPro2 Math** (`MTPro2Math.otf`).

## Building

From the repository root:

```sh
texmake build                      # build all members
texmake -p "1.001 Calculus" build  # build a single book
```

You can also run `texmake build` inside an individual member directory.

Output goes to `build/` under the member directory; the main PDF is `build/main.pdf`.

## License

The series is released under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International** license (CC BY-NC-SA 4.0). See the [LICENSE](LICENSE) file for the terms, or visit <https://creativecommons.org/licenses/by-nc-sa/4.0/>.

## Status

The series is still being built up. There is currently one book, `1.001 Calculus`; further books will be added in the same structure.
