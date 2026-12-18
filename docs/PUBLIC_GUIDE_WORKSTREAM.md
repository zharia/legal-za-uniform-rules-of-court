# Workstream: Public procedural guidance and rule explanations

**Status:** Implemented on main — see [PUBLIC_GUIDE_WORKSTREAM_PROGRESS.md](PUBLIC_GUIDE_WORKSTREAM_PROGRESS.md)  
**Priority:** High  
**Target:** Public GitHub Pages site  
**Repository:** `zharia/legal-za-uniform-rules-of-court`  
**Implementation base:** `main`  
**Prepared:** 18 December 2026

## 1. Mission

Improve the public-facing website so that a person with little or no legal training can use it to understand the broad procedural significance of common High Court documents and events, identify the Rules that may be relevant, and find the controlling primary sources.

The existing site already provides an introductory guide, a situation finder, a civil-case journey, a glossary, searchable Rule and Schedule catalogues, amendment references and technical research material. This workstream should build on those assets rather than replace them.

The principal deliverable is a carefully sourced explanatory layer that makes the existing index materially more useful to ordinary members of the public, while retaining sufficient precision for legal and technical researchers.

This is an explanatory research resource. It must not purport to give case-specific legal advice, determine what a visitor should file, calculate a deadline from incomplete facts, or imply that a simplified explanation overrides the Rules, legislation, court orders or applicable practice directives.

## 2. Design principles and constraints

1. **Public first, technically sound:** write for an intelligent reader unfamiliar with court procedure. Define necessary legal terms in context; do not assume legal training.
2. **Primary sources govern:** every substantive procedural explanation must be checked against the applicable current Rule text, Gazette amendments and relevant official material. Link the source adjacent to the explanation.
3. **Version transparency:** distinguish the supplied base consolidation (updated to 4 July 2025), later amendment overlays, and any provision whose current text is not fully available in the repository.
4. **No invented law:** do not infer omitted subrules, exceptions, time periods, forms, tariffs, court practices or legal consequences. Record uncertainty explicitly.
5. **No false universality:** distinguish action from application procedure and identify when a process is dependent on the type of case, division, court direction or practice directive.
6. **No deadline engine in this workstream:** do not calculate dates or provide generic deadline countdowns. State that time limits depend on the applicable provision, triggering event, method of service, court days/recess rules, orders and other facts.
7. **Keep the site lightweight:** retain the static HTML/CSS/JavaScript architecture and existing JSON catalogue. No framework migration, backend, account system, database, analytics platform or paid service.
8. **Preserve the research layer:** do not weaken or remove the Rule catalogue, Schedule catalogue, Gazette links, methodology, source limitations or technical/formalisation material.
9. **Accessible by default:** semantic HTML, keyboard operability, visible focus, labelled controls, adequate contrast, responsive layouts and meaningful screen-reader announcements.
10. **No legal-advice theatre:** disclaimers should be clear but concise. Do not bury useful information under repetitive warnings.

## 3. Scope and deliverables

### Work package A — Rule explanation cards/pages

Create a consistent, source-grounded explanation for the following priority Rules:

- Rule 4 — service
- Rule 6 — applications
- Rule 17 — summons
- Rule 19 — notice of intention to defend
- Rule 22 — plea
- Rule 35 — discovery, inspection and production of documents
- Rule 37 — pre-trial conference
- Rule 39 — trial
- Rule 42 — variation and rescission of orders
- Rule 45 — execution
- Rule 49 — civil appeals from the High Court

Rule 18 (pleadings generally) and Rule 4A (delivery of documents) should be included where necessary to explain the listed Rules accurately. Rule 1A and Rule 1B should be referenced when discussing e-Justice or electronic filing.

Each explanation must use the following structure, adapting only where a section genuinely does not apply:

1. **In a nutshell:** a short, accurate explanation in ordinary language.
2. **Why this Rule exists:** the procedural purpose.
3. **When it may become relevant:** typical procedural context, not advice that it applies to a particular visitor.
4. **What it broadly deals with:** principal stages, documents or concepts, without fabricating a complete checklist.
5. **What it does not mean:** common misconceptions and important boundaries.
6. **Related Rules:** direct links to relevant indexed Rules.
7. **Source and version:** applicable Gazette instrument(s), effective date where verified, base-source status and any transcription/coverage limitation.
8. **Further reading:** relevant glossary entries or existing guide sections.

Explanations must distinguish the Rule's actual requirements from practical examples. Avoid asserting that a document is invariably required where the Rule or context admits alternatives. Do not reproduce long passages of copyrighted source text; summarise and link to the official source.

**Implementation approach:** prefer a data-driven explanation dataset (for example, a dedicated JSON file) rendered by the existing JavaScript architecture. Keep content separate from presentation. Use stable Rule identifiers and explicit source metadata. If the existing architecture makes a separate data file needlessly complex, a small set of semantic HTML sections is acceptable; document the choice.

