# HealthData_Manager Installation Guide

**Document:** Installation Guide
**Project:** HealthData_Manager
**Document Version:** 1.0
**Status:** Draft for Review
**Platform:** Windows 11
**Backend Framework:** Django 6.1.3
**Database:** PostgreSQL 18.6

---

## 1. Introduction

This document provides the installation and configuration procedures required to set up the HealthData_Manager development environment on a Windows computer.

It covers the installation of the required software, retrieval of the project source code, creation of the Python virtual environment, installation of project dependencies, PostgreSQL database configuration, environment variable configuration and basic application verification.

The guide is intended for development and testing environments. Production deployment requires additional security, infrastructure and operational configuration.

## 2. System Requirements

| Component | Required version or configuration |
|---|---|
| Operating system | Windows 11 |
| Python | 3.14.7 |
| Django | 6.1.3 |
| PostgreSQL | 18.6 |
| Git | 2.56.0 or compatible |
| Code editor | Visual Studio Code |
| Python environment | Virtual environment (.venv) |
| Database adapter | Psycopg 3.3.9 |

Internet access is required to retrieve the project repository and install Python dependencies.

## 3. Install the Required Software

Install the following software before setting up the project:

1. Python 3.14.7, ensuring Python is accessible from PowerShell.
2. PostgreSQL 18.6, including its command-line tools.
3. Git for Windows.
4. Visual Studio Code as the primary development editor.

Verify the installations:

```powershell
python --version
git --version
psql --version
```

## 4. Obtain the Project Source Code

The project source code is maintained in:

https://github.com/Boduku/HealthData-Manager.git

For a new development computer:

```powershell
cd "$HOME\Documents"
git clone https://github.com/Boduku/HealthData-Manager.git
cd HealthData-Manager
```

If the repository is private, authorised GitHub access is required.

For an existing installation, navigate to the existing project directory instead of cloning another copy.

## 5. Create and Activate the Python Virtual Environment

From the project root:

```powershell
python -m venv .venv
```

Activate the environment:

```powershell
.\.venv\Scripts\Activate.ps1
```

The PowerShell prompt should display (.venv).

Verify the active interpreter:

```powershell
python --version
where.exe python
```

The active interpreter should resolve to the project's .venv directory.

If PowerShell blocks activation, use an appropriate user-level execution policy approved for the development computer. Avoid unnecessary machine-wide policy changes.

## 6. Install Project Dependencies

With the virtual environment active:

```powershell
python -m pip install -r requirements.txt
```

Verify Django:

```powershell
python -m django --version
```

The expected Django version is 6.1.3.

The requirements.txt file is the authoritative record of pinned Python dependencies, including Django, django-environ and Psycopg.

## 7. Install and Configure PostgreSQL

PostgreSQL 18.6 is the relational database management system used by HealthData_Manager.

Check its Windows service:

```powershell
Get-Service postgresql-x64-18
```

The expected service status is Running.

### 7.1 Create the Database User

The CREATE ROLE and CREATE DATABASE commands in this section are intended for fresh installations. If the role or database already exists, verify its configuration rather than executing the creation commands again.

For a fresh database installation, open PostgreSQL as its administrator:

```powershell
psql -U postgres -d postgres
```

Create the application role:

```sql
CREATE ROLE healthdata_user WITH LOGIN;
```

Set its password interactively:

```sql
\password healthdata_user
```

Use a strong password. Do not include it in source code or Git commits.

### 7.2 Create the Application Database

Create the project database and assign ownership:

```sql
CREATE DATABASE healthdata_manager OWNER healthdata_user;
```

Exit PostgreSQL:

```sql
\q
```

If the database and role already exist, do not recreate them. Verify their configuration instead.

## 8. Configure Environment Variables

HealthData_Manager uses a .env file for environment-specific configuration.

The file must be located in the project root, alongside manage.py.

For a fresh installation, create a file named .env in the project root, alongside manage.py.

