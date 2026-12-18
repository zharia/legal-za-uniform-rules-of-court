# Website maintenance

The public GitHub Pages site is served from the repository root, preserving the Lean project and source documents in place.

## Site structure

- `index.html` — responsive legal research interface and all primary sections.
- `assets/css/site.css` — design system, responsive layouts, menu, rule cards and Schedule catalogue.
- `assets/js/site.js` — accessible popup navigation, keyboard shortcuts, rule search/filtering and Schedule form search/filtering.
- `assets/data/rules.json` — 89 rule identifiers and 46 Schedule form identities, derived from `SOURCE_COVERAGE.md` plus the Form 16B overlay.
- `favicon.svg` — matching § site mark.
- `.nojekyll` — static asset delivery without Jekyll rewriting.

## Deployment

- `.github/workflows/deploy-pages.yml` deploys the repository root to GitHub Pages on relevant changes to `main`, and supports manual dispatch.
- The workflow uses the official Pages configure, artifact-upload and deployment actions with `pages: write` and `id-token: write` permissions.
- First successful deployment: [run 1](https://github.com/zharia/legal-za-uniform-rules-of-court/actions/runs/50337086366), commit `04b0d7bad9c127d241f17755a81fe26700585d38`.
- Published URL reported by GitHub's deployment job: https://zharia.github.io/legal-za-uniform-rules-of-court/

## Content boundaries

The site distinguishes the supplied 4 July 2025 base consolidation, later Gazette amendments and proposals under consultation. Proposals are explicitly labelled as not enacted law. The site directs users to underlying source material and records source-version and formalisation limitations. Do not turn catalogue presence or Lean compilation into a claim of legal completeness.

## Maintenance and verification

When source coverage changes, regenerate `assets/data/rules.json` from the rule and Schedule tables, then reconcile the Form 16B overlay. The `GitHub Pages site checks` workflow validates JavaScript syntax, catalogue counts, required asset paths and key navigation/search controls. Before release, also inspect desktop/mobile rendering, menu keyboard behaviour, Schedule filtering and the published Pages URL.