### Work package B — Document and event orientation

Add a compact public-facing guide that helps visitors recognise common procedural situations, such as:

- receiving a summons;
- receiving a notice of motion or application papers;
- receiving a notice of intention to defend;
- being asked to deliver a plea or other pleading;
- receiving a discovery request or notice;
- being notified of a pre-trial conference or trial;
- receiving a judgment or court order;
- receiving documents concerning execution;
- considering whether an appeal or rescission process exists.

For each situation, provide:

- a neutral explanation of what the document/event generally is;
- what procedural stage it commonly relates to;
- the Rule(s) that are useful starting points;
- the primary-source links;
- a short list of information the visitor should identify from their own documents (for example, the court, case number, document title, date and any stated response period), without asking them to disclose personal information to the site;
- a clear statement that the document itself, applicable Rules, orders and directives must be checked.

Do not prescribe a filing, response, defence, application or litigation strategy. Do not tell a visitor that they have a particular number of days unless the exact provision and all relevant assumptions are verified and the explanation is explicitly framed as general information. The preferred treatment is to direct the reader to the source and urge prompt verification where a time limit may be running.

### Work package C — Improve the situation finder

Extend the existing situation finder so that its results provide more useful orientation, not merely a list of Rule numbers.

Requirements:

- Reuse the existing situation-finder control and result area.
- Add or refine routes for the situations in Work Package B.
- Each result should show a concise explanation, relevant Rule links, and an adjacent source link.
- Clearly distinguish action proceedings, application proceedings, post-judgment processes and criminal-procedure material.
- Include an explicit route for electronic filing/delivery that explains the limited applicability of the e-Justice system and points to Rules 1A, 1B, 4A and 62 as appropriate, subject to source verification.
- Keep the existing natural-language Rule search and URL query support working.
- Do not create a long questionnaire or collect case facts.

### Work package D — Navigation and cross-linking

Make the new material discoverable without cluttering the site.

- Add one clearly named navigation entry, such as **Understand common court documents** or **Common situations**.
- Link Rule explanations from the Rule directory cards.
- Link relevant glossary terms to the corresponding explanation or Rule.
- Link the civil-case journey to the new explanations where helpful.
- Keep technical research and formalisation content available but subordinate to the public learning path.
- Preserve existing anchors, query parameters, menu keyboard behaviour and mobile navigation.

### Work package E — Source and content audit

Before publishing each explanation:

- inspect the relevant Rule in the supplied source and all later amendment instruments recorded in `AMENDMENT_REGISTER.md`;
- inspect the official Gazette PDF where text extraction, layout or amendment effect is uncertain;
- check commencement dates and whether the amendment is operative;
- identify related Rules and cross-references;
- check whether relevant practice directives or division-specific variations materially qualify the explanation;
- mark gaps where source material is incomplete or a current consolidated text cannot be verified.

Do not silently treat the historical base consolidation as current. Where the source is incomplete, the explanation must say so and link to the best available official instrument. Do not mark an explanation as source-verified merely because a catalogue entry exists.

Add a compact content provenance record for each explanation: Rule identifier, source documents/URLs, relevant amendment dates, review date, and known limitations. This can live in the data file or a small maintenance document.

## 4. Out of scope

The following are explicitly excluded from this workstream:

- Full consolidation or legal validation of every Uniform Rule and subrule.
- Completion of the Lean formalisation or expansion of its theorem coverage.
- Deadline calculation, calendaring, reminders or case-specific procedural recommendations.
- Document generation, pleading templates, legal forms completion or automated filing.
- User accounts, case uploads, storage of personal/legal documents or collection of sensitive case information.
- Legal chatbot, AI case assessment or automated legal advice.
- Backend/API/database, framework migration, paid services or third-party analytics.
- Rewriting the entire website visual identity.
- Treating consultation proposals as enacted law.
- Replacing official source links with unofficial summaries.

Record worthwhile discoveries outside scope in a concise follow-up list; do not allow them to derail the deliverables above.

## 5. User experience and content quality

The site should help a visitor answer these questions quickly:

1. What kind of procedural event or document am I looking at?
2. What stage of a case does it usually relate to?
3. Which Rule(s) should I read first?
4. Where is the authoritative source?
5. What must I verify in my own document or court record?

Use short paragraphs, descriptive headings, restrained callouts and useful cross-links. Avoid walls of text, unexplained Latin, unexplained abbreviations and generic statements that merely repeat a Rule heading.

Do not use frightening or overconfident language. Where a missed time limit may have consequences, say so plainly and direct the visitor to prompt verification with an appropriately qualified source.

Maintain the site's existing visual language and responsive behaviour. New components should feel native to the current site rather than bolted on.

## 6. Technical implementation requirements

