# HEALTHDATA_MANAGER
# SECTION 4 CONSISTENCY RECONCILIATION REPORT

**Review Subject:** Section 4 – Preliminary Patient Database Entity Design
**Original Review Date:** 13 December 2026
**Revision:** 1.1
**Document Status:** Revised Draft – Awaiting Review and Approval
**Main Reference:** Patient Module Design Specification, Version 0.2
**Comparison Reference:** Section 4 Consistency Review Extract

---

## 1. Purpose of the Report

This report documents the reconciliation review of Section 4 of the Patient Module Design Specification against the Section 4 Consistency Review Extract.

The purpose of the review is to:

1. Identify genuine differences in requirements, design decisions and technical detail.
2. Establish whether identified differences represent substantive design inconsistencies or variations in wording and presentation.
3. Identify shared requirements that require clarification within or across the documents.
4. Correct findings that are not supported by the source documents.
5. Recommend appropriate reconciliation decisions without changing formally approved design decisions or extending their approval scope.

This revised report incorporates a further examination of the relevant source clauses and the additional evidence obtained during the follow-up review.

The report does not approve the complete Patient Module design and does not authorise implementation or database migration activities.

## 2. Comparison Method and Scope

The review compares the content of the following documents:

**Primary document:**
`patient_module_design.md`

**Comparison document:**
`section4_consistency_review_extract.txt`

The review considers:

- Entity descriptions and attributes.
- Entity relationships.
- Database integrity requirements.
- Patient-sharing request and access lifecycle requirements.
- Access-history actor and status integrity.
- Audit-history preservation.
- Design approval boundaries.
- Consistency between optional relationships and their corresponding integrity requirements.

The comparison distinguishes between:

- Substantive differences in requirements.
- Differences in technical specificity.
- Formatting and presentation differences.
- Shared requirements requiring internal consistency clarification.
- Findings that cannot be supported by the source documents.

### 2.1 Similarity Measurement

The original report recorded a normalised textual similarity figure of approximately **98.18%**.

This figure has not been independently reproduced during the present reconciliation review.

To retain it as a verified quantitative result, the comparison would need to identify:

1. The exact source filenames and document versions.
2. The precise text ranges included in the comparison.
3. The normalisation procedure, including treatment of whitespace, Markdown formatting and line endings.
4. The comparison method or script.
5. The formula used to calculate the similarity percentage.
6. The procedure used to identify and count difference blocks.

Until these details are available and reproducible, the 98.18% figure should be treated as an unverified historical result rather than a confirmed measurement.

### 2.2 Finding Classification

The revised review uses three classifications:

- **Confirmed difference:** A demonstrable difference in requirements or technical specificity.
- **Shared consistency issue:** A requirement or potential ambiguity appearing within the documents that needs consistent interpretation.
- **Withdrawn finding:** A previously reported difference that is not supported by the source evidence.

## 3. Reconciliation Findings

### D01 – Formatting and Presentation Difference

**Original Finding:** Formatting or presentation difference between corresponding sections of the two documents.

**Review Assessment:**

The finding is retained as a non-substantive presentation difference. No change to an underlying design requirement is established by the available reconciliation evidence.

The exact heading and source-location references should remain attached to this finding in the final source-controlled comparison.

**Impact:**

Formatting differences may affect readability and cross-reference navigation but do not, by themselves, establish a difference in the approved design requirements.

**Reconciliation Decision:**

Retain the finding as a presentation-level difference. Do not treat it as a substantive design conflict.

**Disposition:** Retained – Non-substantive formatting difference.

---

### D02 – Suspended Access Restoration Eligibility

**Original Finding:** Difference in the level of detail governing restoration of suspended patient-sharing access.

**Review Assessment:**

Both documents provide for restoration of suspended access by an appropriately authorised user, subject to the applicable conditions and a recorded justification.

The main Patient Module Design Specification provides more explicit restoration eligibility conditions. These include:

- Applicable authorisation conditions must remain valid.
- The current UTC timestamp must be earlier than the original approved expiry timestamp.
- The approved scope, purpose, receiving organisation and access conditions must remain unchanged and applicable.
- The restoration must be performed by an appropriately authorised user.
- A justification must be recorded.
- Restoration must not extend or renew the original approved access period.

The extract contains restoration provisions but does not express the complete set of these conditions with the same level of specificity.

**Impact:**

Without explicit eligibility conditions, restoration could be interpreted too broadly and could inadvertently allow access to resume after the original authorisation has expired or its conditions have changed.

**Reconciliation Decision:**

Retain the more explicit restoration eligibility conditions in the main specification. The comparison document should acknowledge that it already contains restoration controls and should not be described as having no restoration requirements.

