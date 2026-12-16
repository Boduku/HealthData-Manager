# Patient Module Design Review Findings Register

## 1. Document Control

| Field | Details |
|---|---|
| Document Title | Patient Module Design Review Findings Register |
| Referenced Design Document | `documentation/patient_module_design.md` |
| Review Date | 14 December 2026 |
| Register Status | Updated - F03, F05 and F06 Closed; F04 Resolved at Specification-Review Level; DR-01 Recorded |
| Findings Recorded | F03, F04, F05 and F06 |
| Design Decisions Recorded | DR-01 |
| Design Implementation | Not Authorised |
| Database Migration | Not Authorised |

## 2. Purpose

This register provides a separate record of findings identified during the broader review of the Patient Module design.

It records the finding, supporting evidence, agreed resolution and closure status without changing the master Patient Module design document.

The register is a review and tracking artifact. It does not independently approve the complete Patient Module specification.

## 3. Scope and Control Boundaries

1. Only findings supported by reviewed evidence and an established resolution shall be recorded as closed.
2. Findings not yet transferred and verified shall not be assigned a closure status through assumption.
3. Recording a finding as closed means that the identified design-level issue has been resolved within its stated scope.
4. Closure of an individual finding does not constitute approval of the entire Patient Module specification.
5. This register does not authorise Django model implementation, PostgreSQL schema changes, database migrations or application development.
6. The master design document remains the authoritative location for the approved design content.

## 4. Consolidated Findings

### F03 - Original Registrar Accountability

| Field | Record |
|---|---|
| Reference | F03 |
| Finding | Original Registrar Accountability |
| Classification | Design Gap |
| Resolution | Explicit `registered_by_id` accountability incorporated across five design sections. |
| Status | Closed - Design Level |
| Implementation | Not Authorised |
| Migration | Not Authorised |

#### 4.1 Original Finding

The reviewed Patient design required the registration action to be attributable to a registering User, but the entity design did not explicitly identify the original registering User through a dedicated Patient attribute.

#### 4.2 Approved Resolution

The design was amended to introduce `registered_by_id` as an explicit Patient attribute identifying the User who originally registered the Patient record.

The approved design establishes that:

1. Each Patient record must identify exactly one original registering User.
2. One User may be the original registrar for multiple Patient records.
3. The original registrar must be authenticated and authorised to register patients within the owning organisation.
4. Subsequent Patient updates must not replace the original registrar reference.
5. The original registrar reference represents the original registration action, not the most recent modifying User.
6. The referenced User account may be deactivated without invalidating the historical reference.
7. A referenced User account must not be physically deleted while the Patient registration reference exists.
8. Historical registration accountability must remain traceable.

#### 4.3 Evidence in the Master Design Document

The following five sections were included in the consolidated F03 evidence review:

| Design Section | Evidence | Verified Content |
|---|---|---|
| 4.2.1 Patient | Requirement 16; `registered_by_id` attribute; Approval Scope and formal approval record | Original registrar identification, authorisation and preservation during subsequent updates. |
| 4.3.1 Entity Relationship Specification | User-to-Patient (Original Registrar) relationship; line 1742 in the reviewed extraction | One-to-Many cardinality and exactly one original registering User per Patient. |
| 4.3.2 Relationship and Ownership Rules | Requirements 35–38 | Original registrar identification, distinction from subsequent modifiers, preservation and User deactivation/deletion rules. |
| 4.3.3 Relationship Integrity | Requirement 14 | Valid User reference, permitted deactivation and prohibition of physical deletion while referenced. |
| 4.4 Database Integrity Requirements | Patient Registration Accountability statement | Preservation of original registration attribution throughout the Patient record lifecycle. |

The consolidated read-only evidence extraction completed successfully. It reported no substantive contradiction across the five reviewed sections and confirmed that no document changes were made during that extraction.

#### 4.4 Closure Assessment

The original design gap is resolved at the design level.

The explicit `registered_by_id` attribute, relationship specification, ownership rules, referential integrity requirement and database integrity requirement provide a consistent design-level accountability mechanism.

**F03 is therefore recorded as Closed - Design Level.**

This closure is limited to the original registrar accountability finding. It does not approve the entire Patient Module specification or authorise implementation or migration.

### F04 - Patient Number Validation Rules

**Finding:** Patient-number validation rules lacked sufficient detail concerning permitted formats, whitespace handling, character rules, leading zeros, case sensitivity, length requirements and duplicate comparison behaviour.

