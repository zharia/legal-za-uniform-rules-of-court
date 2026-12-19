# Website maintenance

The public GitHub Pages site is served from the repository root, preserving the Lean project and source documents in place.

## Site structure

- `index.html` — responsive legal research interface and all primary sections.
- `assets/css/site.css` — design system, responsive layouts, menu, rule cards and Schedule catalogue.
- `assets/js/site.js` — accessible popup navigation, keyboard shortcuts, everyday-language Rule search, amendment-aware source links, Schedule form search/filtering and a single shared index fetch.
- `assets/data/rules.json` — 91 Rule identifiers (89 base catalogue entries plus Rules 1A and 1B inserted by GN R.6975) and 46 Schedule form identities, including the Form 16B overlay.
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

When source coverage changes, regenerate `assets/data/rules.json` from the rule and Schedule tables, then reconcile the Form 16B overlay. The `GitHub Pages site checks` workflow validates JavaScript syntax, the 91-Rule/46-form catalogues, required amendment overlays, unique HTML IDs, internal anchors, accessible input labels and required interactive controls. Before release, also inspect desktop/mobile rendering, menu keyboard behaviour, print output, Schedule filtering and the published Pages URL.

## Public-facing learning experience

The public site is designed as a guided introduction as well as a research index. The first route should serve visitors unfamiliar with court procedure:

- **Start here** situation finder translates common questions into plain-language orientation and relevant Rule starting points.
- **Court journey** explains a typical civil-action sequence while making clear that applications, urgent matters and specialised proceedings differ.
- **People and roles** introduces judges, registrars, parties, legal practitioners, sheriffs, witnesses and experts.
- **Court words explained** provides a concise glossary using expandable entries.
- The searchable Rule directory remains available for visitors who already know the provision they need. It includes Rules 1A and 1B from GN R.6975, updates the Rule 4A and Rule 54 headings to their amended forms, and links amended provisions to their Gazette instruments. The base Markdown consolidation remains a historical source snapshot and must not be presented as the current text where amendments apply.

Maintain a strict distinction between orientation, simplified explanation and authoritative legal text. The situation finder must never tell a visitor what to file, calculate a deadline, or imply that a particular route is suitable without the necessary facts. Keep source links adjacent to each explanation. Review every plain-language statement against the current Rule and relevant amendments before expanding coverage. The learning layer is not legal advice and is not a substitute for current primary sources, court orders or practice directives.


### Rule structure guide

The page includes an introductory explanation of Rule numbering, subrules, paragraphs, subparagraphs, lettered Rule identifiers, headings, cross-references and Schedules. The example is explicitly illustrative. Keep the distinction between a separately numbered Rule (for example, 37A) and an internal paragraph (for example, (a)) clear in future explanations.


## Low-cost audit improvements (18 December 2026)

- Added the two e-Justice Rules (1A and 1B), effective 30 January 2026, to the public Rule index. The catalogue now has 91 entries: 89 entries from the base index plus the two later insertions.
- Corrected the amended heading of Rule 4A to **Delivery of documents** and the substituted Rule 54 heading to **Criminal proceedings – High Court**.
- Linked amended Rules to the relevant official Gazette instruments. Rule 54 links directly to the 2026 substituted text rather than presenting the historical base transcription as current.
- Added plain-language search aliases for common questions and terms, including being sued, summons, service, discovery, electronic filing, e-Justice, judgment, appeal, costs and criminal proceedings.
- Added an e-Justice situation-finder route and glossary entry.
- Added accessible names and live result announcements, menu search empty-state feedback, visible keyboard focus, larger touch targets, responsive filter scrolling and print styles.
- Moved the technical project overview out of the middle of the public learning path.
- Consolidated Rule and Schedule index loading into one JSON request.
- Extended CI to check catalogues, amendment overlay presence, unique IDs, internal anchors and accessible labels.

These are navigation and source-index improvements; they do not expand the scope of the Lean formalisation or establish that every current subrule has been independently validated.


