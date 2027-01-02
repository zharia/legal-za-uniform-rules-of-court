# Rule 63 — authentication of foreign-executed documents

**Status:** Partial; source-to-predicate reconciliation checkpoint  
**Permitted source:** `Uniform-Rules-of-Court.md`, Rule 63, lines 5846–5915  
**Source restriction:** This reconciliation uses only the supplied Rule text. It does not import the contents of the Hague Convention, the Justices of the Peace and Commissioners of Oaths Act, the Defence Act, or any foreign law.

## Clause-to-model map

| Rule text | Model representation | Disposition / open boundary |
|---|---|---|
| 63(1), definition of “document” | `Rule63DocumentKind` enumerates deed, contract, power of attorney, affidavit, solemn/attested declaration and other writing; `Rule63DocumentDefinitionCompliant` excludes affidavits and solemn/attested declarations purporting to have been made before a section 8 officer. | The officer's statutory description remains opaque because the referenced Act is not imported. The phrase “unless inconsistent with the context” remains a source-interpretation boundary. |
| 63(1), definition of “authentication” | Authentication is represented as verification-route facts; the document's own kind and the authenticator's separate signature are distinct fields. | The source's signature-verification definition is represented at the rule level; certificate substructure and source-specific proof remain open. |
| 63(2)(a)–(f) | `Rule63RecognisedAuthenticationRoute` and `Rule63AuthenticationSufficient`. | The six listed routes are represented separately: South African diplomatic/consular official; specified UK consular official; foreign-government authority; certified foreign-authorised person; listed foreign notary; and commissioned SADF officer for a document executed by a person on active service. Route identity is modelled at the level of the Rule's listed categories, not foreign-law subtests. |
| 63(2), place, signature and seal | `authenticationAtForeignPlace`, `authenticatorSignsAuthentication`, and the seal/no-seal alternatives. | The ordinary subrule (2) route requires authentication at the foreign place, the authenticator's signature, and either the official seal or the prescribed no-seal certificate. |
| 63(2A) | `apostilleFromHagueConventionState` is a distinct alternative in `Rule63AuthenticationSufficient`. | The route overrides the ordinary subrule (2) place/signature/seal conditions, but it remains subject to the Rule 63(1) definition of “document”. The single proposition is opaque and records Convention-compliant authentication and Convention-party origin; no Convention procedure or country-status research is imported. |
| 63(3) | `authenticatorHasNoOfficialSeal` and `noSealFactCertifiedUnderSignature`. | Where the authenticator has no seal of office, the absence must be certified under that person's signature. This is a condition of the ordinary subrule (2) route, not an extra condition imposed on subrule (2A). |
| 63(4) | `Rule63CourtOrPublicOfficeAcceptancePower`. | The discretionary actual-signature acceptance power is scoped to a Rule 63 document executed outside the Republic for use within it. It is not a mandatory acceptance rule or a new ordinary authentication route. |
| 63(5) | `Rule63MagistratesPowerOfAttorneyExemption`. | The special route requires a document typed as a power of attorney, executed in Lesotho, Botswana or Swaziland for authority in magistrates' court proceedings in the Republic, duly signed and attested by two competent witnesses. The source's country wording is retained; no modernisation or foreign-law inference is made. |

## Regression evidence

The integrated Lean batch adds positive and negative examples for:
- an ordinary recognised route with a valid no-seal certificate;
- rejection of an ordinary no-seal route without the certificate;
- rejection where no ordinary authentication route is established;
- the Rule 63(5) power-of-attorney exception with and without the two-witness condition; and
- the Rule 63(2A) Convention route without importing the ordinary place, authenticator-signature or seal conditions.

The new witnesses protect the corrected override semantics, type the Rule 63(1) document definition, prevent the subrule (2A) and subrule (4) routes from bypassing the definition/scope boundaries, and reject an unsigned underlying document even where authentication or discretionary actual-signature acceptance would otherwise be available. The earlier implementation incorrectly conjoined ordinary subrule (2) formalities with subrule (2A); that defect has been corrected.

## Remaining work

- Complete the source/context interpretation of the “unless inconsistent with the context” qualification and the opaque section 8 officer reference without importing the referenced Act.
- The underlying document's purported signatory signature is now separately represented from the authenticator's signature and required by an integrated signed-document scope predicate, including the discretionary Rule 63(4) court/public-office acceptance route.
- Reconcile each listed category and the historic country wording against only the Gazette/source records already directly included in the repository's Uniform Rules source documentation.
- Add any further boundary witnesses justified by the supplied text, especially around the relationship between subrules (2), (2A), (3), (4) and (5).
- Obtain independent legal review after the repository's source-proof and completion-candidate gates are met.

**Completion status:** Rule 63 remains Partial. Passing Lean tests establish consistency of the encoded predicates, not legal completeness or proof of the referenced external instruments.


## Rule 63 underlying signature and authentication separation — 2 January 2027

Added `Rule63SignedDocumentScope`, which records the purported signatory's signature on the underlying document separately from the authenticator's signature. `Rule63SignedDocumentAuthenticationSufficient` requires both signed-document scope and a sufficient authentication route; `Rule63SignedDocumentCourtAcceptancePower` applies the same underlying-signature condition to the discretionary actual-signature acceptance route. Four witnesses accept a signed ordinarily authenticated document, reject an unsigned document, accept the court/public-office discretion for a signed document despite ordinary route formalities being absent, and reject that discretion for an unsigned document.

Code commit `1b1087f3aa754bc48263dba7d5ccbebddb49ee8d`; provenance commit `4d2dc6ef7e7c9d072ac7bcced20e26f5e1f07db3`. Lean/Pages validation pending. The “unless inconsistent with the context” interpretation, opaque section 8 officer dependency, source/version proof and independent review remain open.
