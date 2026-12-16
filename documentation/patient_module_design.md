# HealthData_Manager
# Patient Module Design Specification

**Document:** Patient Module Design Specification
**Project:** HealthData_Manager
**Document Version:** 0.2
**Status:** Draft for Review
**Phase:** Phase 4 - Database Development and Management
**Design Group:** DBA-008 - Patient Identity and Cross-Organisation Sharing

---

# 1. Introduction

## 1.1 Purpose

This document defines the initial functional and database design requirements for the Patient Management Module of HealthData_Manager.

The module will provide a structured approach to registering, identifying, managing and controlling access to patient information across participating healthcare organisations.

The design supports organisation-specific patient records while providing safeguards against unauthorised access, inappropriate disclosure, duplicate registrations and uncontrolled sharing of patient information.

This document covers the functional specification, patient information requirements and preliminary database entity design.

## 1.2 Design Status

This document contains the functional specifications, patient information requirements and preliminary database entity designs for the HealthData_Manager Patient Module.

Selected design components have been formally reviewed and approved within their explicitly documented scopes. These include the Patient, PatientContact and PatientAddress entities, selected supporting history and review entities, preliminary entity relationships, database integrity requirements, and approved design decisions.

Formal approval of an individual entity or section does not constitute approval of the complete Patient Module design or its associated functional workflows. The remaining entities, requirements and outstanding design components remain subject to technical review and formal approval.

The overall Patient Module Design Specification and its deliverables remain in Draft status pending completion of their respective reviews and approval processes.

Formal design approval does not authorise software implementation or database migration activities. No patient database models or migrations may be created until the complete database design has been formally approved and implementation and migration activities have received separate authorisation.

# 2. Deliverable 1.1: Patient Module Functional Specification

## 2.1 Module Purpose

The Patient Management Module shall provide authorised users with the ability to register, identify, access and manage patient records within their respective healthcare organisations.

Each patient record shall belong to one owning healthcare organisation. Patient ownership shall remain with that organisation unless a separately authorised ownership-transfer process is designed and approved.

Patient information shall be accessible only to users with the appropriate organisational membership, permissions and applicable access authorisation.

The module shall support controlled patient information sharing between healthcare organisations where explicitly authorised. Such sharing shall not transfer ownership of the patient record.

The module shall maintain the integrity, confidentiality, traceability and availability of patient information throughout its lifecycle.

## 2.2 Functional Areas

### 2.2.1 Patient Registration

The module shall:

- Allow authorised users to register new patients.
- Associate each patient record with one owning healthcare organisation.
- Generate a unique system identifier for each patient using a UUID.
- Support an organisation-specific patient identification number.
- Enforce uniqueness of patient numbers within the owning organisation.
- Record the patient's registration date and the responsible registration user.
- Where a registration facility is available and recorded, associate the patient registration with an appropriate healthcare facility belonging to the patient's owning organisation.
- Validate mandatory registration information before saving a registration.
- Support optional patient information where permitted by the approved Patient Information and Field Specification.
- Preserve the verification status of patient information where applicable.
- Prevent unauthorised users from registering patients outside their permitted organisational scope.

The detailed minimum registration requirements, mandatory fields, optional fields and validation rules shall be defined in the Patient Information and Field Specification.

### 2.2.2 Patient Identification

The module shall:

- Assign each patient a unique system-generated UUID.
- Support an organisation-specific patient identification number.
- Prevent duplicate patient numbers within the same owning organisation.
- Support patient identification using approved patient information and identification criteria.
- Identify and flag potential duplicate registrations for authorised review.
- Preserve patient identification history when changes are authorised.
- Record authorised changes to patient identifiers, including the responsible user and date of change.
- Ensure that patient identification changes do not compromise the integrity or traceability of existing patient records.

The system-generated UUID shall remain the primary internal system identifier. The organisation-specific patient number shall serve as an identification reference within the owning organisation.

### 2.2.3 Patient Information Management

The module shall support the management of relevant patient information, including:

- Personal identification information.
- Demographic information.
- Contact information.
- Patient registration information.
- Patient lifecycle status.
- Owning healthcare organisation.
- Associated healthcare facility.
- Applicable information verification states.

The module shall support optional patient names and date-of-birth information in accordance with the approved patient information design.

Where applicable, the system shall distinguish verified information from reported but unverified information and estimated information.

The system shall not invent missing patient information or automatically treat unverified information as verified.

Contact information shall support the approved arrangements for multiple contact records, including the appropriate verification and audit requirements.

Access to patient information shall be governed by user permissions, organisational membership and applicable access restrictions.

### 2.2.4 Duplicate Detection and Review

The module shall:

- Identify possible duplicate patient registrations using approved matching criteria.
- Restrict duplicate detection to patient records within the applicable owning healthcare organisation.
- Flag potential matches for authorised personnel.
- Record the patient records considered during duplicate detection.
- Preserve the matching criteria and available evidence used to identify potential matches.
- Provide an authorised review process for evaluating suspected duplicates.
- Record the outcome of each duplicate review.
- Preserve the original patient records and their histories.
- Maintain traceability of duplicate detection and review activities.

Potential matches shall not automatically be treated as confirmed duplicates.

The system shall not automatically merge, consolidate or delete patient records as a result of duplicate detection.

Any future patient record consolidation process must be separately designed, authorised and auditable.

### 2.2.5 Patient Record Management

The module shall support the following patient lifecycle statuses:

- Active
- Inactive
- Under Review
- Archived

Patient lifecycle status shall be managed separately from patient record access restrictions.

Status changes shall:

- Be restricted to authorised users.
- Follow the approved patient lifecycle rules.
- Be recorded in the audit history.
- Identify the responsible user and date of change.
- Preserve the previous and new status for traceability.

The system shall enforce the approved restrictions applicable to archived patient records. Routine reactivation of archived records shall not be permitted.

Patient record access restrictions, where applicable, shall be managed independently of the patient's lifecycle status.

Routine deletion of patient records shall not be permitted as a substitute for record lifecycle management.

### 2.2.6 Cross-Organisation Patient Information Sharing

Patient information sharing between healthcare organisations shall be disabled by default.

Where sharing is necessary and authorised, the system shall support:

- Submission of a patient information sharing request.
- Identification of the patient concerned.
- Identification of the owning healthcare organisation.
- Identification of the requesting organisation.
- Documentation of the purpose and justification for access.
- Documentation and review of the applicable authorisation and legal basis.
- Review and approval by authorised personnel.
- Granting of appropriately scoped access.
- Recording of the approved access scope and applicable conditions.
- Definition of the approved access period.
- Recording of access and sharing activities.
- Expiration or revocation of sharing permissions.
- Preservation of the ownership of the original patient record.

A sharing request shall not automatically grant access to patient information.

The system shall enforce the approved sharing scope and access period. Expired or revoked sharing permissions shall no longer authorise access.

The system shall not provide unrestricted cross-organisation patient searches.

Detailed approval authority, request workflow, access scope and sharing conditions shall be governed by the approved Patient Sharing design.

### 2.2.7 Patient Access Control

The module shall:

- Restrict patient records to authorised users.
- Enforce organisation-level access restrictions.
- Apply relevant user permissions.
- Support facility-level restrictions where applicable.
- Enforce approved patient information sharing permissions.
- Record access to sensitive patient information.
- Record relevant authorised and unauthorised access attempts where required by the security design.
- Prevent unauthorised access through the web interface, API and background processes.
- Ensure that access restrictions are enforced by the application and its underlying data-access mechanisms.
- Prevent users from bypassing organisational or facility-level access restrictions through alternative system interfaces.

Patient access shall be evaluated against the user's organisational membership, permissions, applicable facility restrictions and any valid sharing authorisation.

All relevant patient access and administrative activities shall be traceable through the system audit mechanisms.

## 2.3 Functional Specification Dependencies

The detailed implementation of the functional requirements in this section shall be guided by the following design documents:

1. Patient Information and Field Specification.
2. Preliminary Patient Database Entity Design.
3. Patient Duplicate Detection and Review Design.
4. Patient Sharing Request and Access Design.
5. Approved access-control and audit requirements.

Where a functional requirement depends on a detailed design decision that has not yet been formally approved, the requirement shall remain subject to design review.

Approval of this functional specification shall not independently authorise database model implementation, database migrations or application development.

# 3. Deliverable 1.2: Patient Information and Field Specification

## 3.1 Patient Information Requirements

The Patient entity shall contain the minimum information necessary to identify and manage a patient within the owning healthcare organisation.

The design shall follow data minimisation principles. Not every proposed field shall necessarily contain a patient-provided value, and optional information shall not become a registration barrier.

The Patient entity shall preserve patient identity, organisation ownership, registration information, relevant demographic information, lifecycle status and record timestamps.

Patient information shall be recorded in a manner that preserves the distinction between verified, unverified, unknown, estimated and uncollected information, as applicable.

Patient contact information shall be maintained through the separate PatientContact entity, which supports multiple contact records for an individual patient.

All patient information shall remain subject to the approved organisation ownership, access control, information-sharing, privacy and audit requirements.

## 3.2 Proposed Patient Fields

The following table identifies the proposed fields associated with the Patient entity and their requirements.

| Field | Description | Proposed Requirement |
|---|---|---|
| `id` | System-generated UUID serving as the primary patient identifier. | Mandatory |
| `patient_number` | Organisation-specific patient identification number. | Mandatory; non-empty and unique within the owning organisation |
| `first_name` | Patient's first name. | Optional at database level |
| `first_name_verification_status` | Verification and information status of the first name. | Mandatory; controlled values |
| `middle_name` | Patient's middle name. | Optional at database level |
| `middle_name_verification_status` | Verification and information status of the middle name. | Mandatory; controlled values |
| `last_name` | Patient's surname. | Optional at database level |
| `last_name_verification_status` | Verification and information status of the last name. | Mandatory; controlled values |
| `date_of_birth` | Patient's recorded date of birth. | Optional |
| `date_of_birth_accuracy` | Accuracy classification of the recorded date of birth. | Mandatory when date of birth is recorded |
| `date_of_birth_source` | Source of the recorded date of birth. | Required where the date of birth is estimated |
| `estimated_age` | Numerical age estimate where date of birth is unavailable. | Optional; subject to approved integrity requirements |
| `estimated_age_reference_date` | Date on which the estimated age was reported or assessed. | Mandatory whenever estimated age is recorded |
| `estimated_age_source` | Source of the estimated-age information. | Mandatory whenever estimated age is recorded |
| `sex` | Patient sex information based on the approved controlled data standard. | Optional; required when status is RECORDED |
| `sex_information_status` | Status indicating whether sex information was recorded, is unknown or was not collected. | Mandatory; controlled values |
| `organisation_id` | Reference to the healthcare organisation that owns the patient record. | Mandatory |
| `registration_facility_id` | Reference to the facility where the patient was registered. | Conditional, subject to approved registration rules |
| `registration_date` | Date the patient was registered. | Mandatory |
| `status` | Current patient record lifecycle status. | Mandatory; approved controlled values |
| `created_at` | Date and time the patient record was created. | Mandatory |
| `updated_at` | Date and time the patient record was last modified. | Mandatory |

**Related Patient Information:**

Phone numbers and email addresses shall be maintained through the separate `PatientContact` entity rather than as direct Patient fields. This arrangement supports multiple contact records, contact-type classification, primary-contact designation, verification status and information-source tracking.

Patient address information shall be maintained through the separate `PatientAddress` entity in accordance with its approved specification.

## 3.3 Field Design Rules

### 3.3.1 Patient ID

1. The `id` field shall be generated automatically by the system.
2. It shall use the UUID format.
3. It shall serve as the primary system identifier for the patient record.
4. It shall be unique across the system.
5. Patient identification shall not depend on the patient's name, phone number, email address or other personal information.

### 3.3.2 Patient Number

1. Every patient record shall have a patient number assigned by its owning healthcare organisation.
2. The patient number shall be mandatory and shall not contain an empty value.
3. A patient number shall be unique within its owning organisation.
4. Different healthcare organisations may independently assign the same patient number without creating a system-wide conflict.
5. The patient number may follow an organisation-specific numbering convention.
6. The patient number shall not be treated as a globally unique system identifier.
7. The combination of `organisation_id` and `patient_number` shall determine the organisation-specific uniqueness of the patient number.

### 3.3.3 Patient Names

1. First name, middle name and last name shall be optional at database level.
2. Organisations may establish appropriate patient registration rules based on their operational requirements.
3. The system shall support patient registration where one or more name components are unavailable or incomplete.
4. Each patient name component shall have its own mandatory information and verification status.
5. The system shall maintain the distinction between a name that has been verified, a name that has been provided but remains unverified, a name that is unknown, and a name that was not collected.

The following controlled values shall apply independently to the first-name, middle-name and last-name status fields:

| Status | Description |
|---|---|
| `VERIFIED` | The name component has been provided and verified. |
| `UNVERIFIED` | The name component has been provided but has not yet been verified. |
| `UNKNOWN` | The name was requested, but the patient or informant does not know it or cannot provide it. |
| `NOT_COLLECTED` | The name information was not requested or collected during registration. |

The following integrity requirements shall apply:

6. Every patient record shall have a valid status for each of the three name components, regardless of whether a name value is provided.
7. Where a name value is populated, its corresponding status shall be either `VERIFIED` or `UNVERIFIED`.
8. Where a name status is `UNKNOWN` or `NOT_COLLECTED`, the corresponding name field shall remain empty.
9. The system shall preserve the distinction between `UNKNOWN` and `NOT_COLLECTED`.
10. Users shall not be required to invent, assume or supply unverified names merely to complete patient registration.
11. Changes to patient names and their associated verification statuses shall preserve an appropriate audit history.

### 3.3.4 Date of Birth and Estimated Age

The system shall support the recording of a patient's date of birth where the information is available, while preserving the accuracy and source of the information.

**A. Date of Birth**

1. The `date_of_birth` field shall be optional.
2. A date of birth shall only be recorded where information has been provided.
3. The system shall maintain a separate `date_of_birth_accuracy` field to identify the accuracy classification of the recorded date.
4. The approved accuracy values shall be:

   - `VERIFIED`: The date of birth has been verified.
   - `REPORTED_UNVERIFIED`: The date of birth has been reported but has not been verified.
   - `ESTIMATED`: The recorded date of birth is an estimate.

5. Where `date_of_birth` is populated, `date_of_birth_accuracy` must also be populated.
6. Where `date_of_birth_accuracy` is populated, `date_of_birth` must also be populated.
7. Where the accuracy status is `ESTIMATED`, an appropriate information source must be recorded in `date_of_birth_source`.
8. The system shall preserve the distinction between verified, reported but unverified, and estimated dates of birth.
9. An estimated date of birth shall never be represented as verified.

**B. Estimated Age**

1. The `estimated_age` field shall be optional.
2. It may contain a numerical age where the patient's date of birth is unavailable.
3. Where a date of birth is available, it shall serve as the sole primary reference for determining the patient's age.
4. A separately maintained estimated age shall not be accepted as a competing age value where a date of birth is available.
5. Whenever `estimated_age` is populated, both `estimated_age_reference_date` and `estimated_age_source` must also be populated.
6. The `estimated_age_reference_date` field shall record the date on which the estimated age was reported or assessed.
7. The `estimated_age_source` field shall record the source of the estimated-age information.
8. The estimated age shall be interpreted in relation to its recorded reference date.
9. The system shall prevent conflicting age representations.
10. An estimated age shall never be converted into an invented date of birth.

### 3.3.5 Sex Information

The system shall support the recording of patient sex information where available and operationally necessary, subject to the approved controlled data standard and applicable data-minimisation requirements.

1. The `sex` field shall be optional at database level.
2. The permitted values for the `sex` field shall be defined through an approved controlled data-standard specification.
3. Every patient record shall maintain a mandatory `sex_information_status` field.
4. The `sex_information_status` field shall distinguish the following states:

| Status | Description |
|---|---|
| `RECORDED` | Sex information has been provided and recorded. |
| `UNKNOWN` | The patient or informant does not know or cannot provide the information. |
| `NOT_COLLECTED` | Sex information was not requested or collected during registration. |

5. Where the status is `RECORDED`, the `sex` field must contain a valid value from the approved controlled data standard.
6. Where the status is `UNKNOWN` or `NOT_COLLECTED`, the `sex` field must remain empty.
7. The system shall prevent inconsistent combinations of sex information and its corresponding status.
8. The system shall not infer, assume or automatically populate sex information.
9. Individual programmes may establish additional collection requirements where justified by their operational needs and data-minimisation requirements.

### 3.3.6 Contact Information

Patient phone numbers and email addresses shall be managed through the separate `PatientContact` entity.

The PatientContact entity shall support multiple contact records for a patient where operationally necessary.

The following requirements shall apply:

1. **Optional contact details:** Phone numbers and email addresses shall be optional. Patient registration must not depend on the availability of contact information.

2. **Separate contact records:** Contact information shall be stored as separate records associated with the relevant patient rather than as direct phone-number or email-address fields on the Patient entity.

3. **Contact classification:** Each contact record shall identify its contact type, initially supporting phone numbers and email addresses.

4. **Multiple contact details:** The system shall support multiple phone numbers or email addresses for a patient where operationally necessary.

5. **Primary contact designation:** The system shall support the designation of a primary contact separately for each contact type, subject to the approved PatientContact integrity requirements.

6. **Verification status:** The system shall distinguish between contact information that has been verified and information that remains unverified.

7. **Information source:** The source of contact information shall be recorded where required by the approved contact-information specification.

8. **Privacy and access control:** Contact information shall only be accessible to authorised users with a legitimate operational need.

9. **Auditability:** Access, modification and disclosure of contact information shall be subject to appropriate audit requirements.

10. **Ownership and access consistency:** Every patient contact record shall remain associated with its patient and subject to the owning organisation's applicable access restrictions.

### 3.3.7 Organisation Ownership

1. **Explicit ownership:** Every patient record shall belong to exactly one owning healthcare organisation. The owning organisation shall be explicitly associated with the patient record through `organisation_id`.

2. **Patient number uniqueness:** Each patient number shall be unique within its owning organisation. Different organisations may independently assign the same patient number without creating a system-wide conflict.

3. **Ownership integrity:** The system shall maintain consistent organisation ownership across patient records and their associated data. Unauthorised changes to patient ownership shall not be permitted.

4. **Facility consistency:** Where a registration facility is recorded, it must belong to the same organisation that owns the patient record.

5. **Backend enforcement:** All patient record access and operations shall enforce organisation ownership, authorised organisational membership and applicable permissions. Frontend restrictions alone shall not be relied upon for access control.

6. **Cross-organisation access:** Sharing patient information with another organisation shall not automatically change patient ownership. Such access must follow the approved cross-organisation patient information-sharing process and remain subject to appropriate authorisation and auditing.

7. **Associated records:** Patient-related contact, address and other associated records shall remain subject to the ownership and access requirements of their associated patient record.

### 3.3.8 Patient Status

The Patient entity shall maintain a controlled lifecycle status representing the current state of the patient record.

The approved patient lifecycle status values are:

| Status | Description |
|---|---|
| Active | Patient record is currently active. |
| Inactive | Patient record is not currently active. |
| Under Review | Patient record is undergoing an authorised review. |
| Archived | Patient record has entered an approved archival state. |

**Access Restriction**

Access restrictions shall be managed separately from patient record lifecycle status. An authorised restriction may be applied to a patient record without changing its underlying lifecycle status.

