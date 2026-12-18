# Website maintenance

The public GitHub Pages site is served from the repository root, preserving the Lean project and source documents in place.

- `index.html` — responsive legal research interface.
- `assets/css/site.css` — visual system and responsive presentation.
- `assets/js/site.js` — accessible popup navigation, keyboard shortcuts, search and filtering.
- `assets/data/rules.json` — rule and Schedule form index generated from `SOURCE_COVERAGE.md`.

The site directs users to the underlying legal source and records source-version and formalisation limitations. Do not turn catalogue presence or Lean compilation into a claim of legal completeness.

When source coverage changes, regenerate `assets/data/rules.json` from its rule and Schedule tables. Verify index counts, JavaScript syntax, stylesheet/script paths, mobile layout, menu keyboard behaviour and Pages publication.
