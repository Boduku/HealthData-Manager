# HealthData_Manager
# Master Open-Issue Register

**Document ID:** HDM-CAR-OIR-D1-001
**Version:** 0.3
**Date:** 17 December 2026
**Status:** Revised Draft for Review and Approval
**Approval authority:** User
**Classification:** Design and architecture review
**Parent document:** HDM-CAR-OIR-001 v0.1

---

## 1. Purpose

This register provides a controlled inventory of outstanding design and architecture issues associated with the approved cross-area decisions CRD-001 through CRD-012 and their shared verification dependencies.

It establishes:

1. Traceability to originating decisions and preliminary architecture references.
2. Separation of original issue identifiers from newly assigned tracking identifiers.
3. Identification of cross-area dependencies.
4. Explicit treatment of incomplete or unverified historical records.
5. A consistent status and resolution lifecycle.
6. A controlled basis for subsequent issue-resolution proposals.

This document is an issue-management register. It does not independently resolve or approve any outstanding issue.

## 2. Governing baseline

The register is governed by the following approved design baselines:

- Shared Verification Requirements SVR-001 through SVR-091, covering Areas 1–8.
- CRD-001 through CRD-012.
- Cross-area consistency findings CR-001 through CR-007.
- Preliminary architecture issues PR-001 through PR-014, subject to reconciliation against authoritative records.

All twelve CRD decisions have received formal design approval.

The approval of these decisions does not mean that their outstanding issues have been resolved.

## 3. Identifier governance

Three identifier categories must remain distinct.

### 3.1 Original identifiers

These are identifiers already established in their originating records.

Examples:

- CRD-006-O1
- CRD-012-O12
- PR-001
- CR-001

Original identifiers must not be renamed or replaced.

### 3.2 New register tracking identifiers

Where an original issue identifier is unavailable, this register may assign a new tracking identifier using the following format:

`D1-[SOURCE]-P[NUMBER]`

Examples:

- D1-CRD002-P01
- D1-CRD003-P01
- D1-CRD005-P01

The prefix P identifies a provisional register entry.

These identifiers are administrative tracking references. They are not original decision identifiers and must not be represented as such.

### 3.3 Historical decision identifiers

Historical Decisions 2.1.3.493–2.1.3.546 remain unrecovered.

No new tracking identifier may be presented as a recovered historical decision.

## 4. Issue status definitions

| Status | Definition |
|---|---|
| OPEN | The issue is outstanding and awaits resolution. |
| SOURCE VERIFICATION PENDING | The original record or exact issue wording requires verification. |
| UNDER ANALYSIS | Dependencies and implications are being examined. |
| PROPOSED RESOLUTION | A resolution has been drafted but not approved. |
| APPROVED RESOLUTION | The proposed resolution has received formal approval. |
| CLOSED | The approved resolution has passed the required reconciliation checks. |
| DEFERRED | The issue has been explicitly retained for a later stage. |

An issue may have both an OPEN resolution status and a SOURCE VERIFICATION PENDING evidence status.

## 5. CRD-specific issue inventory

### 5.1 CRD-001: Submission Identity and Idempotency

**Approved baseline:** Version 0.2
**Approval date:** 17 December 2026
**Approval comments:** None.

The approved decision is recorded as retaining twelve outstanding issues.

The following seven outstanding subjects are recoverable from the available decision summary:

| Tracking reference | Outstanding subject | Status |
|---|---|---|
| D1-CRD001-P01 | Exact identity-generation mechanism | OPEN |
| D1-CRD001-P02 | Submission identity amendment policy | OPEN |
| D1-CRD001-P03 | Detailed identifier cardinality | OPEN |
| D1-CRD001-P04 | Protected-information comparison rules | OPEN |
| D1-CRD001-P05 | Whether a separate rejection-submission identifier is always necessary | OPEN |
| D1-CRD001-P06 | Idempotency retention period | OPEN |
| D1-CRD001-P07 | Implementation enforcement | OPEN |