**Classification:** Specification Gap

**Resolution:** The approved amendment to Deliverable 1.2, Section 3.3.2, defines the additional patient-number validation principles through Requirements 2, 8 and 9. The other requirements in the section were retained unchanged.

**Verification Evidence:**

1. The amended document is `documentation\approved_section3.txt`.
2. Section 3.3.2 begins at line 62; Section 3.3.3 begins at line 80.
3. Requirement 2 was revised to clarify that the patient number is a mandatory field for every patient record.
4. Requirement 8 explicitly prohibits empty values and values consisting entirely of whitespace.
5. Requirement 9 establishes organisation-specific rules for leading and trailing whitespace during validation, storage and duplicate checking, and prohibits silent alterations that change the assigned patient number.
6. A line-by-line comparison against the pre-amendment backup identified exactly three differing lines: 65, 71 and 72.
7. Both files contained 289 lines. No other line differences were identified.
8. The amended document was verified to have no UTF-8 BOM.

**Comparison Backup:** `documentation\approved_section3.txt.backup_F04_Final_20261214_105711`

**Resolution Status:** Resolved at Specification-Review Level.

**Document Approval Status:** Deliverable 1.2 remains Draft for Review. Formal approval remains pending.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

**Scope Boundary:** This resolution applies to the specified Deliverable 1.2 amendment only. The master design was not amended. No Django implementation or database migration was authorised by this resolution.

### F05 - Duplicate Detection Approval Terminology Inconsistencies

| Field | Record |
|---|---|
| Reference | F05 |
| Finding | Duplicate Detection Approval Terminology Inconsistencies |
| Classification | Design Consistency / Terminology Gap |
| Affected Document | `documentation/patient_module_design.md` |
| Affected Section | Section 4.2.4 - Duplicate Detection Supporting Entities |
| Status | Closed - Correction Applied and Verified |
| Resolution | Both authorised heading corrections applied and verified against the timestamped backup; exactly two heading substitutions confirmed. |
| Master Design Amendment | Authorised, Applied and Verified |
| Implementation | Not Authorised |
| Migration | Not Authorised |

#### 5.1 Original Finding

The review identified two headings in Section 4.2.4 whose terminology does not accurately communicate the approval status of the duplicate-detection design components.

The underlying approval records distinguish between the formally approved `PatientDuplicateReview` entity, which has limited approval, and the other proposed duplicate-detection entities.

However, the two headings could cause readers to interpret the approval scope incorrectly.

#### 5.2 Supporting Evidence

The following locations were inspected in the local master design document:

| Location | Existing Content | Finding |
|---|---|---|
| Section 4.2.4, line 852 | `Approved Entity Relationships and Cardinality` | The heading may imply that the complete relationship design under the supporting-entity section has received approval. |
| Section 4.2.4, line 930 | `Proposed Supporting Entity: PatientDuplicateReview` | The heading conflicts with the entity's separately recorded limited formal approval. |

The review also inspected the following approval and status records:

| Location | Evidence | Review Result |
|---|---|---|
| Section 4.2.4, lines 834–850 | Duplicate-detection entity approval clarification | Correctly distinguishes the limited approval of `PatientDuplicateReview` from the proposed status of the other three entities. |
| Section 4.3, lines 1932–1939 | Formal approval of Preliminary Entity Relationships | Formally approved within its documented relationship and cardinality scope. |
| Section 4.4, lines 2168–2175 | Database Integrity Requirements approval | Formal approval record retained and consistent with its stated scope. |
| Section 7.2, lines 2343–2364 | Formal approval summary | Correctly records the limited approval of `PatientDuplicateReview`. |
| Section 7.3, lines 2366–2377 | Outstanding design components | Correctly retains `PatientDuplicateCandidate`, `PatientDuplicateDetectionEvent` and `PatientDuplicateDetectionEvidence` as outstanding. |
| Section 7.4, lines 2379–2389 | Implementation restrictions | Continues to state that implementation and migration are not authorised. |

The line references above relate to the local document version inspected during this review. They may change if the master design is subsequently edited.

#### 5.3 Recommended Resolution

The following two heading replacements are recommended:

**Correction 1 - Relationship heading**

Existing heading:

`Approved Entity Relationships and Cardinality`

Recommended replacement:

`Entity Relationships and Cardinality`

The relationship requirements themselves should remain unchanged.