#### Patient Status Transition Rules

The Patient Module shall enforce controlled transitions between patient lifecycle statuses as follows:

| Current Status | Permitted Next Status |
|---|---|
| Active | Inactive, Under Review, Archived |
| Inactive | Active, Under Review, Archived |
| Under Review | Active, Inactive, Archived |
| Archived | No routine reactivation. Exceptional restoration requires authorised review. |

The following rules shall govern patient status changes:

1. Only authorised users with appropriate permissions may initiate patient status changes.
2. Every status change must record the previous status and the new status.
3. A reason or justification must be recorded for each status change.
4. The responsible user and date and time of the change must be recorded.
5. Archived patient records must not be routinely reactivated. Exceptional restoration requires authorised review.
6. Patient lifecycle status must remain separate from access restrictions.
7. Applying or removing an access restriction must not automatically change the patient's lifecycle status.

All status changes must be traceable through the system's audit records.

## 3.4 Patient Information Integrity and Validation Summary

The following requirements consolidate the principal field-level integrity rules governing the Patient entity and its associated information.

1. **Patient Identification:** Every patient record must have a unique, system-generated UUID.

2. **Patient Number:** Every patient record must have a non-empty patient number, unique within its owning organisation.

3. **Name Verification:** First name, middle name and last name must each maintain a mandatory, separate verification status using only `VERIFIED`, `UNVERIFIED`, `UNKNOWN` and `NOT_COLLECTED`.

4. **Name and Status Consistency:** A populated name component must have `VERIFIED` or `UNVERIFIED` status. An empty name component must have `UNKNOWN` or `NOT_COLLECTED` status.

5. **Date-of-Birth Accuracy:** A recorded date of birth must have a corresponding accuracy status using only `VERIFIED`, `REPORTED_UNVERIFIED` or `ESTIMATED`. An accuracy status must not exist without its corresponding date of birth.

6. **Estimated Date-of-Birth Source:** An estimated date of birth must have an appropriate information source recorded.

7. **Estimated-Age Consistency:** Estimated age may only be recorded where date of birth is unavailable. Whenever estimated age is recorded, its reference date and information source must also be recorded.

8. **Sex Information Status:** Every patient record must have a valid `sex_information_status` using `RECORDED`, `UNKNOWN` or `NOT_COLLECTED`.

9. **Sex and Status Consistency:** A `RECORDED` status requires a valid controlled sex value. `UNKNOWN` and `NOT_COLLECTED` statuses require the sex field to remain empty.

10. **Contact Information:** Contact details must be maintained through the separate PatientContact entity and remain subject to the approved contact integrity and access requirements.

11. **Organisation Ownership:** Every patient record must reference exactly one valid owning healthcare organisation.

12. **Facility Consistency:** Where a registration facility is recorded, it must belong to the organisation that owns the patient record.

13. **Lifecycle Integrity:** Patient records must use only the approved lifecycle statuses and permitted transitions. Access restrictions must remain separate from lifecycle status.

14. **Audit Integrity:** Patient identity changes, status changes and other relevant modifications must preserve appropriate audit history, including the responsible user and timestamp.

15. **Backend Enforcement:** Organisation ownership, facility consistency, field validation and applicable access permissions must be enforced through appropriate backend and database controls. Frontend restrictions alone must not be treated as sufficient security controls.

These requirements shall guide the detailed database entity design and subsequent technical specification. Any implementation-specific mechanisms shall remain subject to the relevant technical design, review and formal approval processes.

**Section Review and Approval Status:**

- Section: 3
- Deliverable: 1.2
- Title: Patient Information and Field Specification
- Status: Formally Approved
- Approval Status: Formally Approved
- Implementation Status: Not Authorised
- Migration Status: Not Authorised
# 4. Deliverable 1.3: Preliminary Patient Database Entity Design

## 4.1 Design Approach

The patient database design will support organisation-specific patient records, controlled access, duplicate review and authorised information sharing.

The proposed entities below represent logical database concepts. They are not yet approved Django model definitions.

The final implementation may combine or separate some entities following detailed relationship analysis.

## 4.2 Proposed Database Entities

### 4.2.1 Patient

**Purpose:** Stores the core patient identity, registration and organisation ownership information.

**Proposed attributes:**

- `id`
- `organisation_id`
- `patient_number`
- `first_name`
- `middle_name`
- `last_name`
- `first_name_verification_status`
- `middle_name_verification_status`
- `last_name_verification_status`
- `date_of_birth`
- `date_of_birth_accuracy`
- `date_of_birth_source`
- `estimated_age`
- `estimated_age_reference_date`
- `estimated_age_source`
- `sex`
- `sex_information_status`
- `registration_facility_id`
- `registration_date`
- `registered_by_id`
- `status`
- `created_at`
- `updated_at`

**Identity and Ownership Requirements:**

1. The `id` field shall use a system-generated UUID as the primary key.

2. Every patient record must have a non-empty `patient_number` assigned by its owning healthcare organisation. The database shall enforce that the patient number is not empty and is unique within the owning organisation using the combination of `organisation_id` and `patient_number`. Different healthcare organisations may use the same patient number independently.

3. First name, middle name and last name shall be optional at database level.

4. The system shall maintain a separate, mandatory verification status for each patient name component: first name, middle name and last name. Each verification status shall use the following controlled values:

   - `VERIFIED`: The name has been provided and verified.
   - `UNVERIFIED`: The name has been provided but has not yet been verified.
   - `UNKNOWN`: The name was requested, but the patient or informant does not know it or cannot provide it.
   - `NOT_COLLECTED`: The name information was not requested or collected during registration.

   Every patient record must have a valid verification status for all three name components, regardless of whether the name values are provided. Where a name value is provided, its verification status must be either `VERIFIED` or `UNVERIFIED`. Where the status is `UNKNOWN` or `NOT_COLLECTED`, the corresponding name field must remain empty. The system shall preserve the distinction between these statuses.

5. Patient names shall not be invented or treated as verified merely to complete registration.

**Date of Birth and Estimated Age Requirements:**

6. The `date_of_birth` field shall be optional. It may store a date of birth that has been verified, reported but not verified, or explicitly estimated. The accuracy status of the recorded date shall be maintained separately.

7. The `date_of_birth_accuracy` field shall identify whether the recorded date of birth is `VERIFIED`, `REPORTED_UNVERIFIED`, or `ESTIMATED`. An estimated date of birth must be clearly identified as an estimate and must have an appropriate information source recorded.

8. The `estimated_age` field shall be optional and shall store a numerical age when the date of birth is unknown.

9. The `estimated_age_reference_date` field shall record the date on which the estimated age was reported or assessed.

10. The `date_of_birth_source` and `estimated_age_source` fields shall record the respective information sources where operationally appropriate.

11. An estimated age shall never be converted into an invented date of birth.

12. Where a date of birth is available, it shall serve as the sole primary reference for determining the patient's age. The system shall calculate the patient's age from the recorded date of birth when required. A separately maintained estimated age shall not be used as a competing age value when a date of birth is available. Where the date of birth is unavailable, estimated age may be recorded. Whenever `estimated_age` is recorded, both `estimated_age_reference_date` and `estimated_age_source` must be provided.

**Other Registration and Lifecycle Requirements:**

13. The `sex` field shall be optional at database level. The system shall support recording sex information where available and operationally necessary. Its permitted values shall be defined through an approved, controlled data-standard specification. The `sex_information_status` field shall distinguish the following states:

   - `RECORDED`: Sex information has been provided and recorded.
   - `UNKNOWN`: The patient or informant does not know or cannot provide the information.
   - `NOT_COLLECTED`: Sex information was not requested or collected during registration.

Where sex information is recorded, the status shall be `RECORDED`. Where the status is `UNKNOWN` or `NOT_COLLECTED`, the `sex` field shall remain empty. The system shall not infer or automatically populate sex information. Individual programmes may establish additional collection requirements where justified by their operational needs and data-minimisation requirements.

14. Where a `registration_facility_id` is recorded, the facility must belong to the organisation identified by `organisation_id`.
15. The `registration_date` field shall record the date the patient was registered.
16. Each Patient record shall identify the User who originally registered the patient through registered_by_id. The registering User must be authenticated and authorised to register patients within the owning organisation. The original registering User reference shall remain unchanged during subsequent updates to the Patient record.
17. The `status` field shall represent the patient record lifecycle using the approved values: Active, Inactive, Under Review and Archived.
18. Access restrictions shall be managed separately from the patient record lifecycle status.
19. The `created_at` and `updated_at` fields shall maintain the record creation and last modification timestamps.
20. Patient identity changes shall preserve an appropriate audit history.

**Database Integrity Requirements:**

1. **Patient UUID Uniqueness:** Every patient record shall have a unique, system-generated UUID as its primary key.

2. **Patient Number Integrity and Uniqueness:** Every patient record must have a non-empty patient number assigned by its owning healthcare organisation. The database shall prevent empty patient numbers and enforce uniqueness within each owning healthcare organisation using the combination of `organisation_id` and `patient_number`. Different healthcare organisations may use the same patient number independently.

3. **Organisation Ownership:** Every patient record shall reference exactly one valid owning healthcare organisation.

4. **Facility and Organisation Consistency:** Where a registration facility is recorded, the facility must belong to the organisation that owns the patient record.

5. **Name Verification Integrity:** The system shall maintain a separate, mandatory verification status for each patient name component: first name, middle name and last name. Each status shall accept only the approved values `VERIFIED`, `UNVERIFIED`, `UNKNOWN`, and `NOT_COLLECTED`. Where a name value is provided, its verification status must be either `VERIFIED` or `UNVERIFIED`. Where the status is `UNKNOWN` or `NOT_COLLECTED`, the corresponding name field must remain empty. Every patient record must have a valid verification status for all three name components, regardless of whether the name values are provided. The system shall prevent inconsistent combinations of name values and verification statuses and shall preserve the distinction between unknown and uncollected information.

6. **Date of Birth and Estimated Age Integrity:** The system shall preserve the accuracy status and information source of date-of-birth information. The `date_of_birth_accuracy` field shall accept only the approved values `VERIFIED`, `REPORTED_UNVERIFIED`, and `ESTIMATED`. Where `date_of_birth` is populated, `date_of_birth_accuracy` must also be populated. Where `date_of_birth_accuracy` is populated, `date_of_birth` must also be populated. Where the accuracy status is `ESTIMATED`, an appropriate information source must be recorded in `date_of_birth_source`. Where the date of birth is available, it shall serve as the sole primary reference for determining the patient's age, and `estimated_age` must remain empty. Where the date of birth is unavailable, estimated age may be recorded. Whenever `estimated_age` is populated, both `estimated_age_reference_date` and `estimated_age_source` must also be populated. The system shall prevent conflicting age representations and shall never convert an estimated age into an invented date of birth.

7. **Sex Information Integrity:** Every patient record must have a valid `sex_information_status` value. The field shall accept only the approved values `RECORDED`, `UNKNOWN`, and `NOT_COLLECTED`. Where the status is `RECORDED`, the `sex` field must contain a value from the approved controlled data standard. Where the status is `UNKNOWN` or `NOT_COLLECTED`, the `sex` field must remain empty. The system shall prevent inconsistent combinations of sex information and its status and shall not infer or automatically populate sex information.

8. **Patient Lifecycle Integrity:** Patient records shall use only the approved lifecycle statuses: Active, Inactive, Under Review and Archived. Access restrictions shall be managed separately from lifecycle status.

9. **Audit Integrity:** Patient identity changes and other relevant modifications shall preserve an appropriate audit history, including the responsible user and timestamp.

10. **Approval Scope:** Proposed attributes, identity and ownership requirements, date-of-birth and estimated-age requirements, registration and lifecycle requirements, original registrar accountability and preservation requirements, and database integrity requirements.

**Backend Ownership and Access Enforcement:** Organisation ownership, facility consistency and applicable access permissions shall be validated and enforced by the backend. Frontend restrictions alone shall not be treated as security controls.

The proposed attributes and constraints remain subject to detailed database modelling, relationship analysis and formal design approval before implementation.

**Design Review and Approval Status:**

- Entity: Patient
- Section: 4.2.1
- Status: Formally Approved
- Approval Scope: Proposed attributes, identity and ownership requirements, date-of-birth and estimated-age requirements, registration and lifecycle requirements, original registrar accountability and preservation requirements, and database integrity requirements.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

### 4.2.2 PatientContact

**Purpose:** Stores patient phone numbers and email addresses as separate contact records, supporting multiple contact details for each patient where operationally necessary.

**Proposed attributes:**

- `id`
- `patient_id`
- `contact_type`
- `contact_value`
- `is_primary`
- `verification_status`
- `information_source`
- `created_at`
- `updated_at`

**Contact Information Requirements:**

1. The `id` field shall use a system-generated UUID as the primary key.
2. The `patient_id` field shall identify the patient to whom the contact information belongs.
3. The `contact_type` field shall identify the type of contact information, initially supporting phone numbers and email addresses.
4. The `contact_value` field shall store the actual phone number or email address.
5. The system shall support multiple phone numbers and email addresses for a patient where operationally necessary.
6. The `is_primary` field shall identify whether a contact record is designated as the primary contact for its contact type.
7. For each patient, no more than one phone contact and no more than one email contact may be designated as primary at the same time. Primary contact designation shall be enforced separately for each contact type.
8. The `verification_status` field shall distinguish between verified and unverified contact information.
9. The `information_source` field shall record the source of the contact information where operationally appropriate.
10. The `created_at` and `updated_at` fields shall maintain contact record creation and modification timestamps.

**Security and Audit Requirements:**

- Contact information shall only be accessible to authorised users with a legitimate operational need.
- Access to, modification of and disclosure of contact information shall be appropriately audited.
- Contact information shall be protected against unauthorised access and disclosure.
- Changes to contact information shall preserve an appropriate audit history.

**Database Integrity Requirements:**

- Every contact record must be associated with an existing patient record.
- Contact records must remain subject to the owning organisation's patient data access restrictions.
- Multiple contact records must be supported without requiring every patient to have a phone number or email address.

The final database constraints, contact validation rules and primary-contact selection rules will be defined during detailed database and workflow design.

**Design Review and Approval Status:**

- Entity: PatientContact
- Section: 4.2.2
- Status: Formally Approved
- Approval Scope: Proposed attributes, patient-to-contact relationship, supported contact types, multiple-contact requirements, primary-contact rules, verification and information-source requirements, security and audit requirements, and database integrity requirements.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

### 4.2.3 PatientAddress

**Purpose:** Stores patient residential, permanent, mailing and other relevant address information, supporting multiple addresses and the preservation of address history where operationally necessary.

**Proposed attributes:**

- id
- patient_id
- address_type
- address_line
- address_line_2
- city
- state
- country
- postal_code
- is_primary
- verification_status
- information_source
- effective_from
- effective_to
- created_at
- updated_at

**Address Information Requirements:**

1. The `id` field shall use a system-generated UUID as the primary key.
2. The `patient_id` field shall identify the patient to whom the address belongs.
3. The `address_type` field shall identify the purpose or classification of the address, initially supporting residential, permanent and mailing addresses.
4. The `address_line` and `address_line_2` fields shall store the main address details and additional address information where applicable.
5. The `city`, `state`, `country` and `postal_code` fields shall capture the relevant geographical address information. The postal code shall be optional.
6. The system shall support multiple address records for a patient where operationally necessary.
7. The `is_primary` field shall identify whether an address is designated as the patient's primary address.
8. For each patient, no more than one address of each address type may be designated as primary at the same time. Primary address designation shall be enforced separately for each address type.
9. The `verification_status` field shall distinguish between verified and unverified address information.
10. The `information_source` field shall record the source of address information where operationally appropriate.
11. The `effective_from` field shall record when an address becomes effective.
12. The `effective_to` field shall record when an address ceases to be current, where applicable.
13. Address changes shall preserve appropriate historical records rather than routinely overwriting previous addresses.

**Security and Audit Requirements:**

- Address information shall only be accessible to authorised users with a legitimate operational need.
- Access to and modification of patient address information shall be appropriately audited.
- Address information shall be protected against unauthorised access and disclosure.
- Historical address information shall remain subject to applicable access restrictions.

**Database Integrity Requirements:**

- Every address record must be associated with an existing patient record.
- Address records must remain subject to the owning organisation's patient data access restrictions.
- The system shall support multiple address records without requiring every patient to provide an address.
- Primary address designation and address history rules shall be enforced through appropriate database constraints and application logic.

The final database constraints, address validation rules and address history procedures will be defined during detailed database and workflow design.

**Design Review and Approval Status:**

- Entity: PatientAddress
- Section: 4.2.3
- Status: Formally Approved
- Approval Scope: Proposed attributes, patient-to-address relationship, supported address types, multiple-address requirements, primary-address rules, verification and information-source requirements, effective dates, historical address preservation, security and audit requirements, and database integrity requirements.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

### 4.2.4 PatientDuplicateCandidate

**Purpose:** Records potential duplicate patient matches identified by the system to support controlled detection, investigation and human review of possible duplicate patient records.

**Proposed attributes:**

- id
- patient_id
- candidate_patient_id
- review_status
- created_at
- updated_at

**Design requirements:**

1. Each duplicate candidate record must have a UUID primary key.
2. The `patient_id` field identifies the original patient record being checked.
3. The `candidate_patient_id` field identifies the other patient record considered a possible match.
4. Both patient records must belong to the same owning healthcare organisation during the initial implementation.
5. Each pair of patient records must be treated as one unique comparison, regardless of the order in which the two patient records are referenced. A comparison between Patient A and Patient B must be recognised as the same comparison as Patient B and Patient A. The system must prevent the creation of separate duplicate candidate records for the same patient pair within the same owning healthcare organisation.
### DD-01: Database-Level Enforcement of Candidate Pair Uniqueness

The uniqueness requirement for each patient pair must be enforced at the database level as well as by application logic. The final database design must ensure that the same two patient records cannot be represented by more than one PatientDuplicateCandidate within the same owning healthcare organisation, regardless of the order in which the patient references are supplied.

The technical implementation must preserve the semantic meaning of `patient_id` and `candidate_patient_id` while providing an order-independent uniqueness guarantee. The specific database constraint or enforcement mechanism shall be defined during detailed technical design and formally reviewed before implementation.

Application-level checks alone shall not be considered sufficient to guarantee candidate-pair uniqueness under concurrent operations.

6. The duplicate detection process shall use available and authorised patient information to identify potential duplicate records within the same owning healthcare organisation. The detection process shall record each detection or reassessment as a separate PatientDuplicateDetectionEvent associated with the relevant duplicate candidate record.

7. Each PatientDuplicateDetectionEvent must have one or more associated PatientDuplicateDetectionEvidence records identifying the patient-information fields evaluated during that detection event. Each evidence record must contain a valid field identifier and an approved comparison outcome.

8. The PatientDuplicateDetectionEvent entity shall record the reason the patient pair was flagged, the matching method or rule used, and the similarity score where the selected method supports one.

9. The matching reason and matching method shall serve distinct purposes. The matching reason shall describe why the patient pair was identified as a potential duplicate, while the matching method shall identify the rule, technique or algorithm used to detect the potential match.

10. Matching scores, detection methods and comparison evidence shall support explainability and prioritisation for human review only. No matching result, score or algorithm shall independently confirm that two patient records belong to the same individual or automatically merge, delete or modify patient records.
11. Every potential duplicate must undergo human review by an appropriately authorised user.
12. The review process must support the following statuses:
    - Pending Review
    - Confirmed Duplicate
    - Not a Duplicate
    - Inconclusive
