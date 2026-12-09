# AGENTS.md

Instructions for anyone — human or coding agent — changing this repository. Keep it in sync with
reality: if you change the build, the layout contract or the release process, update this file in the
same commit.

## What this is

A bilingual (English / 中文) one-page LaTeX résumé template: one class (`resumebi.cls`), two
documents (`resume-en.tex`, `resume-zh.tex`), two committed PDFs. Derived from
[fky2015/resume-ng](https://github.com/fky2015/resume-ng). `README.md` is the public description;
this file is the working manual.

## Build

```bash
latexmk                 # both documents (XeLaTeX; @default_files in latexmkrc)
latexmk resume-en.tex   # one document
latexmk -c              # clean auxiliary files, keep the PDFs
```

- **XeLaTeX only.** The class loads `ctexart`; `pdflatex` cannot compile it.
- **`latexmk -C` deletes `resume-*.pdf`, which are tracked.** Use `-c`.
- The PDFs are part of the deliverable: after any change that affects output, rebuild and commit
  them together with the sources.

Verify a change:

```bash
latexmk
pdfinfo resume-en.pdf | grep Pages        # must be 1
pdfinfo resume-zh.pdf | grep Pages        # must be 1
pdftoppm -png -singlefile -r 150 resume-zh.pdf preview/resume-zh   # refresh the README previews
```

## Invariants — do not break these

1. **One A4 page per document.** Overflow is fixed by trimming prose or by the document's
   `\fontsize{...}{...}\selectfont` line — never by shrinking margins or going below ~9pt.
2. **Both documents describe the same CV.** Same sections, same order, same facts. Edit the other
   language in the same commit (or explain the difference in the commit body).
3. **Sample data stays fictional.** The sample persona is called `Yichen Zhou` / `周亦辰`, aims at
   LLM algorithms / inference systems, and only uses `example.com`, `138-0000-0000`,
   `Example Institute of Technology`, `Example University`, `Example Cloud`, `Example Search`,
   `TokenMask`, `github.com/example`. Never commit a real name, phone number, e-mail, student ID,
   employer, or personal photo — `static/photos/*` is git-ignored except the blurred placeholder
   `sample.png`.
4. **Typographic setup happens in a single call per language.** Both `enumitem`'s `\setlist` and
   `ctex`'s `\ctexset` reset every key you omit, so a second call silently reverts `parsep`,
   `afterskip`, `beforeskip`, … to the class defaults. That is why each `lang` branch passes the
   complete key set in one call — splitting it changes the rendered page (and once cost half a page).
5. **Language differences live in `resumebi.cls`, not in the documents.** The two `.tex` files use
   identical commands; only content, colours and the body `\fontsize` are per-document.

## Where things live

| Path | Purpose |
|---|---|
| `resumebi.cls` | page geometry, spacing, `\Resume*` commands, the `lang=en` / `lang=zh` branches |
| `resume-en.tex` / `resume-zh.tex` | content, `linkblue` / `goodred` colours, body `\fontsize` |
| `latexmkrc` | XeLaTeX, and `@default_files` so a bare `latexmk` builds both |
| `.github/workflows/build.yml` | build both documents on push / PR, assert one page each |
| `.github/workflows/release.yml` | on a `v*` tag: build, pack per-language zips, publish the release |
| `preview/*.png` | README previews — regenerate from the PDFs with `pdftoppm`, never hand-edit |
| `static/photos/` | `sample.png` (blurred placeholder, tracked); anything else here is ignored |

## Commit convention

[Conventional Commits](https://www.conventionalcommits.org/), English, imperative mood, lowercase
after the colon. Scopes: `cls` (class / layout), `en`, `zh`, `docs`, `ci`, `build`. Use the body for
the *why*, and mention consequences for the rendered page when they are not obvious.

```
feat(cls): add a lang=zh typography branch
fix(en): keep the training bullet on three lines
docs: explain the single-call \setlist rule
ci: publish per-language zips on every tag
```

- Do not mix unrelated languages in one commit unless the change is pure typography.
- Stage the rebuilt PDFs with the source change that caused them.
- Do not push or tag unless asked; when you do push, never force-push `main`.

## Release

1. Confirm both PDFs build and are one page; commit everything.
2. `git tag v1.0.1 && git push origin v1.0.1` — the release workflow builds, packs
   `resume-en.zip` / `resume-zh.zip` (`main.tex` + `resumebi.cls` + `latexmkrc` + `main.pdf`) and
   attaches them.
3. The README's Overleaf links resolve to the *latest* release, so no README edit is needed.

## If you publish this under another account

`README.md` hard-codes `github.com/Lqyrmk/resume-bilingual` in two badges and two Overleaf links;
update those four URLs plus `[releases]` if the owner or repository name changes.

## Gotchas

- `\ResumeItem` titles are set in `\heiti`; with `lang=en` that only affects CJK glyphs, so Latin
  entry titles stay in Libertine. Expected, not a bug.
- The photo is a `tikzpicture` overlay, so it does not take part in pagination: it can cover text
  near the top-right corner without pushing anything down, and it never causes a second page.
- Chinese typesetting needs a system CJK font: `ctex` picks one per platform (Windows: 宋体 / 黑体,
  macOS: 华文, Linux: Fandol) — the PDFs therefore differ slightly between platforms. That is fine;
  commit the PDF built on your own machine.
- `\ResumeContacts` splits on commas, so a contact item (e-mail, URL) must not contain one.
- Removing the `% !TeX TS-program = xelatex` magic line breaks TeXstudio users' workflow — keep it.