- Preserve the static GitHub Pages deployment model.
- No runtime dependencies or external JavaScript libraries unless a demonstrable need is documented and the dependency is proportionate.
- Keep content data structured and validated.
- Escape all data-derived text before inserting it into HTML; do not introduce unsafe `innerHTML` interpolation.
- Use semantic elements and stable, unique IDs.
- Ensure all interactive controls have accessible names and keyboard support.
- Preserve the existing `?q=` and `?rule=` behaviour.
- Avoid duplicate fetches; reuse the existing shared index/data loading path where practical.
- Provide meaningful empty/error states if content data cannot be loaded.
- Ensure the page remains usable with JavaScript disabled for core explanatory content, or explicitly document the progressive-enhancement boundary and retain a useful fallback.
- Do not add large assets or fonts without a clear performance benefit.

## 7. Verification and acceptance criteria

The workstream is complete only when all of the following are satisfied.

### Content correctness

- [x] All twelve priority Rules have complete explanations using the prescribed structure, with the six prescribed sections present in every explanation.
- [ ] Each explanation has traceable primary-source references and a review date.
- [x] Relevant Gazette amendments and commencement dates are represented in the affected Rule explanations, including GN R.6975 and GN R.7532.
- [x] No proposal is described as enacted law; the December 2026 Rule 1/4 service proposal is expressly labelled consultation-only.
- [x] Explanations do not invent omitted source text, deadlines, tariffs, exceptions or legal consequences; each is expressly bounded as an orientation summary.
- [x] Action and application procedure are distinguished in the explanations and journey map.
- [x] Known source and scope limitations are stated in the explanations; primary-source completeness and independent legal review remain open.

### Public usability

- [ ] Each document/event scenario in Work Package B has a useful orientation route.
- [ ] Situation finder results show explanation, relevant Rules and source links.
- [ ] New content is reachable from navigation, Rule cards and relevant glossary/journey links.
- [ ] A reader can move from plain-language guidance to the official source in one or two interactions.
- [ ] Existing search, query parameters, filters and Schedule catalogue still work.
- [ ] Mobile layout remains readable and usable.

### Accessibility and technical quality

- [ ] No duplicate HTML IDs or broken internal anchors.
- [ ] All controls have accessible names; result updates are announced appropriately.
- [ ] Keyboard-only navigation works, including the popup menu and all new controls.
- [ ] Visible focus and adequate contrast are retained.
- [ ] No unsafe data-to-HTML interpolation is introduced.
- [ ] JavaScript syntax and structured data validation pass.
- [ ] Existing CI workflows pass.
- [ ] No new runtime or build dependency is introduced without documented justification.

### Release

- [ ] Update `WEBSITE.md` with the new content architecture, source-review process and maintenance instructions.
- [ ] Update `README.md` only if its description of the public site becomes materially inaccurate.
- [ ] Add a concise completion record: delivered scope, source-review limitations, tests run and known follow-up items.
- [ ] Verify the GitHub Pages deployment workflow succeeds for the completed commit.
- [ ] Do not claim visual or live-site verification unless the published page was actually retrieved and inspected.

## 8. Suggested implementation sequence

Work in coherent batches; do not stop for user approval after each small change.

1. **Source audit and content model:** inspect the source files and amendment register for the twelve priority Rules; define the explanation schema and provenance fields.
2. **Write and verify explanations:** complete the content before building elaborate UI. Resolve or explicitly record source uncertainties.
3. **Render and cross-link:** implement the explanation presentation, Rule-card links, glossary links and navigation.
4. **Document/event orientation:** add the common document/event guide and connect it to the situation finder.
5. **Accessibility and regression:** test keyboard use, mobile layout, search, filters, anchors and no-JavaScript fallback.
6. **Documentation and release:** update maintenance documentation, run CI, deploy and verify the deployment result.

The agent should maintain a short progress ledger in `docs/PUBLIC_GUIDE_WORKSTREAM_PROGRESS.md`, updating it at meaningful milestones rather than producing play-by-play commentary.

## 9. Agent operating instructions

- Work directly on `main`; do not create a branch or pull request unless explicitly instructed by the repository owner.
- Inspect the current repository state before editing. Do not overwrite unrelated or newer work.
- Complete the entire scoped workstream before reporting back; do not ask the owner to test every intermediate update.
- Test the implementation independently and fix defects found.
- Do not broaden scope into the Lean model or unrelated repository refactoring.
- Do not claim legal correctness, exhaustive currency or full consolidation. Be exact about what was checked and what remains uncertain.
- Keep the final report concise: commit, delivered features, tests, deployment result and any genuine unresolved limitations.

## 10. Definition of done

A member of the public who arrives without knowing the Rules can use the site to orient themselves around common court documents and procedural events, understand the broad purpose of the priority Rules, follow links to the relevant primary sources, and recognise when the available information is insufficient to draw a case-specific conclusion.

The result should be a materially more useful public guide, achieved with the existing static-site architecture and modest maintenance overhead.