13. The reviewer must be recorded when a review decision is made.
14. Review notes should capture the justification for the decision where operationally appropriate.
15. The system must record when a potential duplicate is identified and when it is reviewed.
16. A confirmed duplicate decision must not automatically merge, delete or transfer either patient record.
17. Any subsequent record correction, consolidation or other action must follow a separately authorised and auditable process.
18. Persistent Duplicate Candidate and Historical Record Management
The system must maintain one persistent duplicate candidate record for each unique patient pair within the same owning healthcare organisation. Repeated detection or re-evaluation of the same patient pair must not create another candidate record or overwrite previous detection and review history. Each subsequent detection or re-evaluation must be recorded as a separate historical event, while every review decision must be preserved with the reviewer's identity, decision, rationale, and timestamp. The system must maintain the historical relationship between the duplicate candidate, its detection events, and its review decisions to support traceability, auditability, and future reassessment.
19. The `matching_reason` and `matching_method` attributes must serve distinct purposes. `matching_reason` must describe why the patient pair was identified as a potential duplicate, while `matching_method` must identify the rule, technique or algorithm used to detect the potential match. Both attributes must be recorded to support explainability, review and auditability.
20. The initial duplicate detection process must support the following matching methods:

   - **Exact Matching:** Identifies potential duplicates through identical values in selected patient information fields.
   - **Normalised Matching:** Compares patient information after standardising differences such as letter case, spacing and common formatting variations.
   - **Fuzzy Matching:** Identifies potentially similar patient information despite spelling differences, typographical errors or minor variations.
   - **Rule-Based Matching:** Combines multiple predefined matching conditions across available patient information fields to identify potential duplicates.

These methods must support duplicate candidate identification and prioritisation only. No matching method, similarity score or combination of matching conditions may independently confirm a duplicate or automatically merge patient records. Every candidate must undergo authorised human review.
21. The optional `match_score` attribute must use a standard numerical scale from 0 to 100, where higher values represent stronger measured similarity between the two patient records. A score of 100 indicates the highest similarity recognised by the matching method and must not be interpreted as proof of patient identity or confirmation of a duplicate. The score may remain empty where the matching method cannot produce a meaningful numerical result. Every recorded score must be associated with its matching method and supporting detection evidence. The score must only support candidate prioritisation and must never independently determine a review decision or trigger automatic record merging.
22. Matching thresholds must be configurable for individual matching methods and matching rules rather than relying on one universal similarity threshold. Thresholds must be appropriately calibrated using authorised and reviewed patient-record examples. They must support the prioritisation of potential duplicate candidates for human review and must never independently confirm duplicate identity or trigger automatic record merging. Changes to matching thresholds and related detection configurations must be recorded in the system audit history, including the change date, responsible user and configuration details.
23. Every duplicate detection event must preserve sufficient evidence and metadata to explain how a potential match was identified. The recorded information must include:

   - The patient information field identifiers that contributed to the potential match.
   - The matching method and applicable matching rule.
   - The similarity score, where available.
   - The matching threshold or configuration applied during detection.
   - The date and time of detection.
   - The matching algorithm or configuration version used.

The system must preserve field identifiers and relevant detection metadata without unnecessarily copying actual patient information values into duplicate-candidate or detection-history records. This information must support traceability, auditability and subsequent review, including when matching rules or configurations change.
24. The initial duplicate detection process must use the following patient information fields where available and authorised:

   - **Patient Names:** First name, middle name and last name.
   - **Date of Birth:** Including the recorded date-of-birth accuracy status.
   - **Phone Numbers:** Retrieved from the patient's associated contact records.
   - **Organisation-Specific Patient Numbers:** Used to identify potential formatting differences, transcription errors or near-matches where appropriate, rather than relying solely on exact matching.

Duplicate detection comparisons must initially be restricted to patient records belonging to the same healthcare organisation. Missing patient information must not be invented or treated as a matching value. The system must access only information authorised for duplicate detection and must not unnecessarily copy actual patient information values into candidate or detection-history records. No single matching field or combination of matching results may independently confirm a duplicate or automatically merge patient records. All identified candidates must undergo authorised human review.
25. The duplicate detection process must handle missing and incomplete patient information as follows:

   - Only patient information fields available for both records may be compared.
   - Missing information must not be treated as either a matching value or a conflicting value.
   - A potential duplicate must not be automatically rejected solely because some patient information fields are missing.
   - The system must record which fields were available, compared and matched during each detection event.
   - Any similarity score generated must reflect only the fields actually compared and must not misrepresent the strength of the available evidence.
   - Where insufficient information exists to support a meaningful comparison or similarity score, the system must record that limitation rather than generate a misleading result.

These rules must support reliable duplicate identification while preserving the distinction between unavailable information and information that has been compared and found to differ.
26. The `review_status` field must maintain the current review status of the duplicate candidate. It must use the approved controlled values: Pending Review, Confirmed Duplicate, Not a Duplicate and Inconclusive. Every newly created candidate must initially have the Pending Review status. At creation, a candidate may have no associated PatientDuplicateReview record because candidate creation does not constitute a human review decision. The first PatientDuplicateReview record must be created when an authorised reviewer makes the first review decision. Where one or more review records exist, the candidate's current review status must correspond to the resulting status in the latest valid authorised review record. The current status must be updated only through an authorised review process, and the candidate's current status and its corresponding review-history record must remain consistent.

### Duplicate-Detection Entity Group: Conceptual Approval Status

The conceptual design of the four related duplicate-detection entities has been accepted as a coherent entity group, including their documented purposes, responsibilities and relationships.

The four entities are:

1. `PatientDuplicateCandidate`
2. `PatientDuplicateDetectionEvent`
3. `PatientDuplicateDetectionEvidence`
4. `PatientDuplicateReview`

This conceptual acceptance confirms the overall design arrangement and the relationships among the four entities.

`PatientDuplicateReview` retains its separately recorded formal approval within its previously documented limited scope. This existing approval is not extended to technical implementation or database enforcement.

The conceptual acceptance of the complete entity group does not constitute approval of detailed technical design decisions, including database constraints, indexes, field types, transaction handling, concurrency controls or enforcement mechanisms. These matters remain subject to detailed technical design and review.

Implementation and database migration remain **Not Authorised**.

1. **PatientDuplicateCandidate:** Maintains the persistent record of a potential duplicate patient pair, including its current review status and relevant current-state information.

2. **PatientDuplicateDetectionEvent:** Maintains the historical record of each detection or reassessment event, including the matching reason, detection method, matching score where available, applicable threshold, configuration details and event timestamp.

3. **PatientDuplicateDetectionEvidence:** Maintains structured, field-level evidence for each detection event, identifying the patient-information fields evaluated, their comparison outcomes and whether they contributed to identifying the potential duplicate.

4. **PatientDuplicateReview:** Maintains the historical record of each human review decision, including the reviewer, previous and new review statuses, decision notes, reopening justification where applicable, and review timestamp.

Each supporting record must be linked to its corresponding parent entity. Historical detection events, comparison evidence and review decisions must remain preserved and must not be overwritten when a candidate is reassessed.

**Entity Relationships and Cardinality (Approval Status Varies by Relationship):**

The PatientDuplicateCandidate supporting entities shall maintain the following relationships:

1. **PatientDuplicateCandidate to PatientDuplicateDetectionEvent:** One-to-many relationship. A single duplicate candidate may have multiple detection or reassessment events over time. Each detection event must belong to exactly one duplicate candidate.

2. **PatientDuplicateCandidate to PatientDuplicateReview:** One-to-many relationship. A single duplicate candidate may have multiple review decisions over time. Each review record must belong to exactly one duplicate candidate.

3. **PatientDuplicateCandidate to Patient:** Each candidate must reference exactly two distinct patient records through its original patient and candidate patient relationships. Both patient records must belong to the same owning healthcare organisation during the initial implementation.

4. **PatientDuplicateDetectionEvent to PatientDuplicateDetectionEvidence:** One-to-many relationship. A single detection event may have multiple field-level evidence records. Each evidence record must belong to exactly one detection event.

The system must enforce the required relationships and referential integrity. Historical detection events, evidence records and review decisions must remain associated with their original parent records and must not be deleted or overwritten when the candidate's current review status changes.

The final foreign-key implementation, database constraints and indexing strategy remain subject to detailed technical design and approval.

**Proposed Entity: PatientDuplicateDetectionEvent**

**Purpose:** Records every duplicate-detection or reassessment event associated with a PatientDuplicateCandidate, preserving the matching evidence and configuration used at the time of detection.

**Proposed Attributes:**

| Attribute | Description |
|---|---|
| `id` | UUID primary key generated by the system. |
| `candidate_id` | Foreign key linking the event to its PatientDuplicateCandidate record. |
| `matching_reason` | Records why the patient pair was identified as a potential duplicate. |
| `matching_method` | Identifies the matching method used during the detection event. |
| `match_score` | Numerical similarity score, where the matching method produces a meaningful score. |
| `threshold_applied` | Records the matching threshold applied during the detection event, where applicable. |
| `configuration_version` | Identifies the version of the matching rules, algorithm or configuration used. |
| `detection_result` | Records the outcome of the detection event. |
| `detected_at` | Records the date and time the detection event occurred. |
| `created_at` | Records when the event record was created. |

**Detection Result Requirements:**

The `detection_result` attribute must use the following controlled values:

1. **NEW_CANDIDATE_IDENTIFIED:** Indicates that a potential duplicate patient pair has been identified for the first time and a new PatientDuplicateCandidate record has been created.

2. **EXISTING_CANDIDATE_REASSESSED:** Indicates that a previously identified patient pair has been detected again. A new PatientDuplicateDetectionEvent must be recorded against the existing PatientDuplicateCandidate record rather than creating another candidate record.

Repeated detection must preserve the existing candidate's review status and historical review decisions. Detection activity must not automatically change a candidate's human review status or trigger patient-record merging, deletion or modification.

**Detection Evidence Requirements:**

1. Every detection event must have one or more associated PatientDuplicateDetectionEvidence records identifying the patient-information fields evaluated during that event.
2. Each evidence record must identify the evaluated field, its comparison outcome and whether it contributed to identifying the potential duplicate.
3. The system must distinguish fields that matched, fields that differed and fields that were unavailable or could not be compared.
4. A field that was unavailable or could not be compared must not be incorrectly classified as a match or a difference.
5. Evidence records must identify field names or identifiers without unnecessarily storing actual patient information values.
6. All evidence records must remain associated with their specific detection event to preserve the comparison evidence used at that time.

**Proposed Supporting Entity: PatientDuplicateDetectionEvidence**

**Purpose:** Stores structured, field-level evidence for each patient-information comparison performed during a duplicate-detection event. It records the comparison outcome and whether the evaluated field contributed to identifying a potential duplicate, without unnecessarily copying actual patient information values.

**Proposed Attributes:**

| Attribute | Description |
|---|---|
| `id` | UUID primary key generated by the system. |
| `detection_event_id` | Foreign key linking the evidence record to its PatientDuplicateDetectionEvent. |
| `field_identifier` | Identifies the patient-information field evaluated during the comparison. |
| `comparison_outcome` | Records the outcome of the field-level comparison. |
| `contributed_to_match` | Indicates whether the evaluated field contributed to identifying the potential duplicate. |
| `created_at` | Records when the evidence record was created. |

**Comparison Outcome Requirements:**

The `comparison_outcome` attribute must use the following controlled values:

1. **MATCH:** The evaluated field produced a matching result.
2. **DIFFERENT:** The evaluated field produced a different result.
3. **UNAVAILABLE:** The required information was unavailable in one or both patient records.
4. **NOT_COMPARABLE:** The available information could not be reliably compared using the applicable matching method.

#### Formally Approved Supporting Entity (Limited Scope): PatientDuplicateReview

**Purpose:**

The PatientDuplicateReview entity maintains the historical record of each human review decision made concerning a potential duplicate patient pair. It records the authenticated reviewer, previous and new review statuses, decision notes, reopening justification where applicable, and the date and time of each review decision.

Each review record must be associated with its corresponding PatientDuplicateCandidate. Multiple review records may exist for one candidate to preserve the complete history of initial reviews, subsequent reassessments and authorised reopening decisions.

**Approved Attributes (Limited Scope):**

| Attribute | Description |
|---|---|
| `id` | UUID primary key generated by the system. |
| `candidate_id` | Foreign key linking the review record to its PatientDuplicateCandidate record. |
| `reviewer_id` | Identifies the authenticated system user who made the review decision. |
| `previous_status` | Records the candidate's review status immediately before the review decision. |
| `new_status` | Records the review status assigned by the reviewer. |
| `review_notes` | Records the reviewer's explanation and supporting justification for the decision, where required. |
| `reopening_justification` | Records the documented justification for reopening a previously reviewed candidate, where applicable. |
| `reviewed_at` | Records the date and time the review decision was made. |
| `created_at` | Records when the review-history record was created. |

**Review Decision Requirements:**

1. Every review decision must generate a separate PatientDuplicateReview record.
2. Each review record must be associated with exactly one PatientDuplicateCandidate.
3. Every review decision must identify the authenticated reviewer responsible for the decision.
4. The reviewer must have the appropriate permissions to review or reopen the candidate.
5. The system must record both the previous and new review statuses for every review decision.
6. The `new_status` attribute must use the approved controlled values: Pending Review, Confirmed Duplicate, Not a Duplicate and Inconclusive.
7. A new candidate must initially have the Pending Review status.
8. Only authorised reviewers may change a candidate's review status.
9. Review-status transitions must follow an approved transition process. A candidate with Pending Review status may transition to Confirmed Duplicate, Not a Duplicate or Inconclusive following an authorised review decision. A candidate with Confirmed Duplicate or Not a Duplicate status may return to Pending Review only through the authorised formal reopening process, supported by a documented reopening justification. A candidate with Inconclusive status may be reassessed when additional relevant information becomes available, with every reassessment recorded in a new PatientDuplicateReview record, including when the resulting status remains Inconclusive. No status transition may bypass reviewer authorisation or historical recording.
10. A review decision must not automatically merge, delete, modify or transfer patient records.
11. Every review decision must preserve the reviewer identity, previous status, new status, decision notes where applicable and review timestamp.

**Review Notes and Reopening Justification Requirements:**

1. Review notes are not mandatory while a candidate remains Pending Review.
2. A Confirmed Duplicate decision must include notes explaining the supporting evidence.
3. A Not a Duplicate decision must include notes explaining why the records represent different individuals.
4. An Inconclusive decision must include notes explaining the insufficient, missing or conflicting information.
5. Reopening a previously reviewed candidate must include a documented reopening justification.
6. Review notes and reopening justifications must remain associated with their respective review-history records.
7. Existing review notes and justifications must not be overwritten or deleted when a subsequent review or reopening occurs.

**Reviewer Accountability and Audit Requirements:**

1. Every review decision must be traceable to an authenticated system user.
2. The reviewer identity and review timestamp must be recorded automatically by the system.
3. Reviewers must not be permitted to alter or delete previously recorded review decisions.
4. Subsequent reviews and reopening decisions must generate new historical records rather than overwrite previous records.
5. Review-history records must be protected against unauthorised modification and deletion.
6. Access to review history must be restricted to appropriately authorised users and available for audit purposes.

**Database Integrity Requirements:**

1. Every review record must have a unique UUID primary key.
2. Every review record must reference an existing PatientDuplicateCandidate.
3. Every review record must reference a valid authenticated system user as its reviewer.
4. Previous and new review statuses must use the approved controlled status values.
5. Confirmed Duplicate, Not a Duplicate and Inconclusive decisions must have mandatory review notes.
6. Reopening decisions must have a mandatory reopening justification.
7. Review timestamps must be recorded and must not be left dependent on manual user entry.
8. Multiple review records must be permitted for the same PatientDuplicateCandidate to preserve review history.
9. Historical review records must remain protected against unauthorised modification or deletion.
10. The candidate's current `review_status` must remain consistent with the latest authorised review decision.
11. Updates to the candidate's current review status and creation of the corresponding review-history record must be handled as one database transaction to prevent inconsistent records.

**Entity Relationship and Cardinality:**

One PatientDuplicateDetectionEvent may have multiple PatientDuplicateDetectionEvidence records. Each evidence record must belong to exactly one detection event.

Every evidence record must identify the field evaluated, its comparison outcome and whether it contributed to the potential match. The system must preserve these records as part of the historical evidence for their associated detection event.

Actual patient information values must not be unnecessarily copied into the evidence records. Access to the evidence must respect the owning organisation's patient-data access restrictions.

The final field types, controlled values, validation rules and database constraints remain subject to detailed design review and approval.

The detection event must preserve the matching evidence and configuration applicable at the time of detection. Subsequent changes to matching methods, thresholds or configurations must not overwrite historical detection-event information.

This entity records automated or system-initiated detection activity. Human review decisions must be maintained separately in PatientDuplicateReview.

The final field types, controlled values, validation rules and database constraints remain subject to detailed design review and approval.

**Security and audit requirements:**

- Only authorised users with appropriate patient-record permissions may review duplicate candidates.
- Access to duplicate-candidate records must respect the owning organisation's data-access restrictions.
- Patient information used during duplicate detection and review must not be exposed to unauthorised users.
- Duplicate identification, review decisions and subsequent actions must be appropriately audited.
- Review decisions must preserve the identity of the reviewer and the history of the decision.
- Duplicate detection must not create unrestricted patient searches across healthcare organisations.

**Database integrity requirements:**

- Both patient references must point to valid patient records.
- A patient record must not be compared with itself.
- The database and application logic must enforce uniqueness of each patient pair within its owning healthcare organisation, regardless of the order of the patient references. The same two patient records must not generate separate duplicate candidate records when their reference order is reversed.
- Every PatientDuplicateDetectionEvent must have one or more associated PatientDuplicateDetectionEvidence records identifying the patient-information fields evaluated during the detection event. Each evidence record must contain a valid field identifier and an approved comparison outcome. The database and application logic must prevent detection events from being recorded without their required comparison evidence.
- Duplicate candidate records must not create unnecessary repeated comparisons.
- Review status, reviewer information and review timestamps must remain consistent.
- Final uniqueness constraints, comparison rules and validation procedures must be defined before implementation.

**Implementation restriction:**

The initial implementation must support duplicate detection and human review only. Automatic patient-record merging, deletion and cross-organisation patient matching are not permitted under this design.

**Design Review and Approval Status:**

- Supporting Entity: PatientDuplicateReview
- Parent Section: 4.2.4
- Status: Formally Approved
- Approval Scope: Proposed attributes, candidate-to-review relationship, human review decisions, controlled review-status transitions, review notes, reopening justification, reviewer accountability, audit requirements, and database integrity requirements.
- Approval Limitation: This approval applies only to PatientDuplicateReview. It does not constitute approval of the complete duplicate-detection entity group or Section 4.2.4.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

### 4.2.5 PatientSharingRequest

**Purpose:** Records and manages formal requests by authorised users of one healthcare organisation to access specified patient information owned by another healthcare organisation.

**Proposed attributes:**

- id
- patient_id
- owning_organisation_id
- requesting_organisation_id
- requesting_user_id
- purpose
- requested_scope
- legal_basis_reference
- supporting_evidence_reference
- request_status
- requested_at
- review_due_at
- clarification_due_at
- approval_expires_at
- expired_at
- withdrawn_at
- created_at
- updated_at

**Design requirements:**

