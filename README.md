# HealthData_Manager

### A Multi-Organisation Health Information Management System

HealthData_Manager is a web-based Health Information Management System under development to support multiple healthcare organisations in collecting, managing, validating, analysing, reporting and securely sharing health information.

The platform supports aggregated health data and individual patient-level information while maintaining organisational data separation, access control, confidentiality and accountability.

---

## Project Objectives

- Centralise health information management across participating organisations.
- Support the collection, storage and management of health information.
- Manage patient-level and aggregated health data.
- Improve data quality through validation and quality assurance.
- Provide dashboards, analytics and reporting capabilities.
- Enforce role-based access control and organisational data isolation.
- Maintain audit trails for important system activities.
- Support controlled information sharing and future interoperability.

---
## Planned System Modules

| No. | Module | Django Application |
|---|---|---|
| 1 | Core System | `core` |
| 2 | Organisation Management | `organisations` |
| 3 | User Authentication and Access Control | `accounts` |
| 4 | Facility Management | `facilities` |
| 5 | Health Programme Management | `programmes` |
| 6 | Patient Management | `patients` |
| 7 | Health Data Management | `data_management` |
| 8 | Data Quality Assurance | `data_quality` |
| 9 | Workflow Management | `workflows` |
| 10 | Reporting | `reporting` |
| 11 | Analytics | `analytics` |
| 12 | Document Management | `documents` |
| 13 | Notifications | `notifications` |
| 14 | Audit and Monitoring | `audit` |
| 15 | Public Information Portal | `public_portal` |
| 16 | Application Programming Interface | `api` |

These are planned application modules. Their implementation will follow the approved development roadmap.

---
## Technology Stack

| Component | Technology |
|---|---|
| Operating System | Windows 11 (development environment) |
| Programming Language | Python 3.14.7 |
| Backend Framework | Django 6.1.3 |
| Database | PostgreSQL 18.6 |
| Database Adapter | Psycopg 3.3.9 |
| Environment Configuration | django-environ |
| API Framework | Django REST Framework (planned) |
| Frontend | Django Templates, HTML, CSS and JavaScript |
| Data Analysis | Pandas and NumPy (planned) |
| Data Visualisation | Chart.js or equivalent (planned) |
| Version Control | Git and GitHub |

---

## System Architecture

HealthData_Manager follows a **modular monolithic architecture**. Its modules operate within one application while maintaining distinct responsibilities.

The approved architecture is organised around seven logical layers:

1. User Interface and Presentation
2. Application and Business Logic
3. Authentication, Authorisation and Security
4. Data Processing and Quality Assurance
5. Data Storage and File Management
6. Audit and Monitoring
7. Integration and External Services

The platform uses a shared application and database architecture with logical organisational data separation.

---
## Getting Started

### Prerequisites

The development environment requires:

- Windows 11
- Python 3.14.7
- PostgreSQL 18.6
- Git
- Visual Studio Code

### Obtain the Source Code

Clone the repository and enter the project directory:

```powershell
git clone https://github.com/Boduku/HealthData-Manager.git
cd HealthData-Manager
```

---
### Set Up the Python Environment

From the project root, create a virtual environment:

```powershell
python -m venv .venv
```

Activate the environment:

```powershell
.\.venv\Scripts\Activate.ps1
```

### Install Project Dependencies

With the virtual environment activated, install the required packages:

```powershell
python -m pip install -r requirements.txt
```

### Configure Environment Variables

Create a `.env` file in the project root and configure the required environment variables using the approved installation and database configuration guides.

Never commit `.env` or expose database credentials and secret keys.

---
### Verify the Installation

Run `python manage.py check` from the project root to verify the Django configuration.

A successful check should report: `System check identified no issues (0 silenced).`

### Database Migration Safeguard

**Do not run initial database migrations until the following conditions are satisfied:**

1. The custom user model has been implemented.
2. The `AUTH_USER_MODEL` setting has been correctly configured.
3. The foundational database design has been implemented and reviewed.
4. The initial migration procedure has been approved.

---

## Development Roadmap

HealthData_Manager is being developed through fifteen structured phases:

1. Project Initiation and Requirements Analysis
2. System Architecture and Technical Design
3. Development Environment and Project Infrastructure Setup
4. Database Development and Management
5. User Authentication, Access Control and Security
6. Frontend Development and User Interface
7. Data Management and Reporting Module
8. Data Quality Assessment and Assurance Module
9. System Administration and Configuration Module
10. Documentation and Coordination Module
11. Analytics, Visualisation and Intelligence
12. Reporting, Export and Information Dissemination
13. System Integration and Interoperability
14. Testing, Security Assessment and Optimisation
15. Deployment, Training, Documentation and Maintenance

---

## Current Development Status

| Phase | Description | Status |
|---|---|---|
| Phase 1 | Project Initiation and Requirements Analysis | Complete |
| Phase 2 | System Architecture and Technical Design | Complete |
| Phase 3 | Development Environment and Project Infrastructure Setup | Complete |
| Phase 4 | Database Development and Management | Next |

The project has completed its initial requirements analysis, system architecture and development infrastructure documentation.

Database implementation and the remaining application modules are still under development.

---

## Security and Data Protection

Security, privacy and confidentiality are foundational requirements of HealthData_Manager.

The system architecture incorporates provisions for:

- Role-based access control.
- Organisation-level data isolation.
- Controlled access to patient-level information.
- Secure environment configuration.
- Audit logging and accountability.
- Controlled file access and information sharing.
- Secure handling of reports and exported data.
- Appropriate data retention and backup procedures.

Applicable Nigerian data protection requirements, including the Nigeria Data Protection Act 2023, will require appropriate legal and compliance assessment.

This project documentation does not constitute regulatory certification or confirmation of legal compliance.

---

## Project Documentation

Detailed technical and project documentation is maintained in the `documentation` directory.

| Document | Description |
|---|---|
| [Project Overview](documentation/project_overview.md) | Introduction and general project information |
| [Development Environment](documentation/development_environment.md) | Development environment configuration |
| [Installation Guide](documentation/installation_guide.md) | Software installation and setup procedures |
| [Database Configuration](documentation/database_configuration.md) | PostgreSQL database configuration |
| [Git and GitHub Workflow](documentation/git_github_workflow.md) | Version control and repository management |
| [Security Configuration](documentation/security_configuration.md) | Development security configuration |
| [Phase 3 Completion Report](documentation/phase_3_completion_report.md) | Formal record of Phase 3 completion |

---


## Development Guidelines

- Follow the approved system architecture and project requirements.
- Develop modules according to the approved implementation sequence.
- Keep passwords, secret keys and confidential information out of source control.
- Document important implementation decisions and changes.
- Test functionality before committing code.
- Use Git commits to maintain development history and traceability.
- Obtain formal approval before declaring a project phase complete.

## Licence

No open-source licence has been assigned to this project. All rights remain reserved by the project owner unless permission is expressly granted.

## Project Vision

**Centralised Health Information Management. Better Data. Better Decisions.**
