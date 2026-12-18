# Deployed website — human acceptance and accessibility review

**Site:** https://zharia.github.io/legal-za-uniform-rules-of-court/  
**Automated checks:** Chromium Playwright suite in scripts/browser-audit.cjs; local and post-deployment runs are recorded in the CI history.  
**Status:** Human review not performed. This file is a controlled sign-off record, not a claim that the review occurred.

## Required manual test matrix

| Area | Test | Pass criteria | Result / evidence |
|---|---|---|---|
| Desktop | 1440×900 and 1280×800 | No clipping, overlap, unreadable text or lost controls | Pending human review |
| Tablet | 768×1024 and landscape | Navigation and content remain usable | Pending human review |
| Mobile | 390×844 and 360×800 | No horizontal overflow; readable line lengths; controls operable | Automated overflow check passed; visual review pending |
| Navigation | Menu open/close by pointer and keyboard | Correct focus entry, Escape close, focus restoration | Automated smoke check passed; human review pending |
| Keyboard | Tab/Shift+Tab through all controls and links | Logical order, visible focus, no trap except modal menu | Pending human review |
| Screen reader | NVDA/Firefox or VoiceOver/Safari | Landmarks, headings, link names, form labels, dynamic updates announced | Pending |
| Contrast | Text, links, focus indicators, disabled states | WCAG 2.2 AA contrast where applicable | Pending |
| Zoom/reflow | 200% and 400% zoom | Content reflows without loss of information or function | Pending |
| Rule index | Search all 91 Rule identifiers | Correct result, stable links, no false/missing match | Automated smoke subset passed; full review pending |
| Form index | Search all active forms | Correct Schedule/form identifier and current/historical status | Automated smoke subset passed; full review pending |
| Procedural finder | Exercise every situation option | Rule links match the described stage and do not imply legal advice | Pending full option review |
| Public guide | Open all twelve Rule explanations and stage links | No broken links; every explanation has current source/version and correct scope | CI anchor checks passed; human review pending |
| External sources | Open Gazette, Judiciary and official Rules links | Correct source, current file, no misleading destination | Pending |
| Browser compatibility | Firefox and Chromium; Safari/WebKit if available | No functional regressions | Pending |
| Accessibility audit | Axe/WAVE plus manual screen-reader review | No critical/serious unresolved issues; documented exceptions | Pending |

## Human reviewer record

- Reviewer:
- Browser/device/OS:
- Date and time:
- Screen-reader/assistive technology:
- Viewport/zoom:
- Issues found:
- Screenshots or recordings:
- Accepted exceptions and rationale:
- Retest commit:
- Final result:
- Signature/date:

## Closure rule

This item remains open until a human reviewer completes the matrix, attaches evidence, records issues and retests material corrections on the deployed URL. A green automated workflow is not a substitute for this sign-off.