**Disposition:** Retained – Genuine difference in restoration eligibility detail.

---

### D03 – Restoration-Specific Validation and Denial Controls

**Original Finding:** Difference in the validation and denial controls governing restoration of suspended access.

**Review Assessment:**

The extract already provides important safeguards, including:

- Expired and Revoked access records remain terminal.
- Restoration must be authorised and justified.
- A new sharing request and access record are required where access is needed again after expiry or revocation.
- Access-status changes and corresponding history records must remain transactionally consistent.

The main specification provides additional restoration-specific validation detail. It expressly addresses current access status, original expiry eligibility, continued authorisation validity and the conditions that must be satisfied before restoration is permitted.

It also provides more explicit treatment of failure handling where the status transition or corresponding history record cannot be completed successfully.

**Impact:**

The distinction is important because general lifecycle safeguards do not necessarily describe every validation condition required for a particular restoration operation.

**Reconciliation Decision:**

Retain the additional restoration-specific validation and failure-handling requirements in the main specification. Acknowledge the existing safeguards in the extract and avoid describing them as absent.

**Disposition:** Retained – Genuine difference in restoration-specific control detail.

---

### D04 – Document-Level Design Approval Boundary

**Original Finding:** Difference in the scope and expression of design approval boundaries.

**Review Assessment:**

Both documents establish the same fundamental design approval boundaries:

- Approval of an individual section or component is limited to its expressly documented scope.
- Approval of an individual component does not automatically approve the complete Patient Module design.
- Design approval does not, by itself, authorise database model implementation or migration activities.

The comparison extract expresses these boundaries through component-specific approval limitations and Section 4.5.6. The main specification provides broader document-level explanations in its introductory approval provisions and Section 7. The difference is therefore one of presentation and coverage, not a substantive disagreement between the documents.

**Impact:**

No substantive cross-document inconsistency is established by this finding. The different levels of explanation do not create conflicting design approval or implementation authorisation rules.

**Reconciliation Decision:**

Withdraw D04 as a cross-document difference. Preserve the existing approval safeguards in both documents. No change to the approved design or implementation authorisation boundary is required by this finding.

**Disposition:** Withdrawn – Shared design approval boundary, expressed with different levels of detail.
---

### DD05: Optional Patient Registration Facility

**Decision:** A patient record may have zero or one recorded registration facility. A registration facility is not mandatory for patient registration.

**Rationale:** Patient records may be created through authorised organisational, programme, outreach, mobile health, or other approved registration processes where no specific facility is applicable or available. Requiring a facility in every case could result in inaccurate or artificial facility assignments.

**Integrity requirements:**
1. A patient record may exist without a registration facility.
2. A patient record must not reference more than one registration facility.
3. Where a registration facility is recorded, it must reference a valid facility.
4. The recorded facility must belong to the organisation that owns the patient record.
5. The absence of a registration facility must not invalidate an otherwise valid patient record.

### D06 – Registration Facility Ownership Integrity

**Original Finding:** Difference concerning the organisation ownership of a patient's registration facility.

**Review Assessment:**

Both documents require a recorded registration facility to belong to the same organisation that owns the patient record.

The ownership requirement is valid. Its application must, however, remain consistent with the optional registration facility relationship.

**Impact:**

An unconditional facility-reference requirement could make facility registration mandatory, contrary to the optional relationship model.

**Reconciliation Decision:**

Where a registration facility is recorded, it must be valid and belong to the organisation that owns the patient record.

The ownership-integrity requirement must not require a facility reference where none has been recorded.

No change to the approved working relationship is authorised by this finding.

**Disposition:** Reclassified – Shared integrity requirement requiring consistency clarification.

---

### D07 – Access Period and Timestamp Precision

**Original Finding:** Difference in access-period and timestamp requirements.

**Review Assessment:**

Both documents establish that PatientSharingAccess must have a defined validity period, that its expiry date must be later than its start date, and that the access period must not exceed the applicable approval validity period.

The extract already provides:

- Start and expiry date attributes.
- A mandatory expiry date.
- A requirement that expiry be later than the start date.
- A requirement that expiry must not exceed the applicable approval validity period.
- Timezone-aware timestamp requirements.
- Preservation of the applicable expiry deadline.

The main specification provides additional precision by expressly requiring exact date/time timestamps and UTC-based storage and comparison.

**Impact:**

Consistent timestamp interpretation is necessary to prevent ambiguity in access-period validation and expiry enforcement.

**Reconciliation Decision:**

Retain the more explicit timestamp and UTC requirements in the main specification.