1. Each sharing request must have a UUID primary key.
2. The `patient_id` field identifies the patient whose information is being requested.
3. The `owning_organisation_id` field identifies the healthcare organisation responsible for the patient record.
4. The `requesting_organisation_id` field identifies the receiving organisation seeking access.
5. The requesting organisation must be different from the owning organisation.
6. The `requesting_user_id` field identifies the authorised user who submitted the request on behalf of the requesting organisation.
7. The `purpose` field must describe the specific operational reason for requesting access.
8. The `requested_scope` field must identify the exact patient information or records being requested. Requests must not automatically grant access to the patient's entire record.
9. The `legal_basis_reference` field records the applicable legal basis or authorisation reference supporting the request, subject to appropriate legal and organisational review.
10. The `supporting_evidence_reference` field may reference supporting documentation or evidence where required. Such evidence must be stored and accessed securely.
11. Every patient-information sharing request must be reviewed by a designated Patient Data Approver authorised by the owning healthcare organisation. The initial implementation shall use a single-level approval hierarchy. Only the designated approver may approve or reject a request on behalf of the owning organisation. The approver must review the requesting organisation, requesting user, patient record, requested information, stated purpose, applicable legal basis or authorisation, and supporting evidence where required. The approver may approve, reject or return the request for clarification. The system must record the approver's identity, decision, date and time, and justification.
12. The review process must support the following request statuses:
    - Pending Review
    - Requires Clarification
    - Approved
    - Rejected
    - Withdrawn
    - Expired
13. Every significant action and status transition associated with a PatientSharingRequest must be recorded in the associated PatientSharingRequestHistory entity. Each record must identify the responsible user or system process, as applicable.

14. The PatientSharingRequestHistory entity must preserve the event type, relevant decision notes, previous and resulting request statuses, and other event-specific information for every recorded lifecycle event.

15. The PatientSharingRequestHistory entity must record the date and time of every significant lifecycle event. The main PatientSharingRequest entity must maintain the current request status, while the associated history records preserve the complete chronological history of the request.
16. A requesting organisation may withdraw a request before access is granted.
17. Approval of a sharing request must not automatically provide unrestricted access to patient information. Access must be established through the separately controlled PatientSharingAccess process.
18. Every request must be associated with the correct patient ownership and requesting organisation.
19. A request must not be treated as proof of lawful authority merely because a legal basis reference has been supplied.
20. **Permitted Status Transitions:** The system must enforce the following request-status transitions:

    - Pending Review may transition to Requires Clarification, Approved, Rejected, Withdrawn or Expired.
    - Requires Clarification may transition to Pending Review, Rejected, Withdrawn or Expired.
    - Approved may transition to Withdrawn or Expired only where PatientSharingAccess has not yet been established.
    - Rejected, Withdrawn and Expired are terminal statuses. A new sharing request must be submitted if access is still required.

21. **Clarification Resubmission:** When the requesting organisation submits the required clarification, the request must return to Pending Review. The original clarification request and submitted response must remain preserved in the associated PatientSharingRequestHistory records.

22. **Withdrawal Conditions:** The requesting organisation may withdraw a request while it is Pending Review or Requires Clarification. An Approved request may only be withdrawn before PatientSharingAccess has been established. Withdrawal must be performed by an authorised user of the requesting organisation and appropriately recorded.

23. **Review Deadline:** Every request awaiting review must have a review deadline determined by a configurable organisational policy. This requirement applies to both the initial review following request submission and subsequent reviews following the submission of clarification responses. When an accepted clarification response causes a request to return to Pending Review, the system must assign a fresh review deadline in accordance with the applicable organisational policy and update `review_due_at` to reflect the new deadline. Previous deadline information and associated lifecycle events must remain preserved in the PatientSharingRequestHistory records. If an applicable review deadline passes without a review decision, the request must transition to Expired through the authorised system process.

24. **Clarification Deadline:** Every request returned for clarification must have a clarification deadline determined by a configurable organisational policy. If the required clarification is not submitted before the deadline, the request must transition to Expired.

25. **Approval Validity:** An approved sharing request must have a defined approval-validity period. If PatientSharingAccess is not established before the approval validity expires, the request must transition to Expired.

26. **Expiry Recording:** Every expiry event must record the applicable deadline, actual expiry date and time, and reason for expiry. The resulting status change must be appropriately preserved in the request history and audit records.

27. **Access Separation:** Once PatientSharingAccess has been established, the original sharing request must not be withdrawn or expired as a means of terminating that access. Existing access must instead be managed through the separately controlled PatientSharingAccess revocation and expiry procedures.

28. **Transition Authorisation and Integrity:** Every status transition must be validated by the backend against the approved transition rules. Unauthorised or invalid transitions must be rejected. The previous status, resulting status, responsible actor or system process, and transition timestamp must be appropriately recorded.

**Security and audit requirements:**

- Only authorised users may submit or review patient information sharing requests.
- The requesting user must have appropriate permissions within the requesting organisation.
- Only authorised personnel of the owning organisation or its designated authority may approve or reject requests.
- Requests must be limited to the stated purpose and minimum necessary information.
- Supporting evidence and legal-basis references must be protected against unauthorised access or disclosure.
- Request submissions, reviews, approvals, rejections and withdrawals must be appropriately audited.
- The system must preserve the identity of the requester and reviewer and the history of the request.
- Cross-organisation requests must not create unrestricted access to patient records.

**Database integrity requirements:**

- Every request must reference a valid patient record.
- The owning organisation must correspond to the patient's actual owning organisation.
- The requesting organisation must be valid and different from the owning organisation.
- The requesting user must have an appropriate membership and authorisation within the requesting organisation.
- Review decisions must be associated with an authorised reviewer.
- Request status, review timestamps and withdrawal information must remain consistent.
- The final design must define appropriate constraints, validation rules and relationships with PatientSharingAccess.

**Implementation restriction:**

This entity records and manages sharing requests. It does not independently grant access to patient information. Approved access must be established, scoped, time-limited where appropriate and controlled through the PatientSharingAccess entity.



**Proposed Supporting Entity: PatientSharingRequestHistory**

**Purpose:**

The PatientSharingRequestHistory entity maintains a permanent, chronological and auditable record of significant actions, decisions, status transitions, deadline-setting events and authorised corrections associated with a PatientSharingRequest.

It records actions performed by authorised users and automated system processes, including request submission, approval, rejection, clarification requests, clarification submissions, withdrawals, automatic expiry and historical record corrections.

Each history record must be associated with exactly one PatientSharingRequest. A single sharing request may have multiple history records, preserving the sequence of events throughout its lifecycle.

The entity also preserves historical deadline information independently of the current operational deadline fields maintained by PatientSharingRequest.

**Proposed Attributes:**

| Attribute | Description |
|---|---|
| `id` | UUID primary key generated by the system. |
| `sharing_request_id` | Foreign key linking the history record to its PatientSharingRequest. |
| `actor_type` | Identifies whether the event was initiated by an authorised USER or an automated SYSTEM process. |
| `actor_user_id` | Identifies the authenticated user responsible for a user-initiated event. It must be NULL for system-initiated events. |
| `actor_system` | Identifies the automated system process responsible for a system-initiated event. It must be populated for system-initiated events and NULL for user-initiated events. |
| `previous_status` | Records the request status immediately before the event. It may be NULL for the initial SUBMIT_REQUEST event. |
| `new_status` | Records the request status resulting from the event. For CORRECT_HISTORY_RECORD, it must reflect the existing request status without changing it. |
| `event_type` | Identifies the type of event recorded using approved controlled values. |
| `decision_notes` | Records the reviewer's explanation or justification for approval or rejection decisions. |
| `clarification_details` | Records the additional information or clarification requested by the owning organisation's approver. |
| `clarification_response` | Records the response or additional information submitted by the requesting organisation. |
| `deadline_type` | Identifies the type of deadline established, revised or referenced by the event. Controlled values are REVIEW, CLARIFICATION and APPROVAL_VALIDITY. |
| `deadline_at` | Records the date and time of the applicable review, clarification or approval-validity deadline. |
| `expiry_reason` | Records the specific condition responsible for the sharing request's expiry. |
| `corrects_history_id` | Nullable self-referencing foreign key identifying the original history record being corrected. |
| `correction_reason` | Records the reason for creating a historical correction. |
| `occurred_at` | Records the actual date and time the event occurred. |
| `created_at` | Records when the history record was persisted in the database. |

**Design Requirements:**

1. **History Record Creation:** Every significant user-initiated or system-initiated action associated with a PatientSharingRequest must generate a separate history record. Every deadline-setting or deadline-revision action must be captured in the same history record as the lifecycle event that establishes or revises the deadline. Historical correction events must generate separate records.

2. **Actor Identification:** Every history record must identify whether the event was initiated by an authorised user or an automated system process through `actor_type`. For USER-initiated events, `actor_user_id` must identify the responsible authenticated user and `actor_system` must be NULL. For SYSTEM-initiated events, `actor_system` must identify the responsible automated process and `actor_user_id` must be NULL. Both actor identification fields must remain consistent with `actor_type`.

3. **Status History:** The `previous_status` field must record the request status immediately before the event, while `new_status` must record the resulting status. For the initial SUBMIT_REQUEST event, `previous_status` must be NULL and `new_status` must be Pending Review. Subsequent lifecycle events must record the actual previous and resulting statuses. For CORRECT_HISTORY_RECORD, both fields must reflect the request's existing status without changing it.

4. **Controlled Event Types:** The controlled event types shall include:

   - SUBMIT_REQUEST
   - APPROVE
   - REJECT
   - REQUEST_CLARIFICATION
   - SUBMIT_CLARIFICATION
   - WITHDRAW
   - EXPIRE
   - CORRECT_HISTORY_RECORD

   Each event type must be consistent with its actor, authorisation requirements, applicable event-specific information and resulting request status.

5. **Approval and Rejection Decisions:** APPROVE and REJECT events must identify the authorised Patient Data Approver responsible for the decision. `decision_notes` must preserve the decision justification. Only a designated Patient Data Approver acting on behalf of the owning healthcare organisation may approve or reject a request.

6. **Clarification Requests:** REQUEST_CLARIFICATION events must record the specific additional information required from the requesting organisation through `clarification_details`. The event must be attributed to the authorised approver, and the resulting request status must be Requires Clarification.

7. **Clarification Responses:** SUBMIT_CLARIFICATION events must record the information provided by the requesting organisation through `clarification_response`. The submitting user must be identified through `actor_user_id`, and `occurred_at` must record the actual submission time. The response must relate to an outstanding clarification request.

8. **Clarification Validation:** A clarification response must relate to an outstanding clarification request. The original clarification details and submitted response must be preserved. Submission of a response must not automatically approve the sharing request or grant patient information access. The request must return to Pending Review for further assessment by an authorised approver.

9. **Withdrawal Events:** Every withdrawal must generate a separate history record identifying the authorised user who initiated it, the previous and resulting request statuses, and the event timestamp. Withdrawal must comply with the approved withdrawal conditions. An Approved request may only be withdrawn before PatientSharingAccess has been established. Withdrawal must not be used to terminate an existing access grant.

10. **Automatic Expiry Events:** Every automatic expiry must generate a separate system-initiated history record. The record must preserve the applicable `deadline_type`, the triggering `deadline_at`, the mandatory `expiry_reason`, the previous and resulting request statuses, and the actual expiry event timestamp. An Approved request may only expire before PatientSharingAccess has been established.

11. **Deadline History Preservation:** Every review, clarification and approval-validity deadline established or revised during the PatientSharingRequest lifecycle must be recorded in the associated PatientSharingRequestHistory record using `deadline_type` and `deadline_at`. Each deadline-setting or revision event must generate a separate historical record. When a request expires, the expiry event must identify the applicable deadline type and preserve the exact deadline that triggered expiry. Previous deadline records must not be overwritten or deleted.

12. **Deadline Attribute Validation:** `deadline_type` and `deadline_at` must either both be populated or both be NULL. Permitted values for `deadline_type` are REVIEW, CLARIFICATION and APPROVAL_VALIDITY. Both attributes must be populated whenever an event establishes, revises or references a deadline. Both may be NULL for events that do not establish or reference a deadline. An EXPIRE event must contain both attributes.

13. **Expiry Reason Validation:** `expiry_reason` must be populated for every EXPIRE event and must be NULL for non-EXPIRE events. It must identify the actual expiry condition, including an elapsed review deadline, an elapsed clarification response deadline or an elapsed approval-validity deadline before access establishment.

14. **Event-Specific Attribute Validation:** Event-specific information must be validated according to the event type:

   - APPROVE and REJECT require an authorised approver and `decision_notes`.
   - REQUEST_CLARIFICATION requires an authorised approver and `clarification_details`.
   - SUBMIT_CLARIFICATION requires an authorised submitting user and `clarification_response`.
   - EXPIRE requires a system actor, `expiry_reason`, `deadline_type` and `deadline_at`.
   - CORRECT_HISTORY_RECORD requires `corrects_history_id` and `correction_reason`.
   - SUBMIT_REQUEST requires the initial status transition and an authorised requesting user.
   - WITHDRAW requires an authorised withdrawing user.

   Event-specific fields must remain NULL for unrelated event types. Both correction attributes must be NULL for ordinary lifecycle events.

15. **Actor and Authorisation Consistency:** The permitted actors for lifecycle events are:

   - SUBMIT_REQUEST: Authorised user of the requesting organisation.
   - APPROVE: Designated Patient Data Approver of the owning organisation.
   - REJECT: Designated Patient Data Approver of the owning organisation.
   - REQUEST_CLARIFICATION: Designated Patient Data Approver of the owning organisation.
   - SUBMIT_CLARIFICATION: Authorised user of the requesting organisation.
   - WITHDRAW: Authorised user of the requesting organisation.
   - EXPIRE: Authorised automated system process.

   CORRECT_HISTORY_RECORD may be performed only by an appropriately authorised user or controlled system process.

   The system must validate actor identity, organisational membership, organisational authority and permissions before accepting an event.

16. **Status Transition Consistency:** The permitted lifecycle transitions must include:

   | Event type | Previous status | New status |
   |---|---|---|
   | SUBMIT_REQUEST | NULL | Pending Review |
   | APPROVE | Pending Review | Approved |
   | REJECT | Pending Review or Requires Clarification | Rejected |
   | REQUEST_CLARIFICATION | Pending Review | Requires Clarification |
   | SUBMIT_CLARIFICATION | Requires Clarification | Pending Review |
   | WITHDRAW | Pending Review, Requires Clarification or Approved* | Withdrawn |
   | EXPIRE | Pending Review, Requires Clarification or Approved* | Expired |

   *Approved requests may only be withdrawn or expired before PatientSharingAccess has been established.*

   Rejected, Withdrawn and Expired are terminal statuses. Every event must comply with the approved PatientSharingRequest lifecycle rules. No event may bypass the permitted transitions.

17. **Deadline-to-Event Consistency:** Deadline information must correspond to the lifecycle event establishing or revising it:

   - SUBMIT_REQUEST records the initial REVIEW deadline.
   - REQUEST_CLARIFICATION records the CLARIFICATION deadline.
   - SUBMIT_CLARIFICATION records the revised REVIEW deadline.
   - APPROVE records the APPROVAL_VALIDITY deadline.
   - EXPIRE records the original deadline that triggered expiry.
   - REJECT and WITHDRAW do not require deadline information.

   The relevant deadline must be recorded in the same history record as the event. The system must not substitute a newly calculated deadline for the original deadline that triggered expiry.

18. **Deadline Timestamp Consistency:** When an event establishes or revises a deadline, `deadline_at` must be later than `occurred_at`. For EXPIRE events, `deadline_at` must be earlier than or equal to `occurred_at`. `occurred_at` must represent the actual event time rather than the scheduled deadline. All timestamps must use a consistent timezone-aware date and time standard. Historical deadline values must remain unchanged when subsequent deadlines are assigned.

19. **Current and Historical Deadline Separation:** PatientSharingRequest must maintain the current operational deadlines, while PatientSharingRequestHistory preserves every deadline-setting or revision event. When a new deadline is established, the corresponding current deadline field and history record must be updated within the same database transaction. Replacing or clearing a current deadline must never overwrite or delete its historical record.

20. **Status-Dependent Date Fields:** The current operational deadline fields must follow these rules:

   | Request status | `review_due_at` | `clarification_due_at` | `approval_expires_at` |
   |---|---|---|---|
   | Pending Review | Required | NULL | NULL |
   | Requires Clarification | NULL | Required | NULL |
   | Approved, before access establishment | NULL | NULL | Required |
   | Approved, after access establishment | NULL | NULL | NULL |
   | Rejected | NULL | NULL | NULL |
   | Withdrawn | NULL | NULL | NULL |
   | Expired | NULL | NULL | NULL |

   Returning from Requires Clarification to Pending Review must establish a new review deadline. Once access has been established, the original request's approval-validity deadline no longer governs access. Access duration and revocation are managed by PatientSharingAccess.

   `expired_at` must only be populated when the request status is Expired. `withdrawn_at` must only be populated when the request status is Withdrawn. Clearing a current deadline must not remove its historical record.

21. **Event Timestamp and Chronological Ordering:** `occurred_at` must record when the event actually occurred, while `created_at` must record when its history record was persisted. Both timestamps must be timezone-aware, and `created_at` must not be earlier than `occurred_at`. Events must be ordered using `occurred_at`, with `created_at` and a stable unique identifier providing deterministic secondary ordering when event timestamps are identical. Neither timestamp may be changed after the history record is committed.

22. **Historical Correction and Immutability:** Existing history records must never be directly edited to correct their substantive content. Every correction must generate a separate CORRECT_HISTORY_RECORD entry identifying the original record through `corrects_history_id`. The correction must identify the responsible actor, preserve the correction reason and record its own event timestamps. The original history record must remain unchanged and accessible.

23. **Correction Record Validation:** `corrects_history_id` must reference an existing history record belonging to the same PatientSharingRequest. A correction record must reference exactly one original history record and must not reference itself. `correction_reason` is mandatory for CORRECT_HISTORY_RECORD events. Both correction attributes must be NULL for ordinary lifecycle events. Corrections must be performed by authorised users or controlled system processes and must remain immutable and auditable.

24. **Correction Event Status Handling:** CORRECT_HISTORY_RECORD is an audit event and must not change the current PatientSharingRequest status. Its `previous_status` and `new_status` must both reflect the actual request status when the correction is recorded. The original status transition must remain unchanged. A correction must not create, revise or terminate a PatientSharingAccess grant.

25. **Duplicate Event Prevention:** Every significant action must generate one corresponding history record. Retrying an operation must not create duplicate history records for an action that has already been successfully completed. The system must use an appropriate unique operation identifier or idempotency mechanism to recognise repeated submissions. Separate legitimate actions must retain separate history records. Duplicate prevention must not discard genuine historical events.

26. **History Ordering and Concurrency:** Every history record must have a unique identifier. Records belonging to the same sharing request must have deterministic ordering, including when timestamps are identical. Concurrent operations affecting the same request must be safely coordinated. Conflicting status transitions must not be committed simultaneously. The current request status must be revalidated before each transition is committed. The request status change and corresponding history record must be committed within the same database transaction.

27. **History Retention and Deletion:** History records must not be deleted through ordinary application operations. Users must not have permission to directly modify or delete historical records. Retention and eventual disposal must follow approved organisational retention policies and applicable legal requirements. Any legally authorised disposal must follow a controlled, documented and auditable process. Archiving must preserve the ability to retrieve and reconstruct the sharing request's history.