**Historical inventory gap:**

The approved decision summary confirms twelve outstanding issues, but the complete original twelve issue identifiers and wording are not available in the current verified source set.

Five issue records therefore remain unenumerated pending source verification.

They must not be invented, inferred or silently replaced by the seven subjects above.

**Status:** Partial inventory; source verification pending.

### 5.2 CRD-002: Overall Verification State Model

**Approved baseline:** Version 0.2
**Approval date:** 17 December 2026
**Approval comments:** None.

The following subjects require further resolution:

| Tracking reference | Outstanding subject | Status |
|---|---|---|
| D1-CRD002-P01 | Exact submission-level state vocabulary and transition matrix | OPEN |
| D1-CRD002-P02 | Conditions and authority for reassessing previous failures | OPEN |
| D1-CRD002-P03 | Concurrent verification-attempt handling | OPEN |
| D1-CRD002-P04 | Final mapping between individual attempt outcomes and overall submission state | OPEN |

These are provisional register entries, not verified original CRD-002 issue identifiers.

**Status:** Subject inventory established; original issue numbering and exact wording require source verification.

### 5.3 CRD-003: Protected-Information Field Catalogue

**Approved baseline:** Version 0.2
**Approval date:** 17 December 2026
**Approval comments:** None.

| Tracking reference | Outstanding subject | Status |
|---|---|---|
| D1-CRD003-P01 | Exact protected-information field definitions | OPEN |
| D1-CRD003-P02 | Mandatory and optional fields for each submission type | OPEN |
| D1-CRD003-P03 | Identity, origin and classification details | OPEN |
| D1-CRD003-P04 | Treatment of evidence references | OPEN |
| D1-CRD003-P05 | Field amendment and immutability policy | OPEN |

These are provisional tracking references. Original issue identifiers and exact wording remain subject to source verification.

### 5.4 CRD-004: Canonicalisation Standard and Version Governance

**Approved baseline:** Version 0.2
**Approval date:** 17 December 2026
**Approval comments:** None.

| Tracking reference | Outstanding subject | Status |
|---|---|---|
| D1-CRD004-P01 | Field-specific numeric constraints | OPEN |
| D1-CRD004-P02 | Unicode and application-specific value semantics | OPEN |
| D1-CRD004-P03 | Mandatory preservation of canonical bytes | OPEN |
| D1-CRD004-P04 | Canonicalisation conformance testing | OPEN |
| D1-CRD004-P05 | Handling unsupported historical versions | OPEN |

These are provisional tracking references. Original issue identifiers and exact wording remain subject to source verification.

### 5.5 CRD-005: Historical Key Trust and Verification Policy

**Approved baseline:** Version 0.2
**Approval date:** 17 December 2026
**Approval comments:** None.

| Tracking reference | Outstanding subject | Status |
|---|---|---|
| D1-CRD005-P01 | Authority for exceptional historical key use | OPEN |
| D1-CRD005-P02 | Evidence concerning the time of suspected key compromise | OPEN |
| D1-CRD005-P03 | Treatment of submissions generated during suspected compromise | OPEN |
| D1-CRD005-P04 | Historical key and evidence retention periods | OPEN |
| D1-CRD005-P05 | Handling permanently unavailable or destroyed keys | OPEN |
| D1-CRD005-P06 | Independent assurance and historical trust-decision criteria | OPEN |

These are provisional tracking references. Original issue identifiers and exact wording remain subject to source verification.

### 5.6 CRD-006: Verification, Recovery and Quarantine Transition Rules

**Approved baseline:** Version 0.8
**Approval date:** 17 December 2026
**Approval comments:** None.

