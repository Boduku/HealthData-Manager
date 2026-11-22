# HealthData_Manager

## Development Environment

**Project:** HealthData_Manager

**Document:** Development Environment

**Version:** 1.0

**Status:** Draft for Review

---

## 1. Introduction

This document describes the software environment, operating system and development tools configured for the development of HealthData_Manager.

It establishes a technical reference for the development environment to support consistency, troubleshooting, maintenance and future development activities.

## 2. Operating Environment

The project is currently being developed on a Windows-based computer.

| Component | Configuration |
|---|---|
| Operating System | Windows 11 |
| Development Platform | Windows Desktop |
| Command-Line Interface | Windows PowerShell |
| Code Editor | Visual Studio Code |
| Project Directory | `C:\Users\Boduku\Documents\HealthData_Manager` |

## 3. Programming Environment

Python is the primary programming language for the project.

| Component | Installed Version or Configuration |
|---|---|
| Programming Language | Python |
| Python Version | 3.14.7 |
| Virtual Environment | Python `venv` |
| Virtual Environment Directory | `.venv` |
| Web Framework | Django |
| Django Version | 6.1.3 |
| Environment Configuration | django-environ |
| Database Adapter | Psycopg |

The project uses a dedicated Python virtual environment to isolate its application dependencies from other Python installations and projects.

The virtual environment is located at:

`C:\Users\Boduku\Documents\HealthData_Manager\.venv`

## 4. Backend Development Framework

Django serves as the primary backend web framework.

The Django project was initialized using:

`python -m django startproject config .`

The initial Django project structure includes:

- `manage.py`
- `config/settings.py`
- `config/urls.py`
- `config/asgi.py`
- `config/wsgi.py`

The backend will support application logic, authentication, access control, data processing, database interaction and API functionality.

## 5. Database Environment

PostgreSQL is the primary relational database management system selected for HealthData_Manager.

| Component | Configuration |
|---|---|
| Database System | PostgreSQL |
| Installed Version | 18.6 |
| Windows Service | `postgresql-x64-18` |
| Database Name | `healthdata_manager` |
| Database User | `healthdata_user` |
| Database Host | `127.0.0.1` |
| Database Port | `5432` |
| Python Database Adapter | Psycopg 3.3.9 |

The application database has been created, and database connectivity between Django and PostgreSQL has been successfully verified.

Database credentials are maintained in the project's local environment configuration file and must not be committed to the Git repository.

**Important:** The first Django database migration must only be performed after the custom user model has been implemented and configured.

## 6. Python Dependencies

The following principal packages have been installed and recorded in `requirements.txt`:

| Package | Version | Purpose |
|---|---|---|
| Django | 6.1.3 | Backend web framework |
| django-environ | 0.14.0 | Environment variable management |
| Psycopg | 3.3.9 | PostgreSQL connectivity |
| Psycopg Binary | 3.3.9 | Binary dependencies for Psycopg |
| asgiref | 3.13.0 | ASGI compatibility |
| sqlparse | 0.6.1 | SQL parsing support |
| tzdata | 2026.6 | Time-zone data |

The complete dependency list is maintained in the root-level `requirements.txt` file.

Additional packages will be introduced as required by approved development modules.

## 7. Environment Configuration

The project uses a `.env` file to manage environment-specific settings.

The configuration includes:

- Django secret key.
- Debug mode.
- Allowed hosts.
- Database name.
- Database username.
- Database password.
- Database host.
- Database port.

The `.env` file is excluded from Git tracking through `.gitignore`.

Sensitive credentials and secret configuration values must never be published in source code, documentation or public repositories.

## 8. Version Control Environment

Git is used for source code version control and project change tracking.

| Component | Configuration |
|---|---|
| Version Control System | Git |
| Installed Version | 2.56.0.windows.4 |
| Primary Branch | `main` |
| Remote Hosting Platform | GitHub |
| Repository | `https://github.com/Boduku/HealthData-Manager.git` |

The local Git repository has been initialized, and the initial project infrastructure commit has been pushed successfully to the GitHub remote repository.

The initial commit identifier is:

`14d67fa`

The repository's remote branch and local branch synchronization have been verified.

## 9. Project Directory Structure

The current project root contains the initial Django project infrastructure and supporting configuration files.

The principal items include:

- `config/` - Django project configuration.
- `.venv/` - Python virtual environment.
- `.env` - Local environment configuration.
- `.gitignore` - Git exclusion rules.
- `manage.py` - Django management utility.
- `requirements.txt` - Python dependency list.
- `documentation/` - Project technical documentation.

Additional Django applications, directories and supporting files will be introduced progressively during implementation.

## 10. Environment Verification

The following checks have been successfully performed:

1. Python version verification.
2. Django installation verification.
3. Virtual environment activation.
4. PostgreSQL Windows service verification.
5. PostgreSQL database connectivity verification.
6. Django system configuration check.
7. Environment variable configuration check.
8. Git installation and configuration verification.
9. Git repository initialization.
10. GitHub remote connectivity and push verification.
11. Confirmation that `.env` and `.venv` are excluded from Git tracking.
12. Confirmation that the local Git working tree is clean and synchronized with the remote branch.

The Django system check completed successfully without reported issues.

## 11. Development Environment Security

The following security practices apply to the development environment:

- Keep database credentials in the local `.env` file.
- Exclude `.env` and `.venv` from Git tracking.
- Do not publish secret keys or passwords.
- Use a dedicated database account rather than PostgreSQL superuser credentials for application access.
- Maintain version-controlled application dependencies.
- Avoid using identifiable production patient information during development without an approved legal and security basis.
- Prefer synthetic or properly de-identified data for development and testing.
- Keep backups of important project files and configuration records.

## 12. Current Environment Limitations

The following activities have not yet been completed or verified:

- Production server configuration.
- Production deployment.
- Production HTTPS configuration.
- Automated database backup and recovery testing.
- Production monitoring and logging configuration.
- CI/CD pipeline implementation.
- Full application security testing.

These activities will be addressed during the appropriate implementation phases.

## 13. Conclusion

The initial development environment for HealthData_Manager has been established using Python, Django, PostgreSQL, Git and GitHub.

The core development tools and database connectivity have been verified successfully.

This environment provides the foundation for subsequent database development, authentication implementation and application module development.

---

**Document:** Development Environment

**Version:** 1.0

**Project:** HealthData_Manager