The heading clarification must not weaken or reverse the formal approval recorded in Section 4.3. That approval remains limited to its documented scope and does not constitute approval of every proposed supporting-entity definition in Section 4.2.4.

**Correction 2 - PatientDuplicateReview heading**

Existing heading:

`Proposed Supporting Entity: PatientDuplicateReview`

Recommended replacement:

`Formally Approved Supporting Entity (Limited Scope): PatientDuplicateReview`

This clarifies the entity's existing limited formal approval without extending approval to the complete duplicate-detection entity group or Section 4.2.4 as a whole.

#### 5.4 Approval Boundary and Preservation Requirements

The following existing design records must remain unchanged by the recommended heading corrections:

1. Section 4.3's formal approval of Preliminary Entity Relationships.
2. Section 4.4's formal approval of Database Integrity Requirements.
3. Section 7.2's limited approval record for `PatientDuplicateReview`.
4. Section 7.3's outstanding status for `PatientDuplicateCandidate`, `PatientDuplicateDetectionEvent` and `PatientDuplicateDetectionEvidence`.
5. Section 7.4's restrictions against unauthorised implementation and migration.

The recommended corrections are terminology clarifications. They do not approve the complete duplicate-detection design, the complete Patient Module specification or any outstanding supporting entity.

#### 5.5 Closure Assessment

The two terminology inconsistencies have been identified and supported by reviewed evidence.

Both authorised heading corrections have been applied to the master design. The comparison against the timestamped backup confirmed exactly two heading substitutions, with both versions retaining 2,439 lines. The updated document has no UTF-8 BOM, and all five post-edit verification checks passed.

**F05 is therefore Closed - Correction Applied and Verified.**

The required authorisation, application and verification have been completed. Closure applies only to the two identified heading inconsistencies and does not extend approval to the complete duplicate-detection design or Section 4.2.4.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

**Scope Boundary:** This finding concerns the two identified headings only. It does not authorise changes to the entity definitions, relationships, formal approval records, outstanding design components, Django models or database migrations.

### F06 - Duplicate-Detection Design Wording and Approval-Status Consistency

| Field | Record |
|---|---|
| Reference | F06 |
| Finding | Duplicate-Detection Design Wording and Approval-Status Consistency |
| Classification | Design Documentation / Terminology and Consistency |
| Affected Document | `documentation/patient_module_design.md` |
| Affected Section | Section 4.2.4 - Duplicate Detection Supporting Entities |
| Status | Closed - Corrections Applied and Independently Verified |
| Master Design Amendment | Authorised, Applied and Independently Verified |
| Implementation | Not Authorised |
| Migration | Not Authorised |

#### Original Finding

Three documentation inconsistencies were identified in the duplicate-detection supporting-entity specification:

1. The initial Pending Review status wording could imply that a newly created candidate must already have an associated PatientDuplicateReview history record, even though candidate creation is not a human review decision.
2. The Inconclusive reassessment wording referred to a resulting status change, which could imply that reassessment must change the existing status.
3. The PatientDuplicateReview entity heading used the term Proposed Attributes despite its formally approved limited-scope status.

Matching-rule identification was separately considered and deferred to detailed technical design. It is not included as an unresolved correction under this finding.

#### Approved Resolution

The following three documentation corrections were authorised:

1. Clarify that a newly created candidate may initially have no PatientDuplicateReview record. The first review-history record is created when an authorised reviewer makes the first review decision. Where review records exist, the candidate's current status must correspond to the resulting status in the latest valid authorised review record.
2. Clarify that every Inconclusive reassessment creates a separate PatientDuplicateReview record, including when the resulting status remains Inconclusive.
3. Replace the PatientDuplicateReview heading `Proposed Attributes` with `Approved Attributes (Limited Scope)` without changing the attribute headings of other proposed entities.

#### Verification Evidence

The authorised corrections were applied to `documentation/patient_module_design.md`.

The following verification was completed:

1. The three original target passages were each validated as unique before editing.
2. The revised initial Pending Review wording was confirmed in the master design.
3. The revised Inconclusive reassessment wording was confirmed in the master design.
4. The corrected PatientDuplicateReview heading was confirmed at line 938.
5. The surrounding PatientDuplicateReview section was inspected, including the approved attributes table and review decision requirements.
6. The edited document was compared against the timestamped pre-edit backup. The comparison confirmed that the current document matches the backup plus exactly the three authorised corrections.
7. The file was confirmed to have no UTF-8 BOM.
8. The timestamped backup was confirmed to exist.