| Original issue ID | Outstanding issue | Status |
|---|---|---|
| CRD-006-O1 | Complete submission-state vocabulary and transition matrix | OPEN |
| CRD-006-O2 | Transition authorities and delegation | OPEN |
| CRD-006-O3 | Reassessment following cryptographic failure | OPEN |
| CRD-006-O4 | Recovery during active quarantine | OPEN |
| CRD-006-O5 | Retry limits and backoff policy | OPEN |
| CRD-006-O6 | Escalation requirements | OPEN |
| CRD-006-O7 | Permanent restriction and final disposition | OPEN |
| CRD-006-O8 | Verification and processing-history relationships | OPEN |
| CRD-006-O9 | Evidence required for quarantine release | OPEN |
| CRD-006-O10 | Recovery involving revoked or compromised keys | OPEN |
| CRD-006-O11 | Concurrent verification attempts | OPEN |
| CRD-006-O12 | Transaction boundaries | OPEN |

### 5.7 CRD-007: Audit Event Catalogue and Governance
Approved baseline: Version 0.2
Approval date: 17 December 2026
Approval comments: None.

The approved CRD-007 decision is recorded as retaining twelve outstanding issues. However, the exact original issue identifiers and their individual wording have not yet been independently verified against the authoritative approved decision record.

The following entries are therefore provisional administrative tracking references. They identify the outstanding subjects recorded in the current reconciliation material and must not be represented as verified original CRD-007 issue identifiers.
Provisional tracking reference	Outstanding subject	Status
D1-CRD007-P01	Final event catalogue and mandatory-event classification	OPEN
D1-CRD007-P02	Event vocabulary	OPEN
D1-CRD007-P03	Mandatory and conditional event attributes	OPEN
D1-CRD007-P04	Actor identity requirements	OPEN
D1-CRD007-P05	Timestamp and event ordering	OPEN
D1-CRD007-P06	Relationship cardinality	OPEN
D1-CRD007-P07	Access and disclosure governance	OPEN
D1-CRD007-P08	Retention and archival coordination	OPEN
D1-CRD007-P09	Incomplete or delayed audit events	OPEN
D1-CRD007-P10	Reconciliation with CRD-010	OPEN
D1-CRD007-P11	Reconciliation with CRD-012	OPEN
D1-CRD007-P12	Remaining audit governance requirements	OPEN
Inventory status: Twelve outstanding subjects are recorded. Exact original issue numbering and wording remain subject to source verification.

The provisional references must not replace or be presented as recovered original identifiers. If the authoritative approved CRD-007 record becomes available, the provisional references must be reconciled against it, with the original identifiers and wording preserved where verified.

### 5.8 CRD-008: Evidence and Key-Retention Coordination

**Approved baseline:** Version 0.2
**Approval date:** 17 December 2026
**Approval comments:** None.

| Original issue ID | Outstanding issue | Status |
|---|---|---|
| CRD-008-O1 | Exact evidence retention periods | OPEN |
| CRD-008-O2 | Historical key availability periods | OPEN |
| CRD-008-O3 | Authority for exceptional revoked or compromised key use | OPEN |
| CRD-008-O4 | Evidence storage and technical integrity architecture | OPEN |
| CRD-008-O5 | Evidence relationship cardinalities | OPEN |
| CRD-008-O6 | Archival formats and long-term reproducibility | OPEN |
| CRD-008-O7 | Retrieval and disclosure approval authorities | OPEN |
| CRD-008-O8 | Permanent evidence loss and final disposition | OPEN |
| CRD-008-O9 | Preservation-hold authority and review | OPEN |
| CRD-008-O10 | Coordinated key destruction and evidence disposal | OPEN |
| CRD-008-O11 | Historical verification when the original key is unavailable | OPEN |
| CRD-008-O12 | Independent evidence-integrity assessment | OPEN |

### 5.9 CRD-009: Rejection, Verification and Processing-History Relationships

**Approved baseline:** Version 0.1
**Approval date:** 17 December 2026
**Approval comments:** None.