The comparison must acknowledge that the extract already contains substantial access-period and timestamp controls.

**Disposition:** Retained – Confirmed difference in technical specificity, not in the fundamental access-period rule.

---

### D08 – Access Expiry Enforcement and Exact Expiry Boundary

**Original Finding:** Difference in the enforcement of patient-sharing access expiry.

**Review Assessment:**

The extract already requires:

- Automatic expiry when the approved expiry date is reached.
- Background expiry processing.
- Independent backend verification during applicable access operations.
- Denial of access where the access record is no longer Active or its authorised period has not been reached or has expired.
- Failure recovery and idempotent expiry processing.

Therefore, the claim that the extract relies solely on a background process or lacks backend expiry enforcement is not supported.

The main specification provides more explicit mathematical boundary treatment. Requirement 46 requires access to be denied when the current UTC timestamp is greater than or equal to the expiry date:

`current_utc_timestamp >= expiry_date`

**Impact:**

Explicit equality-boundary treatment removes ambiguity about whether access remains permissible at the exact expiry timestamp.

**Reconciliation Decision:**

Retain the explicit UTC expiry-boundary requirement in the main specification.

The extract's existing backend validation and background expiry requirements must be acknowledged.

**Disposition:** Retained – Difference in the explicit expression of the expiry boundary.

---

### D09 – Access-History Actor and Status Integrity

**Original Finding:** Difference in the completeness of access-history actor and status mappings.

**Review Assessment:**

The additional examination of the extract demonstrates substantial actor and status integrity requirements.

The extract expressly defines:

- USER and SYSTEM actor types.
- The conditions governing `actor_user_id` and `actor_system`.
- The prohibition against conflicting actor references.
- Authorisation requirements for user-initiated events.
- The responsible system process for system-initiated events.
- Event-to-actor assignments.
- Previous and resulting status combinations.
- Permitted access lifecycle transitions.
- Initial ACCESS_CREATED status handling.
- Event reasons and expiry deadline preservation.
- Timezone-aware event timestamps.
- Transactional consistency between access-status changes and history records.

The extract therefore contains detailed actor and status integrity rules. The original claim that these mappings were absent or materially incomplete is not established.

**Impact:**

Retaining this finding as a cross-document difference would misrepresent the contents of the comparison document.

**Reconciliation Decision:**

Remove D09 as a demonstrated cross-document difference.

Any specific residual wording difference may only be raised separately if an exact source clause demonstrates a substantive omission.

**Disposition:** Withdrawn – Cross-document difference not sufficiently supported.

---

Finding D10: Access-History Preservation, Parent-Record Retention and Disposal Controls

Both documents establish requirements for preserving PatientSharingAccessHistory records, preventing ordinary application operations from modifying or deleting historical records, retaining history subject to approved retention and lawful disposal requirements, preserving corrections through additional audit events, and preventing automatic cascading deletion of associated history.

The main specification provides additional detail on preserving the associated PatientSharingAccess parent record in its original or appropriately archived form, maintaining the parent-history relationship during archival and retention operations, and requiring documented authorisation and controlled disposal procedures. It also expressly reserves the specific foreign-key deletion behaviour and technical implementation mechanism for detailed technical design and formal review.

Impact: Without the additional clarification, the extract provides less explicit guidance on preserving the parent access record and maintaining its historical relationship during archival, retention and lawful disposal operations.

Reconciliation Decision: Preserve the main specification's more explicit parent-record preservation, archival relationship, disposal and technical-design requirements. Retain the extract's existing audit-history preservation and retention safeguards.

Disposition: Verified difference in technical and implementation-control specificity. No change to the existing approved design is authorised by this finding.

### D11 – Initial Access Record and History Transaction Integrity

**Original Finding:** Difference in the transactional creation of PatientSharingAccess and its initial history record.

**Review Assessment:**

The extract explicitly requires creation of the initial PatientSharingAccess record and its corresponding ACCESS_CREATED history event within the same database transaction.

It also requires transactional consistency and rollback where the related operation cannot be completed successfully.

The main specification contains the corresponding requirement.

**Impact:**

The original finding incorrectly presented a shared requirement as a difference between the documents.

**Reconciliation Decision:**

Remove D11 as a cross-document difference.

The shared transaction-integrity requirement remains valid and should be preserved in both documents.

**Disposition:** Withdrawn – Shared requirement, not a cross-document difference.

---

## 4. Consolidated Reconciliation Decisions

The revised findings produce the following classification:

| Finding | Revised Classification | Decision |
|---|---|---|
| D01 | Formatting/presentation difference | Retain |
| D02 | Restoration eligibility detail | Retain |
| D03 | Restoration-specific validation | Retain |
| D04 | Shared approval boundary | Withdraw |
| D05 | Facility optionality consistency | Reclassify |
| D06 | Facility ownership integrity | Reclassify |
| D07 | Timestamp and UTC precision | Retain |
| D08 | Explicit expiry-boundary precision | Retain |
| D09 | Actor and status integrity | Withdraw |
| D10 | Parent-record preservation and disposal controls | Retain |
| D11 | Shared transaction requirement | Withdraw |

### 4.1 Confirmed Differences

The findings retained as differences are:

- D01 – Formatting and presentation.
- D02 – Restoration eligibility detail.
- D03 – Restoration-specific validation and denial controls.
- D07 – Access-period timestamp precision.
- D08 – Explicit expiry-boundary treatment.
- D10 – Access-history parent-record preservation and disposal controls.

D01 remains a non-substantive presentation finding and should not be counted as a substantive design difference.

### 4.2 Shared Internal Consistency Issues

The following findings are not cross-document disagreements:

- D05 – Optional registration facility consistency.
- D06 – Registration facility ownership integrity.

They require consistent interpretation across the design documents.

### 4.3 Withdrawn Findings

The following findings are removed from the list of confirmed differences:

- D04 – Document-level design approval boundary.
- D09 – Access-history actor and status integrity.
- D11 – Initial access record and history transaction integrity.

Their underlying requirements remain valid. Their classification as differences is withdrawn.

## 5. Additional Review Considerations

### 5.1 Facility Relationship Consistency

The optional registration facility relationship must remain consistent throughout the entity description, relationship definitions and database integrity requirements.

Where a facility is recorded, it must be valid and belong to the organisation that owns the patient record.

The absence of a recorded facility must remain permissible under the current working design.

### 5.2 Access Lifecycle Consistency

The access lifecycle requirements should be read together rather than as isolated statements.

In particular, the following areas must remain consistent:

- Initial Scheduled status.
- Activation eligibility.
- Suspension and restoration.
- Expiry and revocation.
- Terminal-status restrictions.
- Backend access validation.
- Expiry boundary enforcement.
- History-event creation and actor attribution.

### 5.3 History Integrity

Both documents must preserve the principle that lifecycle history records provide an auditable account of actual events.

Historical corrections must not silently erase or rewrite the original event record.

### 5.4 Source Version and Similarity Verification

The exact source versions used for the original comparison should be recorded.

The 98.18% similarity figure should not be used as a verified quantitative result until the calculation can be reproduced.

### 5.5 Final Technical Review

Before the complete design is approved, the remaining technical review should verify that:

- Entity descriptions agree with relationship definitions.
- Optional relationships agree with integrity constraints.
- Access lifecycle transitions agree with history-event mappings.
- Actor requirements agree with event assignments.
- Timestamp requirements agree with expiry enforcement.
- Audit-history retention requirements agree with deletion and archival rules.

## 6. Approval and Implementation Boundaries

This report is a reconciliation document. It does not constitute approval of the complete Patient Module database design.

The following boundaries remain in force:

1. Existing formal approvals remain limited to their documented components and scopes.
2. Reconciliation findings do not automatically amend formally approved design decisions.
3. Shared consistency issues must be resolved through the appropriate design-review and approval process.
4. The complete Patient Module design remains subject to its outstanding reviews and formal approval.
5. Patient database model implementation remains unauthorised.
6. Initial database migrations remain unauthorised.
7. Implementation and migration activities must not begin until the complete design and the applicable migration plan have received the required separate approvals.

No implementation or migration authorisation is created by this revised report.

## 7. Final Recommendation

The original reconciliation report should be superseded by this revised version after its findings and supporting references have been reviewed.

The revised report establishes a more accurate distinction between genuine differences, shared consistency issues and unsupported findings.

The recommended actions are:

1. Retain D01, D02, D03, D07, D08 and D10 under their revised descriptions.
2. Reclassify D05 and D06 as shared internal consistency issues.
3. Withdraw D04, D09 and D11 as cross-document differences.
4. Confirm the exact source references for D01 before final acceptance.
5. Resolve the optional registration facility and ownership-integrity consistency issues without changing the approved working relationship.
6. Reproduce or formally qualify the original 98.18% similarity figure.
7. Complete the remaining technical consistency review.
8. Submit the revised report for formal review and approval.

**Recommended Document Status:** Revised Draft – Awaiting Review and Approval.

**Reconciliation Status:** Preliminary Comparison Completed – Findings Revised; Outstanding Clarifications and Formal Approval Pending.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

---

**End of Report**