# HealthData_Manager
## Patient Module Design: Consolidated Correction Register

**Document:** `documentation/patient_module_design.md`
**Review date:** 12 December 2026
**Review type:** Read-only consistency and approval-boundary review
**Overall document status:** Draft for Review
**Design approval status:** Partially Approved
**Implementation status:** Not Authorised
**Migration status:** Not Authorised

### 1. Approval register contradiction: PatientSharingAccess

**Affected sections:** 4.2.6, 7.2 and 7.3
**Priority:** Critical

**Existing wording/status identified:**
- Section 4.2.6 identifies PatientSharingAccess as Formally Approved.
- Section 7.2's list of formally approved components includes PatientSharingAccessHistory (4.2.7), but omits PatientSharingAccess (4.2.6).
- Section 7.3 lists PatientSharingAccess as outstanding for review/approval.

**Proposed correction:**

Reconcile Sections 7.2 and 7.3 with the formal approval recorded in Section 4.2.6.

In Section 7.2, add:

> PatientSharingAccess (Section 4.2.6) – Formally Approved.

In Section 7.3, remove PatientSharingAccess from the outstanding approval list, provided the existing Section 4.2.6 approval record is confirmed as authoritative.

**Approval implication:** This is an approval-register consistency correction. It does not grant new approval or expand the scope of the existing Section 4.2.6 approval.

### 2. Deliverable approval status versus individual section approval

**Affected section:** 7.1
**Priority:** High

**Existing status identified:**
Deliverables 1.1 and 1.2 remain marked Draft, although Sections 2 and 3 have recorded formal approval.

**Proposed correction:**

Do not automatically change the overall deliverable statuses.

First distinguish between:
- approval of an individual section;
- approval of the complete deliverable; and
- approval of the overall patient module design document.

If the complete deliverables have not been formally reviewed and approved, retain their Draft status and clarify the approval register with wording such as:

> Individual sections within this deliverable may have received formal approval. Such approval does not constitute formal approval of the complete deliverable unless expressly recorded.

**Approval implication:** This preserves the existing section approvals without incorrectly treating them as approval of the complete deliverables.

### 3. PatientSharingAccess expiry-date contradiction

**Affected sections:** 4.2.6 and 4.4.5, Requirement 44
**Priority:** Critical

**Existing wording identified:**

Section 4.2.6 requires:

> expiry_date must be later than start_date.

Section 4.4.5, Requirement 44, states:

> start date must not be later than expiry date.

These conditions are not equivalent because the second condition permits equal dates.

**Proposed replacement for Requirement 44:**

> The expiry_date must be later than the start_date. An access record must not have an expiry date equal to or earlier than its start date.

**Additional clarification recommended:**

> Access expiry shall be enforced at the time of each access validation. Access shall be denied at or after the expiry timestamp. All stored timestamps shall use a consistent timezone convention, preferably UTC.

**Approval implication:** The proposed correction aligns Requirement 44 with the stricter rule already recorded in Section 4.2.6. The precise expiry boundary and timezone convention should be formally reviewed before implementation.

### 4. Suspended access restoration after expiry

**Affected section:** 4.2.6
**Priority:** High

**Existing design issue identified:**

The lifecycle permits a suspended access record to transition back to Active. However, the restoration rules need to prevent restoration after the approved access period or underlying authorisation has expired.

**Proposed additional requirement:**

> A suspended PatientSharingAccess record may only be restored to Active where the original sharing request and approval remain valid, the access period has not expired, the approved scope and purpose remain applicable, and the restoring user is authorised to perform the action.
>
> Restoration shall not extend the original expiry date or override an expired or withdrawn authorisation. Any extension or renewed access shall require a new authorisation.
>
> The restoration operation and its corresponding history event shall be committed within the same database transaction.

**Approval implication:** This clarifies an existing lifecycle transition. It does not authorise additional access or change the approved access period.

### 5. PatientSharingAccessHistory and parent-record deletion

**Affected sections:** 4.2.6, 4.2.7 and 4.4
**Priority:** High

**Existing design issue identified:**

The history record must remain associated with the access record and must not be cascade-deleted. However, the design should explicitly define what happens if deletion of the parent PatientSharingAccess record is attempted.

**Proposed additional requirement:**

