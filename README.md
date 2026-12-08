# resume-bilingual

**One LaTeX class, two typographies — the same one-page résumé, in English and in Chinese.**

<p align="center">
  <a href="resume-en.pdf"><img src="preview/resume-en.png" width="46%" alt="English résumé preview"></a>
  <a href="resume-zh.pdf"><img src="preview/resume-zh.png" width="46%" alt="中文简历预览"></a>
</p>

<p align="center">
  <a href="https://github.com/Lqyrmk/resume-bilingual/actions/workflows/build.yml"><img src="https://github.com/Lqyrmk/resume-bilingual/actions/workflows/build.yml/badge.svg" alt="build status"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-LPPL--1.3c-2f6f9f" alt="license: LPPL 1.3c"></a>
</p>

Both documents are typeset by the same class (`resumebi.cls`) with the same commands; only the
typography changes with `lang=en` / `lang=zh`. Every name, school, company, number and link in the
repository is **fake** — it exists to show the layout, so replace it with your own. The sample is
deliberately a backend / distributed-systems career, not the author's: the template is not tied to
one field, and the content is meant to be thrown away.

## Features

- **One page, high information density.** Narrow margins and tight lists, so a page holds a career
  instead of a summary of one.
- **Bilingual by design.** One class, two typographies. The two documents share every command and
  the same section order, so the English and Chinese versions stay in sync — you edit prose, not
  layout.
- **PDF bookmarks.** Every entry becomes a bookmark, so the PDF sidebar works as a table of contents.
- **Minimal dependencies.** XeLaTeX plus `ctex`; no icon fonts, no external images, no bibliography.
- **Optional photo.** The Chinese version ships it enabled with a blurred sample; the English one
  keeps the block commented out, since international applications usually skip the photo. Swap the
  sample for your own in one line.
- **Committed PDFs and CI.** The built PDFs are versioned, and GitHub Actions rebuilds both
  documents on every push.

## Quick start

```bash
git clone https://github.com/Lqyrmk/resume-bilingual
cd resume-bilingual

latexmk                   # builds resume-en.pdf and resume-zh.pdf
latexmk resume-zh.tex     # build one document only
latexmk -c                # drop auxiliary files (keeps the PDFs)
```

**XeLaTeX is required** — the class is built on `ctexart` / `xeCJK`, so `pdflatex` will not work.
Any TeX distribution that ships `ctex` and `libertine` (TeX Live full, MacTeX, Overleaf) is enough.

## What changes between the two languages

Everything else — commands, structure, spacing conventions — is shared.

| | `lang=en` | `lang=zh` |
|---|---|---|
| Latin face | Libertine | Computer Modern (the `ctexart` default) |
| Name | bold, `\LARGE` | 黑体, `\zihao{-2}` |
| Section heading | bold small caps, `\large` | 黑体, `\zihao{4}` |
| Entry title | `\heiti` at 5号 | 黑体 at 小四 |
| Space above / below a section | 0.45em / 0.3em | 0.2em / 0.5em |
| List `parsep` | 0.12em | 0.20em |
| Body size (set in each document) | 10.4pt / 12.8pt | 10.2pt / 12.4pt |

## Customising

- **Content** lives in `resume-en.tex` and `resume-zh.tex`; nothing else needs editing for a normal
  update. Keep the two files telling the same story.
- **Typography** (fonts, type scale, section and list spacing) lives in `resumebi.cls`, in the two
  `lang` branches.
- **Accents**: `linkblue` and `goodred` are defined in each document's preamble; `\textbf{}` is the
  emphasis of choice and `\textcolor{goodred}{}` marks key numbers.
- **Body size and leading**: the `\fontsize{...}{...}\selectfont` line near the top of each
  document. If something no longer fits on one page, adjust this first, then trim prose.
- **Photo**: `resume-zh.tex` draws `static/photos/sample.png` (a blurred placeholder, so the feature
  is visible out of the box); drop your own file in `static/photos/photo.jpg` and point the
  `\includegraphics` line at it. Everything in `static/photos/` except the sample is git-ignored —
  photos are personal. The English document keeps the same block commented out.

## Commands