28. **History Access and Confidentiality:** Only authorised personnel may view PatientSharingRequestHistory records. Access must respect organisational membership, assigned responsibilities and request-level permissions. The requesting organisation must not automatically gain access to the owning organisation's internal approval notes or restricted review history. Sensitive clarification information and decision notes must receive appropriate access protection. Sensitive history viewing and exports must be captured by the separate system audit mechanism. Administrative privileges must not automatically confer unrestricted access to patient information.

29. **Separate Audit Record Requirements:** The separate system audit mechanism must capture:

   - Actor identity.
   - Action performed or attempted, including viewing, searching, exporting or attempted access.
   - Target sharing request or history record reference.
   - Timestamp.
   - Access outcome, including successful and denied attempts.
   - Organisation context.
   - Operational purpose, where required by organisational policy.

   Audit records must be protected against unauthorised modification and deletion. They must not unnecessarily duplicate sensitive patient information or confidential decision notes. History-access auditing must use the separate system audit mechanism rather than creating additional PatientSharingRequestHistory lifecycle events.

30. **Transactional Consistency:** A request status change and its corresponding history record must be committed together as one database transaction. Deadline updates and their corresponding history records must also be committed together. If either operation fails, the associated operations must be rolled back to prevent inconsistencies between the current request status, operational deadlines and historical records.

31. **Access Control and Confidentiality Enforcement:** Only authorised users and approved system processes may create or access history records according to their responsibilities. The backend must enforce all organisational and resource-level access restrictions. Clarification information, decision notes and other potentially sensitive information must be protected against unauthorised access or disclosure. Frontend visibility must not be treated as a security control.

**Design Review and Approval Status:**

- Supporting Entity: PatientSharingRequestHistory
- Parent Section: 4.2.5
- Status: Formally Approved
- Approval Scope: Purpose, request-to-history relationship, proposed attributes, user and system actor identification, status history, controlled event types, approval and rejection accountability, clarification handling, withdrawal and expiry events, deadline tracking and historical preservation using the controlled `deadline_type` and `deadline_at` attributes, deadline validation, expiry reason validation, event-specific validation, actor authorisation, status transition consistency, timestamp consistency, current and historical deadline separation, historical corrections and immutability, correction-event validation, duplicate-event prevention, chronological ordering, concurrency control, retention and deletion safeguards, access control, confidentiality, audit requirements, transactional consistency, and database integrity requirements.
- Approval Limitation: This approval applies only to PatientSharingRequestHistory. It does not constitute approval of the complete PatientSharingRequest design or the PatientSharingAccess entity.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

### 4.2.6 PatientSharingAccess

**Purpose:** Records, controls and monitors authorised access to specified patient information by a receiving healthcare organisation following the approval of a PatientSharingRequest.

**Proposed attributes:**

- id
- sharing_request_id
- patient_id
- owning_organisation_id
- receiving_organisation_id
- approved_scope
- approved_purpose
- approved_by_id
- approval_history_id
- start_date
- expiry_date
- access_status
- revoked_by_id
- revocation_reason
- revoked_at
- created_at
- updated_at

**Design requirements:**

1. Each patient-sharing access record must have a UUID primary key.
2. The `sharing_request_id` field must reference an approved PatientSharingRequest.
3. The `patient_id` field identifies the patient whose information is being made accessible.
4. The `owning_organisation_id` field identifies the healthcare organisation responsible for the patient record.
5. The `receiving_organisation_id` field identifies the organisation authorised to access the specified patient information.
6. The receiving organisation must correspond to the requesting organisation identified in the approved sharing request.
7. The `approved_scope` field must define the exact patient information or records that the receiving organisation is authorised to access.
8. The approved scope must not exceed the scope authorised in the corresponding sharing request.
9. The `approved_purpose` field records the authorised purpose of access and must remain consistent with the approved request.
10. The `approved_by_id` field must identify the designated Patient Data Approver of the owning healthcare organisation who authorised the corresponding patient-information sharing request. The access record must retain a traceable reference to that approval decision.
11. The `start_date` field specifies when the access permission becomes effective.
12. The `expiry_date` field specifies when the access permission ends. Access must not continue beyond the approved period.
13. The system must support the following access statuses:
    - Scheduled
    - Active
    - Suspended
    - Expired
    - Revoked
14. Access must only become Active when the approved start date has been reached and all required authorisation conditions remain valid.
15. Access must automatically cease when the approved expiry date is reached.
16. Authorised personnel must be able to suspend access temporarily where necessary.
17. Access may be revoked before its expiry date by an appropriately authorised person.
18. The `revoked_by_id` field identifies the person who revoked the access.
19. The `revocation_reason` field records the reason for revocation.
20. The system must record when access is revoked.
21. Revoked or expired access must not be reactivated without the required new authorisation.
22. Multiple access records may be associated with a sharing request where separately authorised scopes or access periods are necessary. Each access record must remain within the approval granted by that request.
23. Access must be restricted to authorised users belonging to the receiving organisation. Approval at organisation level must not automatically grant every user within that organisation unrestricted access.
24. Every access operation must respect the approved purpose, information scope, duration and applicable access restrictions.

**Access-status transition requirements:**

25. Every PatientSharingAccess record must follow the approved access-status lifecycle. Only the following transitions are permitted:

   - Scheduled → Active
   - Scheduled → Revoked
   - Scheduled → Expired
   - Active → Suspended
   - Active → Revoked
   - Active → Expired
   - Suspended → Active
   - Suspended → Revoked
   - Suspended → Expired

26. When a PatientSharingAccess record is created following valid approval, its initial status must be Scheduled. The system must create the corresponding `ACCESS_CREATED` history event.

27. A Scheduled access record may transition to Active only when its approved start date has been reached, its expiry date has not been reached, and all required authorisation conditions remain valid. This transition must be system-initiated and recorded through an `ACCESS_ACTIVATED` history event.

28. An authorised user with the appropriate access-management permission may suspend an Active access record. The system must record the responsible user, the reason for suspension and the transition through an `ACCESS_SUSPENDED` history event.

**29. Suspended Access Restoration Eligibility:** A Suspended PatientSharingAccess record may be restored to Active only when all applicable authorisation conditions remain valid, the current UTC timestamp is earlier than the original approved expiry timestamp, and the approved information scope, purpose, receiving organisation and access conditions remain unchanged and applicable. Restoration must be performed by an appropriately authorised user, supported by a recorded justification, and must not extend, renew or otherwise alter the original approved access period. The system must record the responsible user, restoration reason and transition through an `ACCESS_RESTORED` history event.

30. An authorised user with the appropriate access-management permission may revoke a Scheduled, Active or Suspended access record. The system must record the responsible user, revocation reason and transition through an `ACCESS_REVOKED` history event.

31. A Scheduled, Active or Suspended access record must transition automatically to Expired when its approved expiry date is reached. The system must record the expiry deadline and actual expiry event through an `ACCESS_EXPIRED` history event.

32. **Restoration Denial and Renewed Authorisation:** The system must reject restoration where the approved access period has expired, the access record has transitioned to Expired or Revoked, or any applicable authorisation condition required for continued access is no longer valid. An expired or revoked access record must not be restored through an ordinary status transition. Expired and Revoked access records must remain terminal and must not transition to Scheduled, Active or Suspended. Where access is required again, the applicable patient-sharing request and approval process must be completed, followed by the creation of a separate PatientSharingAccess record. No restoration decision may override an expired approval, extend an expired access period or bypass required authorisation.

33. **Restoration Transaction Integrity:** Every successful restoration from Suspended to Active and its corresponding `ACCESS_RESTORED` PatientSharingAccessHistory event must be committed within the same database transaction. The backend must validate restoration eligibility, current access status, applicable UTC expiry conditions and the user's restoration authority before committing the transition. If the status update or history-record creation fails, both operations must be rolled back. A failed or rejected restoration attempt must not grant access or generate a successful `ACCESS_RESTORED` lifecycle event. This requirement also applies to every other successful access-status transition and its corresponding PatientSharingAccessHistory event.

34. The backend must validate the current status, proposed new status, initiating actor, required authorisation and applicable date conditions before permitting any transition. Frontend restrictions alone must not enforce access-status transitions.

35. All access-status transitions must use the controlled event types defined in Section 4.2.7. User-initiated transitions must retain the responsible user's identity, while system-initiated activation and expiry events must retain the responsible system-process identity.

**Multiple access records and overlapping permission requirements:**

36. A single PatientSharingRequest may be associated with multiple PatientSharingAccess records where separately authorised information scopes or access periods require independent access-management records.

37. Every PatientSharingAccess record associated with the same PatientSharingRequest must remain within the information scope, approved purpose, receiving organisation and validity period authorised by that request.

38. Separate PatientSharingAccess records may be created for different approved information scopes, provided that each record has a clearly defined and independently authorised access scope.

39. Separate PatientSharingAccess records may be created for different access periods, provided that each period falls within the applicable approval validity period and does not extend beyond the authorised expiry date.

40. The system must prevent duplicate or conflicting access grants where multiple PatientSharingAccess records would provide the same receiving organisation with overlapping access to the same patient information for overlapping periods under the same sharing request.

41. Before creating a new PatientSharingAccess record, the system must validate existing access records associated with the same sharing request to identify duplicate scopes, overlapping validity periods and conflicting access permissions.

42. The creation of multiple PatientSharingAccess records must not expand the total information access authorised by the original PatientSharingRequest or create additional access rights beyond the approved purpose, scope and validity period.

**Access activation and expiry enforcement requirements:**

43. The system must use an authorised background process to identify Scheduled PatientSharingAccess records whose approved start dates have been reached and evaluate whether all activation conditions remain satisfied.

44. The system must use an authorised background process to identify Scheduled, Active or Suspended PatientSharingAccess records whose approved expiry dates have been reached and process their transition to Expired.

45. Access-expiry enforcement must not depend solely on scheduled background processing. Every backend operation requesting access to shared patient information must independently verify that the associated access record is Active, has reached its approved start date, has not reached its expiry date, and remains valid under the applicable authorisation conditions.

46. If an activation or expiry process fails, the system must record the failure, preserve the existing access history, and retry or otherwise recover the operation without granting access outside the approved conditions.

47. Activation and expiry processes must be idempotent. Repeated execution must not create duplicate lifecycle transitions, duplicate history events or inconsistent access statuses.

48. The system must preserve the actual date and time at which activation or expiry is processed, distinguish these timestamps from the approved start and expiry dates, and maintain consistent timezone-aware timestamps.

**Security and audit requirements:**

- Access must only be granted following a valid approval by an authorised authority.
- The owning organisation must retain control over its patient records.
- Receiving organisations must not acquire ownership of shared patient information.
- Users accessing shared information must have appropriate individual permissions.
- Patient information must not be exposed beyond the approved sharing scope.
- Access, modification, disclosure, suspension and revocation activities must be appropriately audited.
- The system must preserve the identity of the approving authority and persons responsible for subsequent access-management decisions.
- Expired, suspended and revoked access must be enforced by the backend rather than relying on frontend restrictions.
- Cross-organisation access must remain limited to the approved purpose and applicable authorisation conditions.


- Every request to access shared patient information must be checked by the backend against the relevant PatientSharingAccess record, the requesting user's individual permissions, the receiving organisation's authorisation, the approved information scope and the applicable access validity conditions.

- The system must enforce the principle of least privilege. Each receiving user must only access the patient information and perform the operations explicitly permitted by their assigned permissions and the approved sharing scope.

- Every access to shared patient information must generate an auditable event recording, at minimum, the accessing user, receiving organisation, patient record reference, associated PatientSharingAccess record, operation performed, date and time, and outcome of the access attempt.

- The audit trail must distinguish successful access, denied access, modification attempts, authorised administrative actions and disclosure or export activities.

- PatientSharingAccess audit records must be protected against unauthorised modification and deletion. Corrections to audit information must preserve the original record and maintain an identifiable correction history.

- The system must immediately enforce suspension, revocation and expiry of shared access across all applicable backend access paths. Existing user sessions, cached permissions or previously established access contexts must not permit continued access after the relevant authorisation becomes invalid.

**Database integrity requirements:**

- Every access record must reference a valid approved sharing request.
- The patient and owning organisation must correspond to the patient identified in that request.
- The receiving organisation must correspond to the requesting organisation in the approved request.
- The approved scope must not exceed the authorised requested scope.
- The expiry date must be later than the start date.
- Revocation information must be consistent with the access status.
- Each access record must have valid approval information.
- Each PatientSharingAccess record must reference the specific PatientSharingRequestHistory record representing the APPROVE event that authorised the access grant. The referenced history record must belong to the same PatientSharingRequest identified by sharing_request_id and must identify the authorised approver responsible for the approval decision.
- Appropriate constraints must prevent unauthorised or inconsistent access records.

- The PatientSharingAccess design must enforce the approved access-status transitions, information-scope restrictions, multiple-access-record constraints, and activation and expiry rules documented in this section.


- Every PatientSharingAccess record must have a valid, controlled access status. The permitted values must be Scheduled, Active, Suspended, Expired and Revoked.

- The sharing_request_id, patient_id, owning_organisation_id and receiving_organisation_id references must remain consistent with the same approved PatientSharingRequest. A record must not combine a valid sharing request with patient or organisation references belonging to another request.

- The approval reference must identify an existing PatientSharingRequestHistory record with event_type APPROVE, belonging to the same sharing request and identifying the authorised approver. An approval event associated with another request must not authorise the access record.

- The approved_scope and approved_purpose stored in PatientSharingAccess must remain consistent with the approved scope and purpose recorded in the associated PatientSharingRequest. Access permissions must not exceed the authorisation granted by that request.

- Every PatientSharingAccess record must have a mandatory expiry_date. The expiry_date must be later than the start_date and must not exceed the applicable approval validity period of the associated PatientSharingRequest. The system must prevent access outside the authorised period.

- Revocation fields must be consistent with the access status. A Revoked record must identify the authorised revoking user, revocation reason and revocation timestamp. Records in other statuses must not contain misleading revocation information.

- Suspended, Expired and Revoked access records must not be treated as active authorisations. Expired and Revoked records must remain terminal and must not be reactivated or modified to restore access.

- Every successful access-status transition must update the PatientSharingAccess record and create its corresponding PatientSharingAccessHistory event within the same database transaction. If either operation fails, both operations must be rolled back.
- The creation of a PatientSharingAccess record and its corresponding ACCESS_CREATED PatientSharingAccessHistory event must occur within the same database transaction. If either operation fails, both operations must be rolled back.

- Concurrent access-management operations must not produce conflicting status transitions, duplicate lifecycle events or inconsistent access permissions. The system must apply appropriate transaction and concurrency controls.

- Multiple PatientSharingAccess records associated with the same sharing request must be checked for duplicate or conflicting scopes and overlapping access periods. Their combined permissions must not exceed the original approved authorisation.

- Access activation and expiry processing must be idempotent. Repeated background processing must not create duplicate lifecycle events or inconsistent access statuses.

- Database deletion and referential-integrity rules must protect PatientSharingAccessHistory records from being automatically deleted when their associated access records or sharing requests are deleted.


**Implementation restriction:**

PatientSharingAccess controls the actual access granted to another organisation. It does not transfer patient-record ownership, permit unrestricted patient searches or authorise access beyond the approved information scope and period.
**Design Review and Approval Status:**

- Entity: PatientSharingAccess
- Section: 4.2.6
- Status: Formally Approved
- Approval Scope: Purpose, proposed attributes, patient and organisational ownership, approval references, information scope and purpose restrictions, mandatory expiry requirements, access-status lifecycle, multiple access records, activation and expiry enforcement, security and audit requirements, transactional consistency, and database integrity requirements.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised




### 4.2.7 PatientSharingAccessHistory

**Purpose:** Records and preserves a permanent chronological history of significant events associated with a PatientSharingAccess record. It provides traceability for access creation, activation, suspension, restoration, revocation and expiry. Each history record identifies the responsible user or automated system process, records relevant event information and preserves the resulting access status.

#### Entity Relationship

PatientSharingAccessHistory has a one-to-many relationship with PatientSharingAccess.

- One PatientSharingAccess record may have multiple PatientSharingAccessHistory records throughout its lifecycle.
- Each PatientSharingAccessHistory record must belong to exactly one PatientSharingAccess record.
- Every history record must remain associated with its original access record.
- Historical records must not be automatically deleted when an access record is deleted.

#### Proposed Attributes

| Attribute | Description |
|---|---|
| `id` | UUID primary key uniquely identifying the history record. |
| `patient_sharing_access_id` | Foreign key referencing the associated PatientSharingAccess record. |
| `actor_type` | Identifies whether the event was initiated by an authorised user or an automated system process. Permitted values: USER and SYSTEM. |
| `actor_user_id` | Identifies the authenticated user responsible for a user-initiated event. |
| `actor_system` | Identifies the automated system process responsible for a system-initiated event. |
| `previous_status` | Records the access status immediately before the event. Nullable for the initial creation event. |
| `new_status` | Records the resulting access status following the event. |
| `event_type` | Identifies the specific lifecycle event recorded. |
| `event_reason` | Explains why the lifecycle event occurred. |
| `event_details` | Stores additional relevant operational information about the event. |
| `expiry_deadline_at` | Records the applicable expiry deadline for an access-expiry event. |
| `occurred_at` | Records the actual date and time the event occurred. |
| `created_at` | Records the date and time the history record was created. |

#### Controlled Event Types

The `event_type` field must support the following controlled event types:

1. `ACCESS_CREATED` - Records the creation of a new patient-sharing access record following an approved sharing request.
2. `ACCESS_ACTIVATED` - Records the activation of scheduled access when the approved start date is reached.
3. `ACCESS_SUSPENDED` - Records the temporary suspension of access by an appropriately authorised user.
4. `ACCESS_RESTORED` - Records the restoration of previously suspended access by an appropriately authorised user.
5. `ACCESS_REVOKED` - Records the permanent revocation of access by an appropriately authorised user.
6. `ACCESS_EXPIRED` - Records the termination of access when its approved validity period expires.

Every event must represent an actual successful lifecycle operation. Failed or unauthorised attempts must not be recorded as successful lifecycle events.

#### Access Lifecycle and Status Transition Requirements

The PatientSharingAccess entity supports the following access statuses:

- Scheduled
- Active
- Suspended
- Expired
- Revoked

The permitted lifecycle transitions are:

| Current Status | Event Type | Resulting Status |
|---|---|---|
| No existing record | `ACCESS_CREATED` | Scheduled |
| Scheduled | `ACCESS_ACTIVATED` | Active |
| Scheduled | `ACCESS_REVOKED` | Revoked |
| Scheduled | `ACCESS_EXPIRED` | Expired |
| Active | `ACCESS_SUSPENDED` | Suspended |
| Active | `ACCESS_REVOKED` | Revoked |
| Active | `ACCESS_EXPIRED` | Expired |
| Suspended | `ACCESS_RESTORED` | Active |
| Suspended | `ACCESS_REVOKED` | Revoked |
| Suspended | `ACCESS_EXPIRED` | Expired |

The following lifecycle rules must apply:

