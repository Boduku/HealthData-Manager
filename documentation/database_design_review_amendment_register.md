# HealthData_Manager
# Database Design Review and Amendment Register

**Document:** Database Design Review and Amendment Register
**Project:** HealthData_Manager
**Document Version:** 1.2
**Status:** Draft for Review and Approval
**Phase:** Phase 4 - Database Development and Management
**Platform:** Django and PostgreSQL

---

## 1. Introduction

This document records the review, assessment, proposed amendments,
approval decisions and implementation verification of the database
architecture and data models for HealthData_Manager.

It provides a controlled record of database design decisions
identified during Phase 4.

The register ensures that database implementation remains aligned
with the approved system architecture, database schema,
authentication architecture and multi-organisation data isolation
requirements.

## 2. Purpose

The purpose of this register is to:

1. Record database design issues identified during review.
2. Document recommended amendments.
3. Record formal approval decisions.
4. Track implementation progress.
5. Record testing and validation evidence.
6. Identify outstanding verification requirements.
7. Maintain traceability between approved designs and implemented
   database components.

## 3. Review Status Definitions

| Status | Meaning |
|---|---|
| Pending Review | The amendment has not been fully reviewed. |
| Pending Approval | A recommendation has been presented but not formally approved. |
| Approved | The proposed design decision has been formally approved. |
| Conditionally Accepted | The design is accepted, but an identified condition or verification remains outstanding. |
| Implemented | The approved design has been implemented in the application. |
| Verified | Implementation has passed the required verification tests. |
| Rejected | The proposed amendment was not approved. |

Design approval, software implementation and database verification
are separate activities and must not be treated as interchangeable.

## 4. Amendment Register

### GROUP A: USER, AUTHENTICATION AND MEMBERSHIP DESIGN

#### DBA-001: Custom User Model

**Review Status:** Approved

**Design Decision:**

- Extend Django's AbstractUser.
- Use UUID as the primary key.
- Retain a unique username.
- Require an email address.
- Enforce case-insensitive email uniqueness.
- Use Django's built-in authentication, Groups and Permissions.
- Manage organisation membership through a separate model.

**Implementation Evidence:**

- The accounts Django application has been created.
- The custom User model is implemented in accounts/models.py.
- UUID primary key is configured.
- Case-insensitive email uniqueness constraint is declared.
- Empty email check constraint is declared.
- AUTH_USER_MODEL is configured as accounts.User.
- Django system check passed.
- Model configuration was inspected.

**Outstanding Work:**

- Verify database-level constraints after approved initial migrations.
- Complete database migration and integration testing.

---

#### DBA-002: Username and Email Uniqueness Rules

**Review Status:** Conditionally Accepted

**Design Findings:**

- Username is required and unique.
- Email is required.
- Email format validation is implemented.
- Case-insensitive email uniqueness is implemented through a
  UniqueConstraint using Lower("email").
- An additional CheckConstraint prevents an empty email value.

**Validation Evidence:**

- Empty email was rejected during field validation.
- Invalid email was rejected during field validation.
- Valid email was accepted during field validation.
- Username field configuration was inspected.
- Email uniqueness constraint configuration was inspected.

**Formal Decision:**

No additional changes to accounts/models.py are required.

The existing username and email configurations are retained.

**Outstanding Verification:**

PostgreSQL enforcement of the email uniqueness and non-empty email
constraints must be verified after approved initial migrations.

**Condition:** Database-level enforcement remains unverified.

---

#### DBA-003: Organisation Roles and Django Permissions

**Review Status:** Approved

**Design Decision:**

- Django Groups and Permissions remain the central permission engine.
- Organisation membership associates users with organisations.
- A user may belong to multiple organisations.
- A user may have different organisational responsibilities in
  different organisations.
- Backend access checks enforce organisation context and permissions.
- Central system administration remains distinct from ordinary
  organisation administration.
- Important role and permission changes must be auditable.

**Implementation Status:**

Design approved. Full membership and permission implementation
remains pending.

---

#### DBA-004: Organisation Membership Rules

**Review Status:** Approved

**Design Decision:**

- A user may have only one membership record per organisation.
- Membership statuses include Active, Suspended and Inactive.
- Membership records are retained rather than deleted when a
  user's access is suspended or deactivated.
- Membership changes must be auditable.
- Returning members should have their existing membership reactivated.
- Membership in one organisation does not automatically grant access
  to another organisation.

**Implementation Status:**

Design approved. Membership model implementation remains pending.

---

### GROUP B: ORGANISATION, FACILITY AND PROGRAMME DESIGN

#### DBA-005: Organisation Ownership and Data Isolation

**Review Status:** Approved

**Approved Design Decisions:**

