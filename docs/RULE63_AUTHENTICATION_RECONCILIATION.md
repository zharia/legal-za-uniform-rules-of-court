# Rule 63 — authentication of foreign-executed documents

**Status:** Partial; source-to-predicate reconciliation checkpoint  
**Permitted source:** `Uniform-Rules-of-Court.md`, Rule 63, lines 5846–5915  
**Source restriction:** This reconciliation uses only the supplied Rule text. It does not import the contents of the Hague Convention, the Justices of the Peace and Commissioners of Oaths Act, the Defence Act, or any foreign law.

## Clause-to-model map

| Rule text | Model representation | Disposition / open boundary |
|---|---|---|
| 63(1), definition of “document” | `Rule63ForeignDocumentAuthentication` is the operative fact record. | The definition's complete document-category taxonomy and its exclusion for specified affidavits/declarations are not yet represented as a typed document-kind model. The excluded category depends on an expressly named external Act; its contents remain opaque. |
| 63(1), definition of “authentication” | Authentication is represented as verification-route facts. | The supplied definition is verification of a signature. The model does not yet distinguish the signature on the underlying document from every signature used in the authentication certificate in a fully typed record. |
| 63(2)(a)–(f) | `Rule63RecognisedAuthenticationRoute` and `Rule63AuthenticationSufficient`. | The six listed routes are represented separately: South African diplomatic/consular official; specified UK consular official; foreign-government authority; certified foreign-authorised person; listed foreign notary; and commissioned SADF officer for a document executed by a person on active service. Route identity is modelled at the level of the Rule's listed categories, not foreign-law subtests. |
| 63(2), place, signature and seal | `authenticationAtForeignPlace`, `authenticatorSignsAuthentication`, and the seal/no-seal alternatives. | The ordinary subrule (2) route requires authentication at the foreign place, the authenticator's signature, and either the official seal or the prescribed no-seal certificate. |
| 63(2A) | `apostilleFromHagueConventionState` is a distinct alternative in `Rule63AuthenticationSufficient`. | The route is treated as overriding the ordinary subrule (2) place/signature/seal conditions, consistently with “Notwithstanding anything in this rule”. The single proposition is opaque and records only that the document is authenticated in accordance with the Convention and emanates from a Convention-party country. No Convention procedure or country-status research is imported. |
| 63(3) | `authenticatorHasNoOfficialSeal` and `noSealFactCertifiedUnderSignature`. | Where the authenticator has no seal of office, the absence must be certified under that person's signature. This is a condition of the ordinary subrule (2) route, not an extra condition imposed on subrule (2A). |
| 63(4) | `Rule63CourtOrPublicOfficeAcceptancePower` and `Rule63DiscretionaryActualSignatureAcceptanceCompliant`. | A court or public office may accept a document shown to its satisfaction to have been actually signed by the purported signatory. This is a discretionary alternative, not a mandatory acceptance rule and not a new ordinary authentication route. |
| 63(5) | `Rule63MagistratesPowerOfAttorneyExemption` and `Rule63ForeignDocumentExceptionsCompliant`. | The special route is confined to a power of attorney executed in Lesotho, Botswana or Swaziland for authority in magistrates' court proceedings in the Republic; it must appear duly signed and the signature attested by two competent witnesses. The source's country wording is retained; no modernisation or foreign-law inference is made. |

## Regression evidence

The integrated Lean batch adds positive and negative examples for:
- an ordinary recognised route with a valid no-seal certificate;
- rejection of an ordinary no-seal route without the certificate;
- rejection where no ordinary authentication route is established;
- the Rule 63(5) power-of-attorney exception with and without the two-witness condition; and
- the Rule 63(2A) Convention route without importing the ordinary place, authenticator-signature or seal conditions.

The last witness protects the corrected override semantics. The earlier implementation incorrectly conjoined the ordinary subrule (2) formalities with the subrule (2A) route. That defect has been corrected.

## Remaining work

- Type the Rule 63(1) document definition and exclusion without importing the referenced Act.
- Separate the underlying document signature from the authenticator's signature in the ordinary route.
- Reconcile each listed category and the historic country wording against only the Gazette/source records already directly included in the repository's Uniform Rules source documentation.
- Add any further boundary witnesses justified by the supplied text, especially around the relationship between subrules (2), (2A), (3), (4) and (5).
- Obtain independent legal review after the repository's source-proof and completion-candidate gates are met.

**Completion status:** Rule 63 remains Partial. Passing Lean tests establish consistency of the encoded predicates, not legal completeness or proof of the referenced external instruments.