1. Every new access record must initially be created with Scheduled status.
2. Activation is permitted only when the approved start date has been reached and the authorisation conditions remain valid.
3. Scheduled access may be revoked before activation by an appropriately authorised user.
4. Active access may be suspended, revoked or expired.
5. Suspended access may be restored, revoked or expired.
6. Expired and Revoked are terminal statuses.
7. Expired or revoked access must not be restored through an ordinary status change.
8. Every successful status transition must generate a corresponding history record.
9. Failed or unauthorised transition attempts must not change the access status or generate a successful lifecycle event.
10. A status change and its corresponding history record must be committed together within one database transaction.

Where access is created after its approved start date has already been reached, the record must still be created as Scheduled and subsequently activated through a separate ACCESS_ACTIVATED event.

#### Actor Identification and Accountability Requirements

The following actor assignments must apply:

| Event Type | Actor Type | Responsible Actor |
|---|---|---|
| `ACCESS_CREATED` | USER | Authorised user responsible for creating the access record. |
| `ACCESS_ACTIVATED` | SYSTEM | Automated system process responsible for activation. |
| `ACCESS_SUSPENDED` | USER | Authorised user responsible for suspension. |
| `ACCESS_RESTORED` | USER | Authorised user responsible for restoration. |
| `ACCESS_REVOKED` | USER | Authorised user responsible for revocation. |
| `ACCESS_EXPIRED` | SYSTEM | Automated system process responsible for expiry. |

The following actor identification rules must apply:

1. The `actor_type` field must contain either USER or SYSTEM.
2. For USER-initiated events, `actor_user_id` must be populated and `actor_system` must be NULL.
3. For SYSTEM-initiated events, `actor_system` must be populated and `actor_user_id` must be NULL.
4. Both actor identification fields must remain consistent with the recorded actor type.
5. User-initiated events must identify an authenticated user with the appropriate organisational authority and permissions.
6. System-initiated events must identify the responsible automated system process.
7. Automated events must not be falsely attributed to human users.
8. Actor identity must remain preserved in the corresponding history record.

#### Event Reason, Details and Timestamp Requirements

1. The `event_reason` field must explain why the lifecycle event occurred.
2. Suspension events must include a mandatory reason.
3. Restoration events must include a mandatory reason.
4. Revocation events must include a mandatory reason.
5. Expiry events must preserve the applicable expiry deadline through `expiry_deadline_at`.
6. The `event_details` field may contain additional relevant operational information but must not duplicate unnecessary patient information.
7. The `occurred_at` field must record when the actual lifecycle event occurred.
8. The `created_at` field must record when the corresponding history record was created.
9. Both timestamps must use consistent timezone-aware datetime values.
10. Historical timestamps must not be silently changed to conceal or alter the sequence of events.

#### Audit Integrity and History Preservation Requirements

1. Every successful access lifecycle event must generate a separate history record.
2. Historical records must not be overwritten or deleted during normal system operations.
3. Corrections must preserve the original record and document the correction.
4. History records must remain associated with their original PatientSharingAccess record.
5. Historical events must be traceable in chronological order.
6. Every access status change and its corresponding history record must be committed within the same database transaction.
7. If either operation fails, both operations must be rolled back.
8. Concurrent status changes must be controlled to prevent conflicting or inconsistent history entries.
9. Only authorised users and approved system processes may create lifecycle history records.
10. Ordinary users must not directly modify or delete historical records.
11. The receiving organisation must not modify the owning organisation's access-authorisation history.
12. History records must be protected against unauthorised disclosure.
13. Access to audit history must itself be appropriately controlled and auditable.

#### Database Integrity Requirements

The database implementation must enforce the following integrity conditions:

1. Every history record must reference a valid PatientSharingAccess record.
2. Event types must be restricted to the six approved values.
3. Actor identification fields must satisfy the approved USER and SYSTEM requirements.
4. Previous and resulting statuses must use the approved access-status values.
5. The initial ACCESS_CREATED event must have a NULL previous_status and a resulting Scheduled status.
6. Event reasons must be mandatory for suspension, restoration and revocation events.
7. Expiry events must preserve the applicable expiry deadline.
8. Timestamps must be valid and timezone-aware.
9. Access status changes and corresponding history records must remain transactionally consistent.
10. Appropriate deletion behaviour must prevent automatic deletion of associated history records when the main access record is deleted.
11. Database constraints and backend validation must prevent inconsistent event records and unauthorised lifecycle transitions.

#### Security and Privacy Considerations

- Only authorised users and approved system processes may initiate permitted access lifecycle events.
- Users must perform only those actions permitted by their roles and organisational authority.
- Access history must be protected against unauthorised viewing, modification and deletion.
- The receiving organisation must not modify the owning organisation's access-authorisation history.
- Audit information must be retained according to an approved retention policy.
- Access to history records must be restricted according to legitimate operational and audit responsibilities.
- Event details must not be used to store unnecessary patient information or duplicate confidential patient records.

#### Implementation Restriction

PatientSharingAccessHistory preserves the lifecycle and audit history of the actual patient-information access granted to a receiving healthcare organisation. It does not replace PatientSharingRequestHistory, which records the lifecycle of the original patient-information sharing request.

The entity must be implemented with appropriate relationships, validation rules, database constraints, transactional controls and access restrictions.

**Implementation Status:** Not Authorised.

**Migration Status:** Not Authorised.

**Design Review and Approval Status:**

- Entity: PatientSharingAccessHistory
- Section: 4.2.7
- Status: Formally Approved
- Approval Scope: Purpose, access-to-history relationship, proposed attributes, user and system actor identification, controlled lifecycle event types, access-status transitions, suspension and restoration, revocation and expiry, event reasons, chronological history preservation, transactional consistency, security, and database integrity requirements.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

Formal approval of this entity is limited to the documented design scope above. It does not constitute approval of the complete Patient Module Design Specification or authorisation to begin implementation or database migration.

## 4.3 Preliminary Entity Relationships

This section defines the proposed relationships between the Patient Module entities and the wider HealthData_Manager database architecture.

The relationships establish how patient records are associated with their owning organisations, registration facilities, contact information, address records, duplicate candidates and controlled cross-organisation sharing activities.


### 4.3.1 Entity Relationship Specification

The following table defines the proposed relationships and cardinalities between the Patient Module entities and the wider HealthData_Manager database architecture.

| Relationship | Cardinality | Description |
|---|---|---|
| Organisation to Patient | One-to-Many | One healthcare organisation owns multiple patient records. Each patient record belongs to exactly one owning organisation. |
| Organisation to Facility | One-to-Many | One organisation may manage multiple facilities. Each facility belongs to one organisation. |
| Facility to Patient | One-to-Many | A facility may register multiple patients. A patient may have zero or one recorded registration facility. Where a registration facility is recorded, it must belong to the patient's owning organisation. |
| User to Patient (Original Registrar) | One-to-Many | One User may register multiple Patient records. Each Patient record shall be associated with exactly one original registering User through `registered_by_id`. |
| Patient to PatientContact | One-to-Many | A patient may have multiple contact records. Each contact record belongs to exactly one patient. |
| Patient to PatientAddress | One-to-Many | A patient may have multiple address records. Each address record belongs to exactly one patient. |
| Patient to PatientDuplicateCandidate (Original Patient) | One-to-Many | A patient may appear as the original patient in multiple duplicate-candidate records. |
| Patient to PatientDuplicateCandidate (Candidate Patient) | One-to-Many | A patient may appear as a candidate match in multiple duplicate-candidate records. Both patient references must belong to the same owning organisation. |
| PatientDuplicateCandidate to PatientDuplicateDetectionEvent | One-to-Many | A duplicate candidate may have multiple detection or reassessment events. Each detection event belongs to exactly one duplicate candidate. |
| PatientDuplicateDetectionEvent to PatientDuplicateDetectionEvidence | One-to-Many | A detection event must have one or more evidence records. Each evidence record belongs to exactly one detection event. |
| PatientDuplicateCandidate to PatientDuplicateReview | One-to-Many | A duplicate candidate may have multiple human review records. Each review record belongs to exactly one candidate. |
| User to PatientDuplicateReview (Reviewer) | One-to-Many | An authorised user may review multiple duplicate candidates. Each PatientDuplicateReview record must identify exactly one authorised reviewer through its reviewer_id attribute. |
| Patient to PatientSharingRequest | One-to-Many | A patient may be involved in multiple patient-information sharing requests. |
| Owning Organisation to PatientSharingRequest | One-to-Many | An organisation may own patient information involved in multiple sharing requests. |
| Requesting Organisation to PatientSharingRequest | One-to-Many | An organisation may submit multiple requests to access patient information belonging to other organisations. |
| Requesting User to PatientSharingRequest | One-to-Many | An authorised user may submit multiple patient-information sharing requests on behalf of their organisation. |
| PatientSharingRequest to PatientSharingRequestHistory | One-to-Many | A sharing request may have multiple history records documenting its submission, review, clarification, approval, rejection, withdrawal and expiry. Each history record belongs to exactly one sharing request. |
| User to PatientSharingRequestHistory (User Actor) | One-to-Many | An authorised user may initiate multiple sharing-request lifecycle events. Where actor_type is USER, each history record must reference the responsible user through actor_user_id. SYSTEM events must identify the system actor instead and must not reference a user actor. |
| PatientSharingRequest to PatientSharingAccess | One-to-Many | One approved sharing request may authorise multiple separately controlled access records, each limited to the approved scope and authorisation. |
| PatientSharingRequestHistory (APPROVE Event) to PatientSharingAccess | One-to-Many | An approval history event may authorise multiple access records. Each access record must reference exactly one specific APPROVE event belonging to its associated sharing request. |
| User to PatientSharingAccess (Approver) | One-to-Many | An authorised Patient Data Approver may authorise multiple patient-sharing access records. Each access record must identify the approver through its approved_by_id attribute, consistent with the referenced APPROVE event. |
| User to PatientSharingAccess (Revoker) | One-to-Many | An authorised user may revoke multiple patient-sharing access records. Where access is revoked, the revoked_by_id attribute must identify the responsible user. |
| Patient to PatientSharingAccess | One-to-Many | A patient may have multiple access records associated with separately authorised sharing arrangements. |
| PatientSharingAccess to PatientSharingAccessHistory | One-to-Many | An access record may have multiple history records documenting its creation, activation, suspension, restoration, revocation and expiry. Each history record belongs to exactly one access record. |
| User to PatientSharingAccessHistory (User Actor) | One-to-Many | An authorised user may initiate multiple access lifecycle events. Where actor_type is USER, each history record must identify the responsible user through actor_user_id. SYSTEM events must identify the system actor instead and must not reference a user actor. |

**Relationship Design Notes:**

1. The two patient references in PatientDuplicateCandidate represent distinct roles: the original patient and the candidate patient. They must reference two different patient records belonging to the same owning organisation.
2. PatientDuplicateDetectionEvent records individual detection or reassessment activities, while PatientDuplicateDetectionEvidence records the field-level comparison evidence associated with each event.
3. PatientDuplicateReview records human review decisions and preserves the review history independently of detection events.
4. PatientSharingRequestHistory records the lifecycle of the sharing request. It is distinct from PatientSharingAccessHistory, which records the lifecycle of the access granted.
5. A PatientSharingAccess record must reference the specific PatientSharingRequestHistory record representing the APPROVE event that authorised it.
6. The referenced approval event must belong to the same PatientSharingRequest identified by the access record's sharing_request_id.
7. PatientSharingAccessHistory must remain associated with its original PatientSharingAccess record throughout the access lifecycle.


### 4.3.2 Relationship and Ownership Rules

The following rules govern the relationships, ownership boundaries and organisational access restrictions across the Patient Module.

#### Patient Ownership and Facility Relationships

1. Every patient record must have exactly one owning healthcare organisation.
2. A patient record may reference zero or one registration facility. Where a registration facility is recorded, it must belong to the patient's owning organisation.
3. Patient contact and address records must inherit the organisation ownership and access restrictions of their associated patient record.
4. Organisation ownership must remain consistent across all related patient records and their dependent entities.

#### Duplicate Detection and Review Relationships

5. A PatientDuplicateCandidate record must reference two distinct patient records belonging to the same owning organisation during the initial implementation.
6. Duplicate-candidate relationships must preserve the distinction between the original patient and the candidate patient.
7. Each PatientDuplicateDetectionEvent must belong to exactly one PatientDuplicateCandidate record.
8. Each PatientDuplicateDetectionEvidence record must belong to exactly one PatientDuplicateDetectionEvent.
9. Each PatientDuplicateReview record must belong to exactly one PatientDuplicateCandidate record.
10. Detection events and evidence records must preserve the distinction between automated matching activities and human review decisions.
11. Duplicate detection results must not automatically establish a confirmed duplicate or trigger patient-record merging, deletion or modification.

#### Patient Sharing Request Relationships

12. A PatientSharingRequest must identify the patient, owning organisation, requesting organisation and requesting user.
13. The requesting organisation must be different from the patient's owning organisation.
14. The requesting user must have valid membership and appropriate permissions within the requesting organisation.
15. Each PatientSharingRequestHistory record must belong to exactly one PatientSharingRequest.
16. Request history must preserve the significant lifecycle events and decisions associated with the original sharing request.
17. History records must not be transferred to another sharing request or overwritten to conceal previous decisions.

#### Patient Sharing Access Relationships

18. A PatientSharingAccess record must reference an approved PatientSharingRequest.
19. The patient, owning organisation and receiving organisation recorded in a PatientSharingAccess record must be consistent with its associated approved request.
20. The receiving organisation must correspond to the requesting organisation identified in the approved request.
21. Each PatientSharingAccess record must reference the specific PatientSharingRequestHistory record representing the APPROVE event that authorised the access grant.
22. The referenced APPROVE event must belong to the same PatientSharingRequest identified by the PatientSharingAccess record.
23. The approval-history reference must identify the authorised approver responsible for the approval decision.
24. Multiple PatientSharingAccess records associated with one request must remain within the scope and authorisation of that request and its referenced approval decision.
25. Each PatientSharingAccessHistory record must belong to exactly one PatientSharingAccess record.
26. Access history must preserve the lifecycle events associated with its original access record.

#### User Accountability and Actor Relationships

27. Each PatientDuplicateReview record must reference exactly one valid user through reviewer_id. The reviewer must be authorised to review duplicate candidates belonging to the owning organisation of the associated patient records.

28. Each PatientSharingRequestHistory record representing a USER-initiated event must reference exactly one valid user through actor_user_id. The user must be authorised to perform the corresponding action within the applicable organisational context.

29. Each PatientSharingRequestHistory record representing a SYSTEM-initiated event must identify the responsible system actor through actor_system. It must not reference a user through actor_user_id.

30. Each PatientSharingAccess record must identify the authorised Patient Data Approver through approved_by_id. The identified user must belong to the owning organisation and must be the same approver identified in the referenced APPROVE event.

31. Where a PatientSharingAccess record is revoked, revoked_by_id must identify the valid user authorised to revoke that access on behalf of the owning organisation. The revocation must have a corresponding PatientSharingAccessHistory event.

32. Each PatientSharingAccessHistory record representing a USER-initiated event must reference exactly one valid user through actor_user_id. The user must be authorised to perform the corresponding access-management action.

33. Each PatientSharingAccessHistory record representing a SYSTEM-initiated event must identify the responsible system actor through actor_system. It must not reference a user through actor_user_id.

34. User-initiated and system-initiated events must remain distinguishable through their respective actor_type values and associated actor references. User and system actor references must not be populated simultaneously for the same history event.

35. Each Patient record must identify its original registering User through registered_by_id.

36. The reference represents the original registration action, not the most recent modifying User.

37. Subsequent updates must not replace the original registrar.

38. A User account referenced through registered_by_id may be deactivated without affecting the existing Patient registration reference. The account must not be physically deleted while that reference exists.
39. Cross-organisation sharing must not transfer ownership of patient records.

40. The owning organisation must retain control over its patient records and the authorisation of information sharing.

41. The receiving organisation must not acquire unrestricted access to all patient information merely because a sharing request has been approved.

42. The receiving organisation must not modify the owning organisation's access-authorisation history.

43. All organisation-sensitive relationships must be enforced through backend validation and appropriate database constraints.

44. Access to patient records and their dependent entities must remain subject to the approved organisation membership, permissions and resource-level access restrictions.



### 4.3.3 Relationship Integrity

The database implementation must maintain referential integrity, organisational ownership consistency and controlled information-sharing relationships across all Patient Module entities.

The following requirements must apply:

#### Foreign-Key and Referential Integrity

1. Every relationship between Patient Module entities must use an appropriately defined foreign-key relationship.
2. Every foreign-key reference must point to an existing record of the expected entity.
3. PatientDuplicateCandidate must reference two distinct existing patient records.
4. PatientDuplicateDetectionEvent must reference a valid PatientDuplicateCandidate.
5. PatientDuplicateDetectionEvidence must reference a valid PatientDuplicateDetectionEvent.
6. PatientDuplicateReview must reference a valid PatientDuplicateCandidate.
7. PatientSharingRequestHistory must reference a valid PatientSharingRequest.
8. PatientSharingAccess must reference a valid approved PatientSharingRequest.
9. PatientSharingAccess must reference a valid PatientSharingRequestHistory record representing the APPROVE event that authorised the access grant.
10. The referenced approval history record must belong to the same sharing request referenced by the PatientSharingAccess record, must represent an APPROVE event, and must identify the same authorised approver recorded in the PatientSharingAccess record's approved_by_id attribute.
11. PatientSharingAccessHistory must reference a valid PatientSharingAccess record.

#### User and Actor Referential Integrity

12. PatientDuplicateReview must reference a valid user through reviewer_id. The referenced user must be an existing user record.

13. PatientSharingRequest must reference a valid user through requesting_user_id. The referenced user must be an existing user record.

14. Each registered_by_id reference shall identify a valid User record. A referenced User account may be deactivated, but shall not be physically deleted while referenced by a Patient registration record. Deactivation shall not invalidate or remove the historical registration reference.

15. PatientSharingRequestHistory must maintain valid actor references according to actor_type. USER events must reference an existing user through actor_user_id and must not populate actor_system. SYSTEM events must populate actor_system and must not reference a user through actor_user_id.

16. PatientSharingAccess must reference a valid user through approved_by_id. Where access is revoked, revoked_by_id must reference an existing user responsible for the revocation.

17. PatientSharingAccessHistory must maintain valid actor references according to actor_type. USER events must reference an existing user through actor_user_id and must not populate actor_system. SYSTEM events must populate actor_system and must not reference a user through actor_user_id.

#### Organisation Ownership and Relationship Consistency

18. Registration Facility and Organisation Consistency: Where a registration facility is recorded for a patient, it must reference a valid facility belonging to the same organisation that owns the patient record. The absence of a registration facility must not invalidate the patient record.

19. Patient contact and address records must remain associated with their respective patient records and inherit their ownership restrictions.

20. Both patient references in a duplicate-candidate record must belong to the same owning organisation.

21. The requesting organisation in a sharing request must differ from the patient's owning organisation.

22. The receiving organisation recorded in a sharing-access record must correspond to the requesting organisation in its associated approved request.

23. Patient, owning organisation, receiving organisation and sharing request references must remain consistent across related records.

24. Approved access scope and purpose must not exceed the authorisation established by the associated request and approval event.

#### History and Deletion Integrity

25. Duplicate detection events, evidence and review records must retain valid relationships with their respective parent records.
26. Sharing request history must remain associated with its original sharing request.
27. Sharing access history must remain associated with its original sharing-access record.
28. Deletion behaviours must prevent automatic cascading deletion of important patient-sharing request and access history records.
29. Restrictive deletion behaviour must be applied where deletion of a parent record could otherwise cause the loss of required audit history.
30. Patient-related deletion and archival operations must follow the approved retention, archival and disposal requirements.