## Public procedural guide and Rule explanations (18 December 2026)

- `index.html#common-situations` contains the common-document orientation guide and twelve priority Rule explanations (Rules 4, 6, 17, 18, 19, 22, 35, 37, 39, 42, 45 and 49). Content is static semantic HTML, so the core explanations remain available without JavaScript.
- Each Rule explanation follows the public workstream structure: plain-language function, purpose/context, broad coverage, boundaries/misconceptions, related Rules, source/version notes and review date. It links directly to the supplied base-text location and the relevant Gazette instrument where applicable.
- The guide separates action proceedings, application proceedings, trial preparation, post-judgment enforcement/challenges and electronic process. It expressly identifies the 2026 proposed Rule 1/4 changes as proposals only, not operative law.
- The existing situation finder has been expanded with direct routes for summonses, applications, notices of intention to defend, pleas, discovery, pre-trial conferences, trials, execution and rescission/variation. Results now identify the procedural category and reinforce source/document verification. Existing search query support and the shared Rule/Schedule index loading path are retained.
- Priority Rule cards link to their explanatory sections. New navigation links expose the guide from both the main navigation and popup menu.
- The guide is an explanatory layer, not an exhaustive consolidation. Rule 6, Rule 37 and Rule 49 amendments under GN R.6975 are described at the scope supported by the amendment register; users are directed to the complete Gazette text. Rule 49(13) reflects GN R.7532 effective 3 July 2026. The base consolidation remains dated 4 July 2025.
- Maintenance: update the relevant static Rule explanation and its adjacent source/version note whenever a Gazette amendment changes the provision; distinguish publication from commencement; update the progress ledger and run the Pages checks. Keep proposals separate from operative Rules. Do not infer omitted subrules or calculate deadlines.


## Visual civil-procedure roadmap (18 December 2026)

- The `#court-journey` section is a dedicated stage-by-stage visual map of a typical civil High Court matter, from identifying the procedural route through commencement, service, response, interlocutory steps, preparation, hearing, judgment and post-judgment routes.
- The commencement and response stages explicitly distinguish action proceedings from application proceedings. Later stages identify conditional steps rather than implying that every matter follows one linear checklist.
- Each stage links to relevant Rule-index entries; where a plain-language Rule explanation exists, the link goes directly to that explanation. The map also identifies cross-cutting provisions such as e-Justice, delivery, filing, authentication and tariffs.
- The map is semantic, static HTML with responsive CSS and no JavaScript dependency. It preserves the existing `#court-journey` anchor and is reachable from the main navigation and popup menu.
- Maintenance: review the Rule links whenever the index or amendments change. Keep procedural branches distinct, avoid implying universal applicability, and ensure links resolve to existing Rule identifiers. The roadmap is an orientation index, not a complete procedural flowchart or deadline engine.


## Rule 49 appeal orientation update (19 December 2026)

- The situation finder’s appeal/review result now gives a concise, version-aware civil High Court appeal overview: leave and later-reasons timing, the separate reasons-request period, full-court notice, cross-appeal, appellant/respondent set-down sequence, lapse if neither party acts, record/e-Justice and heads requirements, and the post-3 July 2026 good-cause security application.
- The text expressly distinguishes appeals from rescission/review and warns that the stated Rule 49 day periods are not to be treated as universally expressed in court days. It directs users to check the governing version and counting rules.
- Rule links and amendment-source links remain the navigation route to the actual provisions; this summary is orientation, not an exhaustive procedural guide or a deadline calculator.
- Pending: Pages source/provenance checks, Chromium desktop/mobile smoke tests and deployed-site verification.


## Rule 49 deadline guidance source note

The appeal situation-finder now treats Rule 49 periods expressed in days as court days under the definition in Rule 1, unless context indicates otherwise. This is grounded in GN R.1343/2019, GG 42773, p. 31 (effective 22 November 2019). Rule 27's general extension, abridgment and condonation provisions remain distinct from Rule 49's specific routes. The guidance is orientation, not a deadline calculator.