**Master Design Backup:**
`documentation/patient_module_design.md.backup_F06_20261214_172622`

#### Deferred Technical-Design Matter

The identification and representation of the specific matching rule used during duplicate detection remain deferred to detailed technical design. This matter is outside the three documentation corrections covered by F06.

#### Closure Statement

F06 is therefore recorded as **Closed - Corrections Applied and Independently Verified**.

Closure is limited to the three authorised documentation corrections and their verification. It does not approve the complete duplicate-detection design, all supporting entities, Section 4.2.4 in its entirety, or the complete Patient Module specification.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

**Scope Boundary:** No Django model implementation, PostgreSQL schema changes, database migrations, automatic patient merging or patient-record deletion are authorised by this closure.

## 5. Other Findings

Other findings previously discussed during the broader review have not yet been transferred into this register or independently verified for formal recording.

No closure status or approval status is assigned to those findings by this document.

They shall be assessed individually before being entered into the register.

### DR-01 - Conceptual Acceptance of the Duplicate-Detection Entity Group

**Record Type:** Design Decision and Approval Reconciliation

**Reference Document:** `documentation/patient_module_design.md`

**Record Date:** 14 December 2026

#### Background

The duplicate-detection entity group was reviewed individually and as a related conceptual design. The review covered:

1. `PatientDuplicateCandidate`
2. `PatientDuplicateDetectionEvent`
3. `PatientDuplicateDetectionEvidence`
4. `PatientDuplicateReview`

The conceptual design review considered the responsibilities, purposes and relationships of the four entities.

#### Accepted Design Decision

The user accepted the consolidated conceptual design of all four entities and their relationships as coherent.

This acceptance establishes conceptual agreement on the entity group. It does not extend the existing limited formal approval of `PatientDuplicateReview` or constitute formal approval of the complete Section 4.2.4 design.

#### Master Design Reconciliation

The corresponding approval-status clarification was incorporated into `documentation/patient_module_design.md`.

The reconciliation:

- Records the four entities under Section 7.2.1, Conceptually Accepted Design Components.
- Preserves the existing limited formal approval of `PatientDuplicateReview`.
- Removes the three other entities from the list of components awaiting conceptual acceptance.
- Retains detailed technical design of the duplicate-detection entity group as an outstanding requirement under Section 7.3.
- Preserves the outstanding approval requirements for the complete Patient Module design.

#### Verification Basis

The updated master design was inspected after correction. The inspection confirmed:

1. Exactly one Section 7.2.1 subsection exists.
2. All four duplicate-detection entities are identified.
3. Conceptual acceptance is distinguished from limited formal approval.
4. Detailed technical design remains outstanding.
5. Implementation and migration restrictions remain unchanged.

#### Disposition

**Status:** Accepted - Conceptual Design Level; Master Design Reconciliation Verified.

This record documents an accepted design decision and its reconciliation in the master specification. It is not a defect finding and does not constitute technical design approval or formal approval of the complete Patient Module specification.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

**Scope Boundary:** No Django model implementation, PostgreSQL schema changes, database migrations, patient-record creation, automatic patient merging or deletion is authorised by this record.

## 6. Approval and Implementation Boundary

This register records:

- The F03 design-level resolution and its supporting review evidence.
- The F04 specification-review-level resolution and its supporting verification evidence.
- The F05 duplicate-detection terminology finding and its two verified heading corrections.
- The F06 duplicate-detection wording and approval-status consistency finding and its three verified documentation corrections.
- The DR-01 conceptual acceptance decision and its verified reconciliation in the master Patient Module design document.

It does not:

- Approve the complete Patient Module design document.
- Approve outstanding Patient Module deliverables or sections.
- Authorise Django model implementation.
- Authorise PostgreSQL schema changes.
- Authorise database migrations.
- Authorise application development.
- Modify or supersede the master design document.

**Overall Patient Module Design Status:** Draft for Review / Design Approval Partially Approved.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

## 7. Register Maintenance

Future findings shall be added only after their evidence, classification, proposed resolution and approval or closure basis have been reviewed.

Each entry shall retain a clear distinction between:

- Finding identification.
- Proposed resolution.
- Accepted design decision.
- Evidence verification.
- Formal closure.
- Implementation authorisation.

No finding shall be marked closed solely because a proposed correction has been drafted or discussed.