> A PatientSharingAccess record that has associated history records shall not be physically deleted through ordinary application operations.
>
> The system shall preserve the relationship between the access record and its associated history records. Where an access record must be withdrawn from routine use, the system shall use an approved logical archival or equivalent retention mechanism.
>
> Deletion or archival operations shall not result in the loss of required audit history.

**Approval implication:** This strengthens the existing audit-retention requirement. The final technical mechanism, including foreign-key deletion behaviour, must be reviewed during detailed technical design.

### 6. PatientSharingAccessHistory event and actor consistency

**Affected section:** 4.2.7
**Priority:** Medium

**Existing design assessment:**

The event and actor assignments are broadly consistent:

| Event | Actor |
|---|---|
| ACCESS_CREATED | USER |
| ACCESS_ACTIVATED | SYSTEM |
| ACCESS_SUSPENDED | USER |
| ACCESS_RESTORED | USER |
| ACCESS_REVOKED | USER |
| ACCESS_EXPIRED | SYSTEM |

**Proposed clarification:**

> Where actor_type is USER, actor_user_id shall be populated and actor_system shall be NULL.
>
> Where actor_type is SYSTEM, actor_system shall be populated and actor_user_id shall be NULL.
>
> Each history event shall correspond to a successfully completed status transition. The recorded previous status, resulting status, actor, reason and timestamp shall accurately represent that transition.
>
> The initial creation event shall record the transition from NULL to Scheduled.

**Approval implication:** This is a clarification of existing audit requirements, not a change to the approved event catalogue.

### 7. Transaction integrity and concurrent status transitions

**Affected sections:** 4.2.6, 4.2.7, 4.3.3 and 4.4.7
**Priority:** Medium

**Existing design assessment:**

The existing requirements are broadly consistent regarding:
- creation of an access record and its initial history event;
- recording status changes and their history events;
- transaction rollback when either operation fails;
- concurrency protection;
- prevention of conflicting transitions and duplicate events; and
- idempotent activation and expiry processing.

**Proposed clarification:**

> Creation of a PatientSharingAccess record and its initial ACCESS_CREATED history record shall constitute one atomic transaction.
>
> Every successful access-status transition and its corresponding history event shall also constitute one atomic transaction.
>
> If either operation fails, the transaction shall be rolled back so that no incomplete access record or unrecorded status transition remains.
>
> Concurrent operations shall be controlled to prevent conflicting status transitions and inconsistent history records. Automated activation and expiry operations shall be idempotent.

**Approval implication:** Retain the existing approved principles. Any implementation-specific concurrency mechanism shall be documented and reviewed separately.

---

## 8. Consolidated action and approval register

| No. | Item | Action | Approval treatment |
|---|---|---|---|
| 1 | Approval register contradiction | Correct Sections 7.2 and 7.3 | Register reconciliation only |
| 2 | Deliverable status | Clarify section versus deliverable approval | No automatic approval |
| 3 | Expiry-date contradiction | Align Requirement 44 with Section 4.2.6 | Formal review of clarification |
| 4 | Restoration after expiry | Add explicit restoration guards | Formal review of clarification |
| 5 | History retention | Define parent-record deletion behaviour | Formal review of clarification |
| 6 | Actor/event consistency | Clarify actor-field and transition rules | Formal review of clarification |
| 7 | Transaction integrity | Consolidate atomicity and concurrency wording | Retain approved principles |

## 9. Items requiring no immediate correction

The review did not identify a fundamental contradiction in the supplied material concerning:

- PatientSharingAccessHistory event categories and actor assignments.
- The requirement to record successful status transitions.
- Transactional consistency between access records and history records.
- Rollback when a paired database operation fails.
- Concurrency protection and idempotent automated processing.
- Organisation-specific patient ownership and controlled sharing.

These areas should be retained unless a subsequent full-document review identifies a specific conflict.

## 10. Approval and implementation boundary

This correction register is a review artifact only.

It does not:
- modify the master document;
- grant approval to any outstanding section or deliverable;
- authorise Django model implementation;
- authorise PostgreSQL schema changes;
- authorise database migrations; or
- authorise application development.

**Required next control point:** Review and formally approve or reject each proposed correction before any controlled modification of `patient_module_design.md` is undertaken.