| Original issue ID | Outstanding issue | Status |
|---|---|---|
| CRD-009-O1 | Submission-to-transition-request cardinality | OPEN |
| CRD-009-O2 | Whether a rejection-submission ID is always necessary | OPEN |
| CRD-009-O3 | Rejection-submission-to-rejection-record cardinality | OPEN |
| CRD-009-O4 | Repeated observations versus distinct rejection occurrences | OPEN |
| CRD-009-O5 | Verification attempts versus verification-history records | OPEN |
| CRD-009-O6 | Submission-level state and history relationship | OPEN |
| CRD-009-O7 | Integrity-failure events versus quarantine records | OPEN |
| CRD-009-O8 | Evidence-reference cardinality and ownership | OPEN |
| CRD-009-O9 | Processing history versus transition-request history | OPEN |
| CRD-009-O10 | Concurrency and transaction boundaries | OPEN |
| CRD-009-O11 | Historical relationships during archival and recovery | OPEN |
| CRD-009-O12 | Database and application enforcement authority | OPEN |

### 5.10 CRD-010: Transaction Boundaries and Concurrency Handling

**Approved baseline:** Version 0.1
**Approval date:** 17 December 2026
**Approval comments:** None.

| Original issue ID | Outstanding issue | Status |
|---|---|---|
| CRD-010-O1 | Exact transaction boundaries | OPEN |
| CRD-010-O2 | Mandatory audit persistence and failure handling | OPEN |
| CRD-010-O3 | Identical-submission concurrency | OPEN |
| CRD-010-O4 | Conflicting submissions | OPEN |
| CRD-010-O5 | Concurrent verification attempts | OPEN |
| CRD-010-O6 | Duplicate versus distinct rejection occurrences | OPEN |
| CRD-010-O7 | Quarantine, investigation and release concurrency | OPEN |
| CRD-010-O8 | Evidence preservation, archival and disposal concurrency | OPEN |
| CRD-010-O9 | Key lifecycle and historical verification concurrency | OPEN |
| CRD-010-O10 | Isolation and locking policy | OPEN |
| CRD-010-O11 | External-service coordination and recovery | OPEN |
| CRD-010-O12 | Database and application enforcement authority | OPEN |

### 5.11 CRD-011: Escalation and Notification Policy

**Approved baseline:** Version 0.1
**Approval date:** 17 December 2026
**Approval comments:** None.

| Original issue ID | Outstanding issue | Status |
|---|---|---|
| CRD-011-O1 | Final severity definitions and classification | OPEN |
| CRD-011-O2 | Exact escalation thresholds | OPEN |
| CRD-011-O3 | Notification recipients and role governance | OPEN |
| CRD-011-O4 | Response, acknowledgement and resolution timelines | OPEN |
| CRD-011-O5 | Notification channels and delivery assurance | OPEN |
| CRD-011-O6 | Failed notification and alternate escalation | OPEN |
| CRD-011-O7 | Compromised or revoked key escalation | OPEN |
| CRD-011-O8 | Evidence loss and integrity escalation | OPEN |
| CRD-011-O9 | Retry exhaustion and prolonged unavailability | OPEN |
| CRD-011-O10 | Quarantine, investigation and release escalation authority | OPEN |
| CRD-011-O11 | Incident closure and unresolved-event review | OPEN |
| CRD-011-O12 | Integration with audit, monitoring and operational governance | OPEN |

### 5.12 CRD-012: Database and Application Security Authority

**Approved baseline:** Version 0.1
**Approval date:** 17 December 2026
**Approval comments:** None.

| Original issue ID | Outstanding issue | Status |
|---|---|---|
| CRD-012-O1 | Exact application/database responsibility matrix | OPEN |
| CRD-012-O2 | Privileged-operation authority catalogue | OPEN |
| CRD-012-O3 | Role and permission governance | OPEN |
| CRD-012-O4 | Service identity and machine-to-machine authority | OPEN |
| CRD-012-O5 | Separation-of-duties and compensating controls | OPEN |
| CRD-012-O6 | Database enforcement and application authorisation boundaries | OPEN |
| CRD-012-O7 | Emergency and exceptional access governance | OPEN |
| CRD-012-O8 | Audit administration and independent oversight | OPEN |
| CRD-012-O9 | Secrets-management and cryptographic-operation permissions | OPEN |
| CRD-012-O10 | Security restriction and fail-safe enforcement | OPEN |
| CRD-012-O11 | Access review, revocation and privilege lifecycle | OPEN |
| CRD-012-O12 | Technical enforcement and implementation authority | OPEN |