#### Transactional and Lifecycle Integrity

31. Every successful PatientSharingRequest lifecycle transition and its corresponding PatientSharingRequestHistory record must be committed within the same database transaction. If either operation fails, the transaction must be rolled back to prevent the request status and its history from becoming inconsistent.

32. Every successful patient-sharing access lifecycle transition and its corresponding history record must be committed within the same database transaction.
33. If a status change or its corresponding history operation fails, the transaction must be rolled back to prevent inconsistent records.
34. Concurrent lifecycle changes must be controlled to prevent conflicting status updates and inconsistent history.
35. Access status, validity period and authorisation conditions must remain consistent with the approved sharing request and access record.

The implementation must use appropriate foreign-key constraints, uniqueness constraints, database checks, model validation, transaction management and backend authorisation controls.

Application-level validation must complement, rather than replace, database integrity constraints.

The final implementation must prevent orphaned records, inconsistent organisation references, invalid approval references, unintended history deletion and unauthorised cross-organisation relationships.


**Section Review and Approval Status:**

- Section: 4.3
- Title: Preliminary Entity Relationships
- Status: Formally Approved
- Approval Scope: Entity relationships, relationship cardinalities, organisational ownership and accountability relationships, foreign-key relationships, relationship integrity requirements, and associated transactional and lifecycle constraints.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

## 4.4 Database Integrity Requirements

The Patient Module database must enforce integrity requirements that preserve patient identity consistency, organisational ownership, referential integrity, controlled information sharing, lifecycle accountability and audit-history protection.

**Patient Registration Accountability:** Each Patient record shall retain the identity of the User who originally registered the patient through `registered_by_id`. The original registration attribution shall be preserved throughout the Patient record's lifecycle and shall not be overwritten or altered through subsequent updates to the Patient record. The registration reference shall remain valid in accordance with the User and Actor Referential Integrity requirements.

The following requirements shall guide the database implementation.

### 4.4.1 Patient Identity and Ownership Integrity

1. **Patient UUID:** Every patient record must have a unique system-generated UUID as its primary identifier.

2. **Patient Organisation Ownership:** Every patient record must reference exactly one valid owning healthcare organisation.

3. **Patient Number Uniqueness:** Patient numbers must be mandatory, non-empty and unique within their owning organisation. The database must enforce uniqueness using the combination of organisation and patient number.

4. ##Facility and Organisation Consistency

A patient record may exist without a recorded registration facility. Where a registration facility is recorded, it must reference one valid facility belonging to the same organisation that owns the patient record.

The absence of a registration facility must not invalidate an otherwise valid patient record. The system must enforce the validity of any recorded registration facility and ensure that the facility belongs to the patient's owning organisation.

5. Patient Name Integrity: First name, middle name and last name must each maintain a corresponding verification status using the approved values VERIFIED, UNVERIFIED, UNKNOWN and NOT_COLLECTED. Where a name component is provided, its status must be VERIFIED or UNVERIFIED. Where its status is UNKNOWN or NOT_COLLECTED, the corresponding name value must remain empty. The system must not invent or assume missing name information.

6. Date-of-Birth Integrity: A patient's date of birth may be recorded as verified, reported but unverified, or estimated. The date_of_birth_accuracy field must accept only the approved values VERIFIED, REPORTED_UNVERIFIED and ESTIMATED. Where a date of birth is provided, its accuracy status must also be provided. Where no date of birth is recorded, its accuracy status must remain empty. An ESTIMATED date of birth must have a corresponding date-of-birth source recorded. The system must preserve the distinction between verified, reported and estimated dates of birth and must not represent an estimated date as verified.

7. Estimated-Age Integrity: An estimated age may be recorded only where the patient's date of birth is unavailable. Where estimated_age is populated, both estimated_age_reference_date and estimated_age_source must also be provided. The estimated age must be interpreted in relation to its recorded reference date. An estimated age must not be converted into or used to generate an assumed date of birth.

8. Sex Information Integrity: Sex information must maintain a corresponding information status using the approved values RECORDED, UNKNOWN and NOT_COLLECTED. A RECORDED status requires a valid controlled sex value. UNKNOWN and NOT_COLLECTED statuses require the sex value to remain empty. The system must not infer or assume sex information.

9. **Patient Lifecycle Integrity:** Patient lifecycle status must use the approved controlled values and permitted transitions. Every status change must preserve its previous status, new status, reason, responsible user and timestamp.

### 4.4.2 Patient Contact and Address Integrity

10. **Patient Contact Integrity:** Every patient contact record must reference an existing patient record and remain subject to that patient's organisation ownership and access restrictions.

11. **Primary Contact Integrity:** A patient must not have more than one primary phone contact or more than one primary email contact at the same time. Primary-contact designation must be enforced separately for each contact type.

12. **Contact Verification Integrity:** Contact verification status and information source must be maintained consistently with the approved contact-information requirements.

13. **Patient Address Integrity:** Every patient address record must reference an existing patient record and inherit its organisation ownership and access restrictions.

14. **Primary Address Integrity:** A patient must not have more than one primary address for the same address type at the same time.

15. **Address History Integrity:** Address changes must preserve the required historical information and effective-date relationships. Historical address records must not be unintentionally overwritten or deleted.

### 4.4.3 Duplicate Detection and Review Integrity

16. **Duplicate Candidate References:** Every duplicate-candidate record must reference two distinct existing patient records belonging to the same owning organisation during the initial implementation.

17. **Duplicate Candidate Pair Uniqueness:** The same unordered patient pair must not be recorded more than once for the same organisation. Reassessment must be recorded through a new detection event associated with the existing candidate.

18. **Detection Event Integrity:** Every PatientDuplicateDetectionEvent must reference exactly one valid PatientDuplicateCandidate record and preserve its detection or reassessment details.

19. **Detection Evidence Integrity:** Every PatientDuplicateDetectionEvidence record must reference exactly one valid detection event. Each detection event must have one or more associated evidence records.

20. Duplicate Detection Evidence Validity: Each PatientDuplicateDetectionEvidence record must identify a valid patient information field used in the comparison and record one approved outcome: MATCH, DIFFERENT, UNAVAILABLE or NOT_COMPARABLE. The evidence must represent the comparison result for the identified field and must not contain the actual patient information values being compared. UNAVAILABLE must indicate that the required information was not available for comparison, while NOT_COMPARABLE must indicate that the available information could not be meaningfully compared. Detection evidence supports human review and must not independently establish that two patient records are duplicates.

### DD-03: Detection Evidence Provenance, Reliability and Verification Metadata

Every PatientDuplicateDetectionEvidence record must preserve sufficient provenance and verification metadata to support the assessment of the reliability of the patient information used during duplicate detection.

For each evaluated patient-information field, the system must preserve the verification status and relevant information-source context applicable to the comparison at the time the detection event occurred, where such metadata is available.

The evidence record must distinguish between verified information, reported but unverified information, estimated information and information whose verification status is unavailable or not applicable, in accordance with the verification rules defined for the relevant patient-information field.

Where available and appropriate, the evidence must identify the information source or source category and the verification method or process associated with the evaluated information. The system must not imply that information has been independently verified merely because it was used in a comparison.

The provenance and verification metadata must remain associated with the specific detection event and must preserve the context applicable at the time of comparison. Subsequent changes to patient information, verification status or source details must not silently overwrite the historical evidence associated with an earlier detection event.

The system must not unnecessarily duplicate actual patient information values or expose sensitive patient information through detection evidence. Access to provenance and verification metadata must remain subject to the owning organisation's patient-data access restrictions.

Verification and provenance metadata must support human assessment and explainability only. They must not independently establish patient identity, determine a duplicate review outcome or trigger automatic patient-record merging, deletion or modification.

The final metadata attributes, controlled values, validation rules and database constraints must be defined during detailed technical design and formally reviewed before implementation.

21. Matching Method and Score Integrity: Each duplicate detection event must identify the matching method or rule used. The approved matching methods are Exact, Normalised, Fuzzy and Rule-Based. Where a matching score is generated, it must be within the range of 0 to 100 and must be interpreted according to the applicable matching method or rule. Matching scores are optional and must not be treated as proof that two patient records belong to the same person. Detection thresholds must be configurable according to the applicable matching method or rule, and changes to matching methods, rules or thresholds must be appropriately authorised and audited. Matching results and scores must support the prioritisation of candidates for human review and must not trigger automatic confirmation, merging or deletion of patient records.

22. **Duplicate Review Integrity:** Every PatientDuplicateReview record must reference a valid candidate and identify the authorised reviewer responsible for the decision.

23. Duplicate Review Status Integrity: PatientDuplicateCandidate review statuses must use only the approved values Pending Review, Confirmed Duplicate, Not a Duplicate and Inconclusive. A new candidate must begin with Pending Review status. An authorised reviewer may change Pending Review to Confirmed Duplicate, Not a Duplicate or Inconclusive. Confirmed Duplicate and Not a Duplicate candidates may only return to Pending Review through an authorised formal reopening supported by a mandatory reopening justification. An Inconclusive candidate may be reassessed when new information becomes available, with each reassessment recorded as a separate review decision. Review notes are mandatory for Confirmed Duplicate, Not a Duplicate and Inconclusive decisions but are not required for Pending Review. Every permitted status change must be recorded in a separate PatientDuplicateReview record, and the candidate's current status must remain consistent with its latest valid review decision. Status changes must be authorised and protected against unauthorised modification.

### DD-02: Candidate Review Lifecycle and Status Transition Clarification

The PatientDuplicateCandidate review lifecycle must follow an explicitly defined and controlled status-transition process covering all approved review statuses: Pending Review, Confirmed Duplicate, Not a Duplicate and Inconclusive.

A newly created candidate must begin with Pending Review status. Following an authorised review, it may transition to Confirmed Duplicate, Not a Duplicate or Inconclusive.

Candidates with Confirmed Duplicate or Not a Duplicate status may return to Pending Review only through an authorised formal reopening process supported by a documented reopening justification.

An Inconclusive candidate may be reassessed when additional relevant patient information or other valid comparison evidence becomes available. Following reassessment, the authorised reviewer may assign Confirmed Duplicate, Not a Duplicate or retain Inconclusive status where the available evidence remains insufficient, missing or conflicting. An Inconclusive candidate must not automatically return to Pending Review.

Every reassessment must generate a separate PatientDuplicateReview history record, including the previous status, resulting status, authenticated reviewer, review notes and review timestamp. Where the status remains Inconclusive, the new review record must preserve both the previous and resulting status as Inconclusive.

All status changes and reassessment decisions must be authorised, validated and historically preserved. No detection event, matching algorithm or automated process may independently alter the candidate's human review status.

24. Duplicate Review History: Every review decision and authorised reopening must create a separate PatientDuplicateReview record. Previous review records must be preserved and must not be overwritten or deleted to conceal earlier outcomes.

25. **No Automatic Patient Merging:** Duplicate detection and review results must not automatically merge, delete, transfer or modify patient records.

### 4.4.4 Patient Sharing Request Integrity

26. **Sharing Request References:** Every PatientSharingRequest must reference a valid patient, owning organisation, requesting organisation and requesting user.

27. **Organisation Separation:** The requesting organisation must be different from the organisation that owns the patient record.

28. **Requesting User Authorisation:** The requesting user must have valid membership and appropriate permissions within the requesting organisation when submitting the request.

29. **Request Scope and Purpose:** The requested information scope and purpose must be recorded and must not imply unrestricted access to the patient's complete record by default.

30. Patient Sharing Request Status Integrity: PatientSharingRequest records must use only the approved statuses Pending Review, Requires Clarification, Approved, Rejected, Withdrawn and Expired. The permitted transitions are Pending Review to Requires Clarification, Approved, Rejected, Withdrawn or Expired; Requires Clarification to Pending Review, Rejected, Withdrawn or Expired; and Approved to Withdrawn or Expired only where PatientSharingAccess has not yet been established. Rejected, Withdrawn and Expired are terminal statuses and must not be reactivated. A clarification response must return the request to Pending Review for a fresh review and must not automatically approve the request or grant access. Once PatientSharingAccess has been established, withdrawal or expiry of the original request must not be used to terminate that access. All status transitions must be authorised, validated and recorded in the associated PatientSharingRequestHistory.

31. **Request Deadline and Expiry Integrity:** Review deadlines, clarification deadlines, approval validity periods and actual expiry timestamps must remain consistent with the approved request lifecycle rules.

32. **Request Withdrawal Integrity:** Withdrawal must only be permitted under the approved conditions. Withdrawal of an approved request must not be used to terminate access already established through PatientSharingAccess.

33. **Request History Integrity:** Every PatientSharingRequestHistory record must reference exactly one valid sharing request and preserve its associated lifecycle event.

34. **Request History Actor Integrity:** USER events must identify the responsible user and must not identify a system actor. SYSTEM events must identify the responsible system process and must not identify a user as the actor.

35. **Request History Status Integrity:** Previous and new statuses, event types and event timestamps must remain consistent with the approved request lifecycle. The initial submission event must correctly represent the absence of a previous status.

36. **Request History Accountability:** Every PatientSharingRequestHistory event must preserve the information applicable to its event type. Approval and rejection events must retain the responsible reviewer and decision notes. Clarification requests must preserve the clarification details, while clarification responses must preserve the submitted response and responsible user. Withdrawal events must identify the responsible user and event timestamp. Expiry events must preserve the expiry deadline, expiry reason, responsible system actor and actual event timestamp. All significant lifecycle events must retain their responsible actor and occurrence timestamp.

37. **Request History Preservation:** Request history records must remain associated with their original sharing request and must not be overwritten or deleted to conceal previous actions or decisions.

### 4.4.5 Patient Sharing Access Integrity

38. **Sharing Access Authorisation:** Every PatientSharingAccess record must reference a valid approved PatientSharingRequest. Approval alone must not be treated as automatic establishment of access.

39. **Approval Event Reference:** Every PatientSharingAccess record must reference the specific PatientSharingRequestHistory record representing the APPROVE event that authorised the access grant.

40. **Approval Event Consistency:** The referenced approval history record must belong to the same sharing request identified by the access record, represent an APPROVE event and identify the same authorised approver recorded in approved_by_id.

41. **Organisation Consistency:** The patient, owning organisation and receiving organisation in the access record must remain consistent with the associated approved sharing request. The receiving organisation must correspond to the requesting organisation.

42. **Approved Scope Integrity:** The approved information scope must not exceed the scope authorised by the sharing request and its approval decision.

43. **Approved Purpose Integrity:** The approved purpose must remain consistent with the purpose authorised by the sharing request.

44. **Access Period Integrity:** The `start_date` and `expiry_date` attributes of every PatientSharingAccess record must represent exact date-and-time timestamps. Both timestamps must be stored and compared in Coordinated Universal Time (UTC). The `expiry_date` must be strictly later than the `start_date`, ensuring that every access record has a positive validity period. Both timestamps must remain within the applicable approval validity period of the associated PatientSharingRequest. The system must not permit an access period that begins before the authorised start or extends beyond the authorised expiry.

45. Patient Sharing Access Status Integrity: PatientSharingAccess records must use only the approved statuses Scheduled, Active, Suspended, Expired and Revoked. When an access record is created, its initial status must be Scheduled. The permitted transitions are Scheduled to Active, Revoked or Expired; Active to Suspended, Revoked or Expired; and Suspended to Active, Revoked or Expired. Activation must occur only when the approved start date has been reached and all authorisation conditions remain valid. Restoration from Suspended to Active must be performed by an authorised user with a recorded justification. Expired and Revoked are terminal statuses and must not be reactivated. Expiry must be enforced automatically when the approved expiry date is reached. Every lifecycle transition must create a corresponding PatientSharingAccessHistory record, and the current access status must remain consistent with its latest valid history event.

46. **Access Expiry Integrity:** Access must cease when its approved validity period expires. Expired access must not continue to provide access to patient information.
**Access Expiry Boundary Enforcement:** The system must deny access to patient information when the current UTC timestamp is equal to or later than the approved `expiry_date`. This check must be performed during every applicable backend access-validation operation and must not depend solely on background expiry processing or the updating of the access status to Expired. Background processing must also update eligible access records to Expired and create the corresponding PatientSharingAccessHistory event. Delayed background processing must never permit access beyond the approved expiry timestamp.

47. **Access Revocation Integrity:** Revoked access must preserve the identity of the responsible user, revocation reason and revocation timestamp.

48. **Access Restoration Integrity:** Restoration of suspended access to Active must be performed by an authorised user, supported by a recorded justification and preserved in PatientSharingAccessHistory. Expired and Revoked access records must remain terminal and must not be reactivated. Where access is required again after expiry or revocation, a new authorisation through the patient sharing request process and a new PatientSharingAccess record must be established.

49. **Multiple Access Records:** Multiple access records associated with one request must each remain within the scope, purpose, duration and authorisation of that request and its approval decision.

50. **Receiving Organisation User Access:** Approval for a receiving organisation must not grant unrestricted access to every user in that organisation. Individual access must remain subject to appropriate membership, permissions and resource-level restrictions.

### 4.4.6 Patient Sharing Access History Integrity

51. **Access History References:** Every PatientSharingAccessHistory record must reference exactly one valid PatientSharingAccess record.

52. **Access History Event Integrity:** Access history event types must use the approved controlled values: ACCESS_CREATED, ACCESS_ACTIVATED, ACCESS_SUSPENDED, ACCESS_RESTORED, ACCESS_REVOKED and ACCESS_EXPIRED.

**53. Access History Actor Integrity:** Each PatientSharingAccessHistory record must identify its actor using the approved `actor_type` values USER or SYSTEM. For USER events, `actor_user_id` must identify the responsible authorised user and `actor_system` must be NULL. For SYSTEM events, `actor_system` must identify the responsible automated system process and `actor_user_id` must be NULL.

The following event-to-actor assignments must apply:

- `ACCESS_CREATED`: USER
- `ACCESS_ACTIVATED`: SYSTEM
- `ACCESS_SUSPENDED`: USER
- `ACCESS_RESTORED`: USER
- `ACCESS_REVOKED`: USER
- `ACCESS_EXPIRED`: SYSTEM

The system must prevent missing, conflicting or inconsistent actor information. Every event must be attributed to the actor responsible for the actual successful lifecycle operation.

**54. Access History Status Integrity:** Each PatientSharingAccessHistory record must preserve the correct `previous_status`, `new_status` and `event_type` combination according to the approved access-status lifecycle.

The following event-to-status transitions must apply:

- `ACCESS_CREATED`: NULL → Scheduled.
- `ACCESS_ACTIVATED`: Scheduled → Active.
- `ACCESS_SUSPENDED`: Active → Suspended.
- `ACCESS_RESTORED`: Suspended → Active.
- `ACCESS_REVOKED`: Scheduled, Active or Suspended → Revoked.
- `ACCESS_EXPIRED`: Scheduled, Active or Suspended → Expired.

The initial `ACCESS_CREATED` event must have a NULL `previous_status` and a `new_status` of Scheduled. Expired and Revoked statuses are terminal and must not have subsequent lifecycle transitions.

Every history event must accurately represent its corresponding successful PatientSharingAccess status change. The system must reject invalid, inconsistent or unauthorised transitions and must not record failed or rejected attempts as successful lifecycle events.