1. Every organisation-owned record must have an explicit organisation ownership reference.
2. Global reference data must be distinguished from organisation-owned data.
3. Backend tenant isolation must apply to all relevant operations, including viewing, editing, listing, exporting, API requests and background processing.
4. Users may only access organisations for which they have valid membership and permissions.
5. Cross-organisation data sharing requires explicit authorisation, defined scope and audit records.
6. Central administrative access must be separately controlled and audited.
7. PostgreSQL Row-Level Security may provide additional protection but must not replace application-level access enforcement.

**Implementation Status:** Not implemented. Design approval does not constitute implementation or database verification.

---

#### DBA-006: Facility and Organisation Consistency

**Review Status:** Approved

**Approved Design Decisions:**

1. Each facility belongs to one owning organisation initially.
2. Every facility must have an explicit organisation reference.
3. Facility codes must be unique within their owning organisation unless an authoritative national facility identifier is available.
4. Facilities may be marked active or inactive rather than deleted, preserving historical records.
5. Relationships between facilities, organisations and other organisation-owned records must be validated to prevent inconsistent assignments.

**Implementation Status:** Not implemented. Design approval does not constitute implementation or database verification.

---

#### DBA-007: Programme Assignment and Organisation Relationships

**Review Status:** Approved

**Approved Design Decisions:**

1. A programme may operate across multiple healthcare facilities.
2. A facility may participate in multiple programmes.
3. Programme-to-facility assignments will use a many-to-many relationship.
4. Programme implementation and facility assignments must retain the correct organisation context.
5. Assignments should support relevant statuses and effective dates.
6. Historical programme assignments must be preserved.
7. Shared programme definitions must be distinguished from organisation-specific programme implementations.

**Implementation Status:** Not implemented. Design approval does not constitute implementation or database verification.

---

### GROUP C: PATIENT AND HEALTH DATA DESIGN

#### DBA-008: Patient Identity and Cross-Organisation Sharing

**Review Status:** Partially Approved

**Review Subject:**

Patient identity, patient information and field specifications, patient database entities, duplicate detection and review, and controlled cross-organisation patient information sharing.

**Implementation Status:** Not implemented.

**Approval Decision:** Partially Approved.

**Approved Design Architecture:**

Each healthcare organisation shall maintain its own patient records within the shared HealthData_Manager platform. Every patient record shall have a unique system-generated UUID and an organisation-specific patient number. Each patient record shall have an explicit owning organisation. Cross-organisation access shall require explicit authorisation and shall be appropriately scoped, controlled and audited. Potential duplicate patient records shall be flagged for human review. Automatic merging is prohibited.

**Approved Design Components:**

The following patient design components have received formal approval within their stated scopes:

1. Patient identity architecture and Patient entity design (Section 4.2.1).
2. PatientContact entity design (Section 4.2.2).
3. PatientAddress entity design (Section 4.2.3).
4. PatientDuplicateReview supporting entity design within Section 4.2.4. This approval does not constitute approval of the complete duplicate-detection entity group.
5. PatientSharingRequestHistory supporting entity design within Section 4.2.5. This approval does not constitute approval of the complete PatientSharingRequest design.
6. PatientSharingAccess entity design (Section 4.2.6).
7. PatientSharingAccessHistory entity design (Section 4.2.7).
8. Preliminary Entity Relationships (Section 4.3).
9. Database Integrity Requirements (Section 4.4).
10. Design Decisions and Approved Resolutions (Section 4.5).

Each approval applies only to its documented scope. Approval of a supporting history entity does not automatically approve its associated parent entity or the complete functional workflow.

**Outstanding Design Review and Approval Items:**

1. Complete review and formal approval of Deliverable 1.1: Patient Module Functional Specification.
2. Complete review and formal approval of Deliverable 1.2: Patient Information and Field Specification.
3. Complete review and formal approval of the remaining proposed patient database entities, including:
   - PatientDuplicateCandidate.
   - PatientDuplicateDetectionEvent.
   - PatientDuplicateDetectionEvidence.
   - PatientSharingRequest.
4. Reconciliation of the approved supporting entity designs with their respective parent entities, attributes, relationships, lifecycle rules and integrity requirements.
5. Final review and formal approval of Deliverable 1.3: Preliminary Patient Database Entity Design as a complete deliverable.

**Implementation and Migration Restriction:**

Patient database model implementation and initial migration activities remain unauthorised. They must not begin until the outstanding design reviews have been completed, the complete patient database design has been formally approved, and the initial migration plan has received separate approval.

---

#### DBA-009: Reporting Period Relationships

**Review Status:** Pending Review

**Review Subject:**

Consistency and ownership of reporting period relationships across
submissions and aggregate observations.

