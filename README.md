# Nurture Protocol Technical Whitepaper v0.3

Complete editable LaTeX project for the August 2026 technical design draft.

## Files

- `main.tex` — canonical editable source; diagrams are drawn inline with TikZ.
- `Nurture-Protocol-Technical-Whitepaper-v0.3.pdf` — compiled review copy.
- `source/protocol_technical_design.docx` — original protocol design source supplied for drafting.
- `build.sh` — local two-pass PDF build and basic log check.

The bibliography is embedded in `main.tex`; there are no external image or bibliography dependencies.

## Edit in Overleaf

1. Create a blank Overleaf project.
2. Upload this ZIP and choose `main.tex` as the main document.
3. Set the compiler to **pdfLaTeX**.
4. Recompile after editing.

## Build locally

Install a reasonably complete TeX Live distribution, then run:

```bash
./build.sh
```

The output is written to `build/main.pdf`.

## Editing notes

- Change title metadata through the macros near the top of `main.tex`.
- Keep the A4 geometry, Palatino/Pazo typography, restrained green palette, caption conventions, and page-header rules unless intentionally restyling the paper.
- Figures are TikZ environments inside the source. Edit their node text and coordinates directly; no separate design file is required.
- Recompile twice after changing cross-references, figures, tables, or section order.
- Before publication, review every page for detached captions, floating tables, overlapping diagram labels, overfull lines, and unresolved references.