55. Access History Reason Integrity: ACCESS_SUSPENDED, ACCESS_RESTORED and ACCESS_REVOKED events must contain a mandatory event_reason explaining the action. ACCESS_EXPIRED events must preserve the expiry_deadline_at value that triggered the expiry process. The recorded reason and expiry deadline must accurately reflect the event and must not be omitted or altered to conceal the circumstances of an access lifecycle change.

56. Access History Timestamp Integrity: Every PatientSharingAccessHistory record must preserve the actual date and time at which its corresponding lifecycle event occurred in occurred_at. The created_at attribute must separately record when the history record was created. Both timestamps must be timezone-aware. The system must not substitute the history record creation time for the actual event occurrence time or alter historical timestamps to conceal when an event occurred.

**57. Access History Preservation and Parent Record Deletion:** PatientSharingAccessHistory records must be maintained as chronological audit records for their associated PatientSharingAccess records, subject to approved retention and lawful disposal requirements. Historical records must not be overwritten, modified or deleted through normal application operations to conceal or remove previous lifecycle events. Where a correction is necessary, it must be recorded through an appropriate additional audit event without destroying the original history.

A PatientSharingAccess record with associated PatientSharingAccessHistory records must not be physically deleted through ordinary application operations where such deletion would compromise historical accountability or the required parent-history relationship. The parent access record must remain available in its original or appropriately archived form so that its associated history records remain traceable to it. Archival, deactivation or other retention operations must not sever or invalidate this relationship.

Any legally authorised disposal must follow approved retention and disposal policies, documented authorisation and a controlled, auditable process. The disposal process must explicitly address the associated access-history records and preserve all historical information required by applicable legal, regulatory and organisational obligations. Appropriate database constraints and access controls must protect the integrity and preservation of access history. The specific foreign-key deletion behaviour and technical implementation mechanism shall be determined during detailed technical design and formally reviewed before implementation.

### 4.4.7 Referential, Deletion and Transactional Integrity

58. **Foreign-Key Integrity:** Every relationship between Patient Module entities must reference an existing record of the expected entity.

59. Organisation Relationship Integrity: Every organisation-owned patient record and its dependent records must maintain consistent organisation relationships. Where a registration facility is recorded for a patient, it must belong to the same organisation that owns the patient record. The absence of a registration facility must not invalidate the patient record. Both patient records referenced by a PatientDuplicateCandidate must belong to the same owning organisation under the approved initial duplicate-detection architecture. For PatientSharingRequest, the owning organisation must match the patient's owning organisation, while the requesting organisation must be a different valid organisation. For PatientSharingAccess, the owning organisation must match the patient's owning organisation, and the receiving organisation must match the requesting organisation recorded in the approved sharing request. The system must reject relationships that create inconsistent or unauthorised cross-organisation associations.

60. Orphaned Record Prevention: Database relationships and deletion behaviours must ensure that every dependent patient record remains associated with a valid parent record. This includes PatientContact and PatientAddress records referencing valid patients; PatientDuplicateCandidate records referencing two valid, distinct patient records; PatientDuplicateDetectionEvent records referencing valid duplicate candidates; PatientDuplicateDetectionEvidence records referencing valid detection events; PatientDuplicateReview records referencing valid duplicate candidates; PatientSharingRequest records referencing valid patients and organisations; PatientSharingRequestHistory records referencing valid sharing requests; PatientSharingAccess records referencing valid sharing requests, patients and the specific PatientSharingRequestHistory APPROVE event authorising the access grant; and PatientSharingAccessHistory records referencing valid access records. The system must prevent the creation of orphaned records and preserve required historical relationships.

61. Audit History Protection: Deletion behaviours must prevent automatic cascading deletion of historical records required for accountability and auditability, including PatientDuplicateReview, PatientSharingRequestHistory and PatientSharingAccessHistory records. Patient duplicate-detection events and their associated evidence must also be preserved according to approved retention requirements. Restrictive deletion behaviour must be applied where necessary to maintain historical relationships and prevent the loss of previous decisions, detection results and access lifecycle events. Corrections to historical information must preserve the original records and follow approved audit procedures.

62. Retention and Archival Integrity: Patient records and all associated dependent records, including contact information, addresses, duplicate-detection records, review histories, sharing requests, sharing access records and their associated histories, must be retained, archived or disposed of according to approved data-retention policies and applicable legal and organisational requirements. Archival operations must preserve required relationships, historical accountability and audit information. Records must not be deleted or disposed of solely because they are inactive, archived or no longer involved in current operations. Any authorised disposal must follow documented approval and procedures, including appropriate treatment of dependent records and historical references.

63. **Request Transaction Integrity:** A successful patient-sharing request status transition and its corresponding PatientSharingRequestHistory record must be committed within the same database transaction.

64. **Access Transaction Integrity:** The creation of a PatientSharingAccess record and its corresponding `ACCESS_CREATED` PatientSharingAccessHistory event must occur within the same database transaction. If either operation fails, both operations must be rolled back. Every successful PatientSharingAccess lifecycle transition and its corresponding PatientSharingAccessHistory event must also be committed within the same database transaction.

65. **Transaction Rollback:** If a status change or its corresponding history operation fails, the transaction must be rolled back to prevent inconsistent records.

66. Concurrent Update Integrity: Concurrent modifications to patient records, duplicate-review decisions, patient-sharing requests and patient-sharing access records must be controlled to prevent conflicting updates, duplicate decisions and inconsistent lifecycle histories. The system must apply appropriate database transaction controls, record locking or equivalent concurrency-management mechanisms when processing sensitive status changes and approval decisions. Before committing a lifecycle transition, the system must verify that the record's current status still permits the requested transition. Concurrent operations must not overwrite previously committed decisions, create duplicate history events for the same successful transition or leave the current record status inconsistent with its associated history. Failed or conflicting operations must be rejected or safely retried without compromising data integrity.

67. **Backend Enforcement:** Organisation ownership, membership, permissions, patient access, sharing scope and access validity must be enforced by backend authorisation controls. Frontend restrictions alone are insufficient.

68. Database Constraint Enforcement: The database must enforce appropriate primary-key, foreign-key, unique, check and other relevant integrity constraints to support the approved Patient Module design. These constraints and other appropriate database-level mechanisms must enforce required relationships, organisation consistency, unique patient numbers within their owning organisations, distinct patient records in duplicate candidates, valid controlled status values, valid date relationships and other approved entity-specific integrity rules. Database-level enforcement must prevent invalid or inconsistent records from being persisted, even when application-level validation is bypassed. Where a requirement cannot be fully enforced through database constraints or other appropriate database-level mechanisms, an appropriate backend validation and transaction-control mechanism must be implemented and tested.

The implementation must combine database constraints, model validation, transaction management and backend authorisation controls to preserve the integrity and confidentiality of patient information.

Application-level validation must complement, rather than replace, database integrity constraints.

**Section Review and Approval Status:**

- Section: 4.4
- Title: Database Integrity Requirements
- Status: Formally Approved
- Approval Scope: Patient identity and ownership integrity, patient contact and address integrity, duplicate detection and review integrity, patient sharing request integrity, patient sharing access integrity, patient sharing access history integrity, referential integrity, deletion restrictions, transactional consistency, and associated database integrity requirements.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

## 4.5 Design Decisions and Approved Resolutions

The design decisions initially identified for further review have been resolved through formal review and approval. Their approved requirements are summarised below and incorporated into the relevant sections of this document.

### 4.5.1 Programme-Specific Demographic Requirements

The Patient Module shall maintain a common minimum patient information structure. Additional demographic fields may be configured as mandatory for individual programmes, services or data-collection activities according to their operational requirements.

Programme-specific requirements must:

1. Remain consistent with the approved patient identity architecture.
2. Collect only information necessary for the legitimate programme purpose.
3. Be validated during the relevant data collection or submission process.

**Decision Status:** Formally Approved.

### 4.5.2 Patient Status Transition Rules

The Patient Module shall support the following permitted status transitions:

- Active to Inactive, Under Review or Archived.
- Inactive to Active, Under Review or Archived.
- Under Review to Active, Inactive or Archived.
- Archived to No routine reactivation. Exceptional restoration requires authorised review.

Every status change must record the previous status, new status, reason, responsible user and timestamp.

Only authorised users with appropriate permissions may initiate status changes. Access restrictions shall remain separate from patient lifecycle status. Applying or removing an access restriction must not automatically change the patient's lifecycle status.

**Decision Status:** Formally Approved.

### 4.5.3 Duplicate Matching Criteria

Potential duplicate patient records shall be identified through a multi-attribute matching approach using available patient names, dates of birth, phone numbers and organisation-specific patient numbers.

The system must record the matching attributes and method used. An optional matching score may help prioritise candidates for review but must not independently establish that two records represent the same patient.

An authorised human reviewer must examine flagged candidates and make the final decision. Automatic merging, deletion or transfer of patient records is prohibited.

**Decision Status:** Formally Approved.

### 4.5.4 Patient Sharing Approval Hierarchy

The initial implementation shall use a single-level approval hierarchy for cross-organisation patient information sharing.

Each owning healthcare organisation shall designate an authorised Patient Data Approver. Only that designated approver may approve or reject a sharing request on behalf of the owning organisation.

The approver must review the requesting organisation, requesting user, patient record, requested information, stated purpose, applicable legal basis or authorisation, and supporting evidence where required.

The approver may approve, reject or return a request for clarification. The system must record the approver's identity, decision, date and time, and justification.

Approval of a sharing request does not automatically grant access. A separate PatientSharingAccess record must establish the authorised scope, purpose, start date, expiry date and access status.

Additional approval levels may be introduced in future where organisational policy or applicable legal requirements make them necessary.

**Decision Status:** Formally Approved.

### 4.5.5 Patient Information Retention and Archival Model

The Patient Module shall implement a policy-based retention and controlled archival model. Retention and disposal arrangements must reflect applicable legal and regulatory obligations and approved organisational policies.

The following requirements shall apply:

1. **Policy-Based Retention:** Patient information retention periods shall be determined by applicable laws, regulations and approved organisational policies. The system shall not impose one universal retention period for every record category.

2. **Configurable Retention Rules:** The system shall support configurable retention rules by organisation, record category and programme where operationally necessary.

3. **Inactive Records:** A patient record becoming inactive must not automatically trigger archival or deletion.

4. **Controlled Archival:** Archival must preserve the record, its ownership, relationships and associated audit history.

5. **Record Retrieval:** Archived records must remain retrievable by appropriately authorised users. Retrieval activities must be recorded in the audit trail.

6. **Retention Monitoring:** The system shall support retention monitoring, expiry notifications and legal holds where applicable.

7. **Retention Expiry Review:** Reaching a retention expiry date must trigger an authorised review rather than automatic deletion.

8. **Authorised Disposal:** Disposal must require documented authorisation, verification of applicable legal and organisational obligations, and secure destruction through an approved process.

9. **Disposal Evidence:** Appropriate disposal evidence and audit records must be retained, subject to applicable legal and regulatory requirements.

10. **Policy Review:** Organisations must periodically review their retention and disposal policies to ensure that system configuration remains appropriate.

Specific retention periods shall not be assumed or hard-coded until the applicable legal, regulatory and organisational requirements have been established and approved.

**Decision Status:** Formally Approved.

### 4.5.6 Design Approval Boundary

The approvals documented in this section apply specifically to the design decisions and requirements expressly described in Sections 4.5.1 to 4.5.6. These approvals do not constitute formal approval of the complete Patient Module design specification or any deliverable whose full scope remains subject to review and approval. They do not, by themselves, constitute approval to implement database models, generate migrations or execute database migrations.

The approved requirements must be reconciled with the complete database architecture, entity relationships, integrity constraints and initial migration plan before implementation is authorised.

**Section Review and Approval Status:**

- Section: 4.5
- Title: Design Decisions and Approved Resolutions
- Status: Formally Approved
- Approval Scope: Programme-specific demographic requirements, patient status transition rules, duplicate matching criteria, patient sharing approval hierarchy, patient information retention and archival model, and design approval boundaries.
- Implementation Status: Not Authorised
- Migration Status: Not Authorised

# 5. Security and Privacy Considerations

The Patient Module must apply the approved HealthData_Manager security and multi-organisation architecture.

Key requirements include:

- Organisation-specific patient ownership.
- Backend-enforced organisation-level isolation.
- Role and permission-based access.
- Restricted cross-organisation access.
- Audit logging of sensitive patient operations.
- Controlled patient information exports.
- Protection of patient information in files and API responses.
- Data minimisation and appropriate retention controls.

Applicable Nigerian data protection requirements, including the Nigeria Data Protection Act 2023 where applicable, must be considered during detailed design and subject to appropriate legal review.

This document does not constitute confirmation of legal or regulatory compliance.

# 6. Implementation Restriction

The patient database models must not be implemented until the relevant design decisions have been reviewed and formally approved.

No initial database migrations shall be executed until the complete foundational model set and migration plan have been reviewed and authorised.

## 6.1 Approved Patient Identity Architecture

**Architecture Decision:** Organisation-Specific Patient Identity Model

**Approval Status:** Formally Approved

The organisation-specific patient identity model is approved for the initial implementation of HealthData_Manager.

Under this architecture:

1. Each healthcare organisation shall maintain its own patient records.
2. Every patient record shall have a unique system-generated UUID.
3. Each organisation shall assign its own patient identification number.
4. Every patient record shall have an explicit owning organisation.
5. Access to patient records shall be restricted to authorised users within the owning organisation.
6. Cross-organisation patient information sharing shall require explicit authorisation.
7. Potential duplicate patient records shall be flagged for human review. Automatic merging is prohibited.
8. Patient record changes and access activities shall be appropriately audited.

This approval establishes the initial patient identity architecture. Detailed database modelling, implementation and migration activities remain subject to their respective reviews and approvals.

# 7. Review and Approval

## 7.1 Deliverable Review Status

| Deliverable | Description | Status |
|---|---|---|
| 1.1 | Patient Module Functional Specification | Draft |
| 1.2 | Patient Information and Field Specification | Draft |
| 1.3 | Preliminary Patient Database Entity Design | Draft |

**Deliverable and Section Approval Clarification:**

Formal approval of an individual section or design component applies only to its explicitly documented approval scope. Such approval does not automatically establish formal approval of the complete deliverable unless the approval decision expressly covers the deliverable in its entirety.

The Draft status of a deliverable indicates that its complete scope has not yet received confirmed formal approval. Previously approved sections and components retain their respective approval statuses within their documented scopes.

The deliverables above remain in Draft status until their complete scopes have been reviewed and formally approved.

## 7.2 Formally Approved Design Components

The following components have received formal approval within their documented scopes:

| Reference | Design Component | Approval Status |
|---|---|---|
| 4.2.1 | Patient Entity | Formally Approved |
| 4.2.2 | PatientContact Entity | Formally Approved |
| 4.2.3 | PatientAddress Entity | Formally Approved |
| 4.2.4 (PatientDuplicateReview only) | PatientDuplicateReview Supporting Entity | Formally Approved, Limited Scope |
| 4.2.5 | PatientSharingRequestHistory Supporting Entity | Formally Approved, Limited Scope |
| 4.2.6 | PatientSharingAccess Entity | Formally Approved |
| 4.2.7 | PatientSharingAccessHistory Entity | Formally Approved |
| 4.3 | Preliminary Entity Relationships | Formally Approved |
| 4.4 | Database Integrity Requirements | Formally Approved |
| 4.5 | Design Decisions and Approved Resolutions | Formally Approved |

### 7.2.1 Conceptually Accepted Design Components

The conceptual design of the duplicate-detection entity group has been accepted as a coherent arrangement comprising the following four entities:

1. `PatientDuplicateCandidate`
2. `PatientDuplicateDetectionEvent`
3. `PatientDuplicateDetectionEvidence`
4. `PatientDuplicateReview`

This acceptance covers their documented purposes, responsibilities and conceptual relationships.

The conceptual acceptance of the complete entity group is distinct from the previously recorded formal approval of `PatientDuplicateReview`, which remains limited to its documented scope.

Detailed technical design decisions, including field types, database constraints, indexes, transaction handling, concurrency controls and enforcement mechanisms, remain subject to further technical design and review.

This conceptual acceptance does not constitute authorisation for implementation or database migration.

The previously recorded formal approval of `PatientDuplicateReview` remains limited to its documented scope and does not independently constitute formal approval of the complete duplicate-detection entity group or Section 4.2.4. The conceptual acceptance of the complete duplicate-detection entity group is separately recorded in Section 7.2.1 and does not extend to detailed technical design approval or implementation authorisation.

Approval of PatientSharingRequestHistory does not constitute approval of the complete PatientSharingRequest design or Section 4.2.5.

Each approval is restricted to the attributes, requirements, relationships and design decisions expressly documented within its approval scope.

## 7.3 Outstanding Design Review Items

The following components remain subject to review and formal approval:

1. Complete Patient Module Functional Specification.
2. Complete Patient Information and Field Specification.
3. Detailed technical design of the duplicate-detection entity group, including database constraints, field types, indexes, transaction handling, concurrency controls and enforcement mechanisms.
4. Complete PatientSharingRequest entity.
5. Reconciliation of the approved supporting entities with their respective parent entities and workflows.
6. Final review and approval of the complete Preliminary Patient Database Entity Design.

The conceptual acceptance of the duplicate-detection entity group does not remove the outstanding technical design requirements or constitute approval of the complete Patient Module specification.

## 7.4 Implementation and Migration Authorisation

Formal approval of individual design components does not constitute authorisation to implement the Patient Module database entities.

The following restrictions remain in force:

- Patient database model implementation is not authorised.
- Initial database migrations are not authorised.
- No patient records are to be created based on this preliminary design.
- Implementation may begin only after the complete patient database design has been reviewed and formally approved.
- Initial migration activities require separate review and authorisation.

## 7.5 Document Approval Status

**Document:** Patient Module Design Specification

**Overall Status:** Draft for Review

**Design Approval Status:** Partially Approved

**Implementation Status:** Not Authorised

**Migration Status:** Not Authorised

**Prepared for:** HealthData_Manager Database Development and Management Phase



## 7.6 Document Integrity Correction Record

**Record Date:** 12 December 2026

**Record Type:** Administrative Document Integrity Correction

**Document:** Patient Module Design Specification

**Correction Scope:**

The following authorised document-integrity corrections were completed:

1. The DD-01 heading was standardised to the level-three Markdown heading format: `### DD-01: Database-Level Enforcement of Candidate Pair Uniqueness`.
2. Nine corrupted separators in the patient-sharing lifecycle transition list were replaced with the correct Unicode right arrow (`→`, U+2192).

**Preservation and Verification:**

- All three approved DD-01 paragraphs were preserved.
- DD-02 and DD-03 headings and their existing content were preserved.
- The document's original line count and UTF-8 encoding characteristics were preserved during the correction.
- All nine lifecycle transitions were independently verified.
- A character-by-character reconstruction confirmed that reversing only the ten authorised corrections produced an exact match with the original backup.
- No other textual differences were detected.

**Original Backup:** `patient_module_design.md.backup_20261212_083510_326`

**Original Backup SHA-256:** `83F4CEE2DEC52E4456F10ECCF7ADD857C672BD038835BF6F1B52B50388146EB3`

**Corrected Document SHA-256 Before This Record:** `971386A6C150191719BE9AB4B747189B172F8680EEA116BBED8EF70E2B72EB77`

**Approval Boundary:**

This record documents administrative formatting and character-encoding integrity corrections only. It does not introduce new design decisions, expand existing design approvals, or authorise patient database model implementation or initial database migrations.