Ensure that Windows does not save the file as .env.txt. Open the .env file in Visual Studio Code and enter the configuration below.

For a fresh installation, configure:

```text
SECRET_KEY=replace-with-a-strong-unique-secret
DEBUG=True
ALLOWED_HOSTS=127.0.0.1,localhost
DB_NAME=healthdata_manager
DB_USER=healthdata_user
DB_PASSWORD=your-database-password
DB_HOST=127.0.0.1
DB_PORT=5432
```

Replace the example secret and database password with secure values.

Security requirements:

- Never commit .env to GitHub.
- Never share the actual secret key or database password.
- Keep .env excluded through .gitignore.
- Use separate credentials and appropriate settings for testing and production.
- Do not use development settings as production security settings.

## 9. Verify the Project Configuration

Run the Django system check:

```powershell
python manage.py check
```

Expected result:

```text
System check identified no issues (0 silenced).
```

Verify PostgreSQL connectivity:

```powershell
python manage.py shell -c "from django.db import connection; connection.ensure_connection(); print(connection.vendor); print(connection.settings_dict['NAME'])"
```

Expected output:

```text
postgresql
healthdata_manager
```

If the connection fails, check the PostgreSQL service, database name, username, password, host, port and .env configuration.

## 10. Start the Development Server

Start the local Django development server:

```powershell
python manage.py runserver
```

During initial setup, Django may display its default installation success page. This is expected before the application's URL routes and frontend interfaces are implemented.
The default local address is:

http://127.0.0.1:8000/

Open the address in a browser to confirm that the Django application responds.

The development server is intended for local development and testing, not production deployment.

Stop the server by pressing CTRL + C.

## 11. Database Migration Safeguard

IMPORTANT: Do not run database migrations during the initial infrastructure installation.

The project architecture requires a custom Django user model in the accounts application and the corresponding AUTH_USER_MODEL configuration before the first migration.

Running initial migrations before this implementation may create an unsuitable database migration history.

Database migrations must only begin after:

1. The custom user model has been implemented.
2. AUTH_USER_MODEL has been correctly configured.
3. The model and authentication design have been reviewed.
4. The initial migration procedure has been approved.
5. The initial migration plan and database configuration have been reviewed and approved.

## 12. Git and Source Code Security

Verify that sensitive files are excluded:

```powershell
git check-ignore -v .env
```

Check repository status:

```powershell
git status
```

The .env file and .venv directory must not be committed.

Do not commit passwords, secret keys, production patient information or other confidential records.

## 13. Common Installation Problems

| Problem | Recommended check |
|---|---|
| Python command not recognised | Verify Python installation and PATH |
| Virtual environment activation fails | Check PowerShell execution policy |
| Django module not found | Activate .venv and install requirements |
| PostgreSQL service unavailable | Check the PostgreSQL Windows service |
| Database connection rejected | Verify database credentials |
| Database does not exist | Confirm database creation |
| .env values not recognised | Verify file location and Django settings |
| Git clone fails | Check internet access and GitHub permissions |

## 14. Installation Completion Criteria

The installation is considered successful when:

- [ ] Required software is installed.
- [ ] Project source code is available locally.
- [ ] Python virtual environment is created and activated.
- [ ] Project dependencies are installed successfully.
- [ ] PostgreSQL service is running.
- [ ] Application database and database role are configured.
- [ ] Required environment variables are configured.
- [ ] .env and .venv are excluded from Git.
- [ ] Django system check passes.
- [ ] Django successfully connects to PostgreSQL.
- [ ] Development server starts successfully.
- [ ] Initial database migrations have not been run prematurely.

## 15. Conclusion

This guide establishes a repeatable procedure for installing and configuring the HealthData_Manager development environment on Windows.

Successful completion provides the software, Python environment, database connection and configuration foundation required for subsequent application development.

The guide does not constitute production deployment approval or confirmation of regulatory compliance.