## 6. Preliminary architecture issue inventory

The following issues originate from HDM-ARCH-PR-001, Version 0.1.

They remain a separate source inventory until their relationships with CRD-specific issues have been verified.

| Original reference | Issue | Status |
|---|---|---|
| PR-001 | Submission ID versus transition-request idempotency ID | OPEN |
| PR-002 | Repeated rejection observations versus distinct occurrences | OPEN |
| PR-003 | Protected schema and NULL/absent/empty semantics | OPEN |
| PR-004 | Optional verification-attempt references | OPEN |
| PR-005 | Verification states and attempt history | OPEN |
| PR-006 | Key rotation, revocation, compromise and historical retirement | OPEN |
| PR-007 | Transaction boundaries for rejection and audit | OPEN |
| PR-008 | Concurrency for identical and conflicting submissions | OPEN |
| PR-009 | Retention, archival and deletion | OPEN |
| PR-010 | Classification governance and versioning | OPEN |
| PR-011 | Evidence storage, integrity and retrieval | OPEN |
| PR-012 | Alert thresholds and operational escalation | OPEN |
| PR-013 | Transition-processing history reconciliation | OPEN |
| PR-014 | Database function authority and application permissions | OPEN |

### 6.1 Candidate cross-references

The following mappings are proposed for investigation only. They do not establish that the issues are identical or may be merged.

| PR reference | Candidate related decisions | Mapping status |
|---|---|---|
| PR-001 | CRD-001, CRD-009 | Provisional |
| PR-002 | CRD-009 | Provisional |
| PR-003 | CRD-003, CRD-004 | Provisional |
| PR-004 | CRD-002, CRD-006, CRD-009 | Provisional |
| PR-005 | CRD-002, CRD-006 | Provisional |
| PR-006 | CRD-005, CRD-008 | Provisional |
| PR-007 | CRD-007, CRD-010 | Provisional |
| PR-008 | CRD-001, CRD-009, CRD-010 | Provisional |
| PR-009 | CRD-008, CRD-007 | Provisional |
| PR-010 | CRD-003, CRD-004 | Provisional |
| PR-011 | CRD-008 | Provisional |
| PR-012 | CRD-011 | Provisional |
| PR-013 | CRD-009, CRD-010 | Provisional |
| PR-014 | CRD-010, CRD-012 | Provisional |

No PR issue may be closed merely because a similar CRD issue has been identified.

## 7. Cross-area consistency findings

The following findings remain part of the reconciliation inventory.

| Reference | Subject | Related areas | Status |
|---|---|---|---|
| CR-001 | Verification outcomes and attempt states | Areas 1, 5, 6 | OPEN |
| CR-002 | Canonical representation and cryptographic evidence | Areas 2, 3, 8 | OPEN |
| CR-003 | Key lifecycle and historical verification | Areas 3, 4, 8 | OPEN |
| CR-004 | Retry and integrity failure | Areas 5, 6, 7 | OPEN |
| CR-005 | Recovery, quarantine and release | Areas 6, 7 | OPEN |
| CR-006 | Audit history and operational logs | Areas 1, 5, 6, 7, 8 | OPEN |
| CR-007 | Evidence retention and key lifecycle | Areas 4, 8 | OPEN |

These findings must be reconciled with the individual CRD issue records. They are not additional original decision issues.

## 8. Inventory completeness assessment

The register currently contains:

| Inventory category | Recorded position |
|---|---|
| CRD-001 | Twelve outstanding issues reported; seven subjects identified; five records require source recovery |
| CRD-002 | Four provisional subject entries; original issue numbering requires verification |
| CRD-003 | Five provisional subject entries; original issue numbering requires verification |
| CRD-004 | Five provisional subject entries; original issue numbering requires verification |
| CRD-005 | Six provisional subject entries; original issue numbering requires verification |
| CRD-006 | Twelve original issue identifiers |
| CRD-007 | Twelve outstanding subjects recorded under provisional D1 tracking references; original issue numbering and exact wording require source verification |
| CRD-008 | Twelve original issue identifiers |
| CRD-009 | Twelve original issue identifiers |
| CRD-010 | Twelve original issue identifiers |
| CRD-011 | Twelve original issue identifiers |
| CRD-012 | Twelve original issue identifiers |
| Preliminary architecture | Fourteen PR references |
| Cross-area consistency | Seven CR findings |

These figures must not be added together and represented as a unique issue count.

The inventories overlap, and the provisional entries for CRD-002 through CRD-005 have not yet been reconciled with their original issue numbering.

**Completeness status: PARTIAL.**

The register is a controlled working inventory, not a declaration that all outstanding issues have been recovered.

## 9. Historical decision preservation

Decisions 2.1.3.493–2.1.3.546 remain unrecovered historical decisions.

The following restrictions apply:

1. Their original wording must not be reconstructed as historical fact without evidence.
2. New SVR requirements must retain their new identifiers.
3. CRD identifiers must not be presented as replacements for historical decision IDs.
4. Any recovered original record must be checked for approval status, date, authority, amendments and superseding decisions.
5. A provisional cross-reference must not be treated as proof of historical correspondence.

## 10. Issue-resolution governance

Every issue must follow this sequence:

1. Verify its source and original wording.
2. Confirm its identifier and approval history.
3. Identify affected decisions and dependencies.
4. Analyse the issue and its implications.
5. Prepare a recommended resolution.
6. Present the proposal for formal review.
7. Record the exact user decision and comments.
8. Reconcile the approved resolution against related decisions.
9. Close the issue only after the required consistency checks.

An issue may not be closed solely because a proposal has been drafted or discussed.

## 11. Recommended reconciliation priority

| Priority | Issue family | Reason |
|---|---|---|
| P1 | Identity, idempotency and record relationships | Foundational to submission integrity and history |
| P2 | Verification states, protected fields and canonicalisation | Foundational to reliable verification |
| P3 | Historical key trust and evidence preservation | Required for historical verification and trust |
| P4 | Recovery, quarantine and release authority | Required to prevent unsafe recovery and unauthorised processing |
| P5 | Transactions, concurrency and audit | Required for consistent persistence and accountability |
| P6 | Escalation and operational security governance | Completes operational controls |

The recommended starting point is P1, involving CRD-001, CRD-009 and the relevant PR issues.

## 12. Revision history

| Version | Description | Status |
|---|---|---|
| 0.1 | Initial master open-issue inventory. | Returned for revision |
| 0.2 | Reorganised issue traceability; distinguished original and provisional identifiers; expanded CRD-006–CRD-012 inventories; separated PR and CR findings; documented incomplete source records and inventory limitations. | Draft for Review and Approval |
| 0.3 | Corrected CRD-007 issue traceability using provisional administrative tracking references; retained twelve outstanding subjects and explicitly documented the source-verification gap. | Revised Draft for Review and Approval |

## 13. Approval boundary

Approval of this register establishes an issue-management baseline only.

It does not:

- Approve any proposed issue resolution.
- Declare the consolidated architecture complete.
- Recover missing historical decisions.
- Authorise editing of previously approved source documents.
- Authorise Django model implementation.
- Authorise PostgreSQL schema, role, function or constraint changes.
- Authorise application or security configuration changes.
- Authorise database migrations.

All such activities require their own applicable formal approval.

## 14. Conclusion

Version 0.3 provides a more controlled and traceable master issue inventory.

It preserves the approved CRD decisions, identifies the known outstanding subjects, separates preliminary architecture issues from decision-specific issues, and explicitly records gaps in historical source verification.

The register must remain open to correction as authoritative records are recovered and cross-area relationships are verified.