**Implementation Status:** Not implemented.

---

#### DBA-010: Health Indicator Value Types

**Review Status:** Pending Review

**Review Subject:**

Alignment of health indicator data types with the values recorded
against those indicators, including numeric and categorical values.

**Implementation Status:** Not implemented.

---

#### DBA-011: Individual Health Record Value Structure

**Review Status:** Pending Review

**Review Subject:**

Definition of structured individual health record values,
data types, validation and protection requirements.

**Implementation Status:** Not implemented.

---

### GROUP D: WORKFLOW, AUDIT AND PUBLICATION DESIGN

#### DBA-012: Submission Workflow Relationships

**Review Status:** Pending Review

**Review Subject:**

Resolution of the workflow relationship between submissions,
workflow instances and workflow history records.

**Implementation Status:** Not implemented.

---

#### DBA-013: Audit Record Integrity

**Review Status:** Pending Review

**Review Subject:**

Audit event structure, record protection, traceability,
access controls and integrity requirements.

**Implementation Status:** Not implemented.

---

#### DBA-014: Public Publication Authorisation

**Review Status:** Pending Review

**Review Subject:**

Separate authorisation of public information publication,
publication approval and controlled dissemination.

**Implementation Status:** Not implemented.

---

### GROUP E: SECURITY AND BACKGROUND PROCESSING

#### DBA-015: PostgreSQL Row-Level Security Assessment

**Review Status:** Pending Review

**Review Subject:**

Assessment of PostgreSQL Row-Level Security as an additional
defence-in-depth mechanism for organisation-level data isolation.

**Implementation Status:** Not implemented.

---

#### DBA-016: API and Background Job Organisation Isolation

**Review Status:** Pending Review

**Review Subject:**

Organisation context and access enforcement across API requests,
background processing, scheduled jobs and other automated operations.

**Implementation Status:** Not implemented.

---

## 5. Implementation and Verification Safeguards

The following safeguards apply throughout Phase 4:

1. The custom user model must be established before the first
   database migration.
2. AUTH_USER_MODEL must be correctly configured before initial
   migrations.
3. Foundational organisation and membership relationships must
   be reviewed before initial migrations.
4. Organisation-owned records must retain their organisation context.
5. Cross-organisation access must require explicit authorisation.
6. Patient duplicate records must not be automatically merged.
7. Sensitive operations must be auditable.
8. Credentials and secret keys must remain outside source control.
9. Development testing should use synthetic or appropriately
   de-identified data.
10. Initial database migrations must not be executed until the
    foundational design and migration plan have been approved.

## 6. Outstanding Verification Requirements

The following verification activities remain outstanding:

- PostgreSQL enforcement of username and email uniqueness rules.
- PostgreSQL enforcement of the empty email constraint.
- Organisation membership uniqueness and status enforcement.
- Organisation-level data isolation testing.
- Facility and programme relationship integrity testing.
- Patient identity and data ownership testing.
- Workflow and audit integrity testing.
- Public publication authorisation testing.
- API and background processing isolation testing.

These activities must be completed at the appropriate implementation
and database verification stages.

## 7. Amendment Approval Record

| Reference | Design Review Outcome |
|---|---|
| DBA-001 | Approved |
| DBA-002 | Conditionally Accepted |
| DBA-003 | Approved |
| DBA-004 | Approved |
| DBA-005 | Approved |
| DBA-006 | Approved |
| DBA-007 | Approved |
| DBA-008 | Partially Approved |
| DBA-009 | Pending Review |
| DBA-010 | Pending Review |
| DBA-011 | Pending Review |
| DBA-012 | Pending Review |
| DBA-013 | Pending Review |
| DBA-014 | Pending Review |
| DBA-015 | Pending Review |
| DBA-016 | Pending Review |


## 8. Document Control and Amendment History

| Version | Description | Status |
|---|---|---|
| 1.0 | Initial creation of the database design review and amendment register. | Draft for Review and Approval |
| 1.1 | Reconciled DBA-008 to reflect formally approved patient design components, limited approval scopes, outstanding design reviews and implementation restrictions. | Draft for Review and Approval |
| 1.2 | Updated DBA-008 to include the formally approved PatientSharingAccess entity design (Section 4.2.6), reconciled approved components and outstanding review items, and retained partial approval and implementation restrictions. | Draft for Review and Approval |

## 9. Conclusion

This register provides the working record for resolving the database
design issues identified during Phase 4.

It will be updated as each amendment is reviewed, formally approved,
implemented and verified.

The register does not independently authorise database migrations
or establish that outstanding database constraints have already
been enforced by PostgreSQL.

Final Phase 4 acceptance will depend on successful implementation,
verification, documentation and formal review of the required
database components.