| Command | Meaning |
|---|---|
| `\ResumeName{...}` | the name in the title block |
| `\ResumeContact{...}` / `\ResumeContacts{a, b, c}` | one / several contact items, joined with `\|` |
| `\ResumeTitle` | render the name and the contact line |
| `\section{...}` | a section heading |
| `\ResumeItem[bookmark]{title}[role][date]` | one entry: title left, optional italic role, optional right-aligned date (empty `[]` to skip) |
| `\ResumeUrl{url}{text}` | underlined hyperlink |
| `\GrayText{...}` | de-emphasised text |

`[ ]` marks optional arguments, `{ }` required ones.

## Overleaf

- [Open the English version in Overleaf][overleaf-en]
- [在 Overleaf 中打开中文版][overleaf-zh]

Both links use the zips attached to the [latest release][releases], which unpack to `main.tex`,
`resumebi.cls`, `latexmkrc` and the compiled `main.pdf`.

## Repository layout

```
resume-bilingual/
├── resumebi.cls        the class: page geometry, commands, en/zh typography
├── resume-en.tex       English content (everything you normally edit)
├── resume-zh.tex       Chinese content
├── resume-en.pdf       compiled results, committed on purpose
├── resume-zh.pdf
├── preview/            page previews used by this README
├── latexmkrc           XeLaTeX + "build both" defaults
├── static/photos/      sample.png (blurred placeholder), your own photos git-ignored
├── .github/workflows/  build on every push, release zips on every tag
├── AGENTS.md           notes for contributors (and coding agents) working on the repo
└── LICENSE             LPPL 1.3c
```

## Why not one branch per language?

The obvious alternative — `main` for English, a `zh` branch for Chinese, as the upstream project
does — hides one language behind a checkout, splits the history in two, and makes it easy for the
two versions to drift. A single tree keeps both documents visible, diffable and buildable at once
from a plain `latexmk`; the release workflow still produces one zip per language for people who
only want one of them.

## Credits and licence

Derived from [fky2015/resume-ng][resume-ng], which is distributed under the LaTeX Project Public
License 1.3c — and whose blurred placeholder is also the sample photo shipped in
`static/photos/sample.png`. Because the class here is a modified version, it carries a different
name (`resumebi.cls`), as LPPL 1.3c requires; the licence itself is unchanged. See
[LICENSE](LICENSE).

The sample résumé text is fictional and is not covered by anyone's CV; replace it freely.

---

## 中文说明

中英双语的单页简历模板：**同一个文档类，两套排版**。两个 `.tex` 文件使用完全相同的命令和
章节结构，只有语言与版式参数不同，因此中英文版本不会各自漂移。

- **编译**：必须用 XeLaTeX（文档类基于 `ctexart`/`xeCJK`）。`latexmk` 一次编译中英文两版，
  `latexmk resume-zh.tex` 只编译中文版，`latexmk -c` 清理中间文件（保留 PDF）。
- **改内容**：只改 `resume-zh.tex`（中文）与 `resume-en.tex`（英文），两边保持一致。
- **改版式**：`resumebi.cls` 里 `lang=en` / `lang=zh` 两个分支，分别控制西文字体、字号、
  section 与列表间距。
- **单页放不下**时，先调文档顶部的 `\fontsize{10.2}{12.4}\selectfont`，再删减内容。
- **照片**默认启用，示例图 `static/photos/sample.png` 是一张模糊处理的占位图；换成自己的照片只需把
  文件放进 `static/photos/` 并改 `\includegraphics` 的文件名（该目录除示例图外已被 git 忽略）。
- 仓库内的人名、学校、公司、论文、账号与数字全部是**虚构示例**，请替换为你自己的信息。

[overleaf-en]: https://www.overleaf.com/docs?snip_uri=https://github.com/Lqyrmk/resume-bilingual/releases/latest/download/resume-en.zip&engine=xelatex
[overleaf-zh]: https://www.overleaf.com/docs?snip_uri=https://github.com/Lqyrmk/resume-bilingual/releases/latest/download/resume-zh.zip&engine=xelatex
[releases]: https://github.com/Lqyrmk/resume-bilingual/releases/latest
[resume-ng]: https://github.com/fky2015/resume-ng
