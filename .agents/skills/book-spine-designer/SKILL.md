---
name: book-spine-designer
description: Design or refine bespoke SVG book spines from original covers for Sam’s al-folio Reading shelf. Use when adding a book with shelf artwork, extending cover art around a fold, or previewing a spine. Skip metadata-only changes and unrelated front-cover design.
---

# Book Spine Designer

Create an individually art-directed spine that looks printed with the existing edition. Keep the original front image intact. Work from the repository root and read AGENTS.md before edits.

## Establish the edition

- Identify the exact title, author, ISBN, cover and binding from the request, _books/<slug>.md and _data/book_spines.yml. If adding a book, follow neighboring entries. Do not invent reading dates, status, or edition facts.
- Run `ruby <skill-directory>/scripts/book_brief.rb <slug>` from the website root for a read-only JSON brief and prototype row. Use the directory containing this SKILL.md. Resolve warnings before using the row. For missing measurements, look up the matching edition and record the source. Height and thickness use millimeters. Label estimates and preserve relative size. Distinguish thickness from front-cover width.
- Open the actual cover at legible resolution, including remote cover URLs. Check faces, author lettering, image boundaries, and the left edge at several heights. Stored hex values can be misleading. If the image is missing, look for the matching ISBN cover first. Ask for the correct source if the edition remains ambiguous.

## Design the spine

1. Identify the dominant paper, title ink, accent, title hierarchy, and one distinctive visual detail. Choose a quiet typographic design when the lettering or color field carries the cover. Use a small illustration when the cover depends on a recognizable subject. Vary the layout from adjacent books.
2. Sketch in SVG with viewBox="0 0 thickness height" using actual numbers. Draw the background first. For continuous artwork, map each important cover edge position to spine y = image y / image height × spine height. Meet the cover at x = thickness. Match color, line weight, and tangent at the seam. Continue a cropped subject into the spine, including missing parts such as a wheel or bumper. Keep front artwork separate.
3. Set horizontal lettering inside a group translated to its anchor then rotated 90° clockwise. The bottoms of letters face left. Start with Helvetica Neue, Helvetica, Arial, sans-serif. Use serif or italic where the edition suggests it. Measure real glyph widths and reduce font size or split lines when necessary. Never stretch glyphs. Stack upright characters only when deliberate, as with 2034. Preserve capitalization and diacritics. Use real publisher marks only when supported by the cover.
4. Favor original vector paths, restrained color fields, and subtle edge depth. Avoid generic icons, heavy noise, or unrelated texture. A clean gradient can stand alone. If an essential portrait or silhouette loses its identity in vector form, use a tightly masked cover detail with native proportions and no stray text. Verify the result at both scales. For a self-contained SVG, embed any permitted cropped asset or use paths.
5. Escape dynamic XML text and attributes. Namespace all SVG gradient, mask, clip and filter IDs per book and rendered instance. Keep lettering selectable where feasible.

## Record the sorting color

For every new or revised spine, set `main_color: "ed5320"` in the matching quoted ISBN entry in `_data/book_spines.yml`, replacing the example with the actual six-digit lowercase RGB value without a hash. Judge the finished narrow spine at shelf size. Choose its largest visible background region, or a representative midtone for a gradient. Ignore small lettering and accents. Keep this field independent of the front cover and legacy paper palette. Refresh it when switching designs. The brief reports main_color separately to preserve the prototype tuple.

For approved site changes, store the SVG interior in `_data/book_spine_art.yml` under that same ISBN. The Reading page supplies the outer SVG and dimensions. Use `__COVER__` for an original image reference. Verify Sort by color in both shelf views, check category filtering, and toggle it off to restore the initial order within each reading status.

## Project examples

Inspect the Final shelf in test/visual/spine-study.html when available. It is the reference for current preferences. Earlier rows are experiments. The file may be untracked in a fresh checkout.

- Awe uses a smooth navy to green gradient. The Age of AI uses a soft color transition and simple typography. Don’t Even Think About It uses strong contrast and generous negative space.
- Feature Engineering uses a red imprint and a tiny owl on a narrow white spine. Bad Asians uses two outward-facing profiles with distinct hair and clothing.
- How the World Really Works continues the colored bands. Four Treasures of the Sky extends the flowing lines. Something Doesn’t Add Up continues the graph. Into the Wild finishes the bus at the fold.
- The Glass Castle and Master Class are the deliberate portrait and silhouette exceptions. Do not generalize these into a crop-first template.

## Integrate and verify

- Default to the prototype. Keep _pages/books.md and the live Reading page unchanged until the user approves integration. Preserve unrelated designs, ordering preferences and uncommitted edits.
- Inspect the current renderer first. In the existing prototype, collection is a static snapshot. Insert or update the one matching row from the brief. Use a short display title only where appropriate. The tuple is slug, height, thickness, paper, ink, accent, short title, author, cover path. Use six hex digits without # and quote ISBN keys in YAML.
- Trace every rendering branch before adding a key. Both switches in custom() must handle it or the page can stop rendering. Prefer a shared early branch for the new artwork. For fold studies also register the key in wrapKeys and implement printArt(). Reuse render(), carousel controls and the existing sizing logic. Derive counts from the actual collection. Do not duplicate the book or add another carousel by default.
- If the prototype is absent, produce a standalone SVG and a local preview under test/visual/ with the spine directly left of the unmodified cover. If live integration is requested, inspect how the page consumes artwork first. A prototype change alone cannot publish a bespoke SVG.
- Inspect the flat pair, large spine and shelf-size spine alongside neighbors. Check title fit, seams, legibility, baseline, masks, missing assets and repeated IDs. In the final carousel, hover, tap or keyboard focus must hide the spine and reveal only the full front cover in its native ratio, pushing neighbors aside. Confirm the shelf collapses and scrolls correctly. The flat comparison intentionally shows both.
- Format changed files with the project Prettier installation. Check the diff and report the preview location, edition assumptions and any unverified behavior. Do not claim visual checks from source inspection alone.
