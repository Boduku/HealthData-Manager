# HealthData_Manager
## Database Configuration Guide

**Document:** Database Configuration Guide
**Filename:** database_configuration.md
**Project:** HealthData_Manager
**Version:** 1.0
**Status:** Draft for Review
**Phase:** Phase 3 - Development Environment and Project Infrastructure Setup

---

## 1. Introduction

This document describes the database architecture, configuration, connection management, security considerations, backup procedures and database verification processes for HealthData_Manager.

The system uses PostgreSQL as its relational database management system (RDBMS), with Django providing application-level database integration through the Psycopg database adapter.

The guide documents the existing development database configuration and establishes procedures for managing the database throughout the project's development lifecycle.

## 2. Database Management System

HealthData_Manager uses PostgreSQL as its primary relational database management system (RDBMS).

### 2.1 Installed Database Software

The verified development environment uses:

| Component | Configuration |
|---|---|
| Database management system | PostgreSQL |
| Installed version | PostgreSQL 18.6 |
| Database name | healthdata_manager |
| Database role | healthdata_user |
| Database host | 127.0.0.1 |
| Database port | 5432 |
| Python database adapter | Psycopg 3.3.9 |
| Django version | 6.1.3 |

### 2.2 Database Service

The PostgreSQL Windows service is:

`postgresql-x64-18`

The service must be running before Django can establish a database connection.

To check its status, execute:

`Get-Service postgresql-x64-18`

The expected status for normal development operations is `Running`.

## 3. Database Architecture

HealthData_Manager uses a shared PostgreSQL database architecture designed to support multiple healthcare organisations.

The application will use a central database with logically separated organisation-owned records.

### 3.1 Database Design Principles

The database architecture follows these principles:

1. Relational data modelling and structured database relationships.
2. Referential integrity through appropriate primary and foreign keys.
3. Organisation-level ownership and data separation.
4. Controlled access to patient-level and aggregated health information.
5. Consistent data validation and integrity enforcement.
6. Auditable changes to sensitive and operational records.
7. Appropriate indexing to support database query performance.
8. Controlled database access through the Django application.

### 3.2 Organisation-Level Data Separation

The system will support multiple healthcare organisations within the shared database architecture.

Organisation-owned records must be associated with the appropriate organisation context.

The application backend must enforce organisation-level access restrictions when retrieving, creating, updating or exporting records.

Database access must not rely solely on frontend restrictions.

PostgreSQL Row-Level Security may be evaluated as an additional layer of protection. It will not replace application-level authorisation and organisation isolation controls.

## 4. Database Connection Configuration

Django connects to PostgreSQL using configuration values stored in the project's `.env` file.

The `.env` file is located in the project root alongside `manage.py`.

### 4.1 Required Environment Variables

The database connection uses the following environment variables:

| Variable | Purpose |
|---|---|
| DB_NAME | PostgreSQL database name |
| DB_USER | Database application username |
| DB_PASSWORD | Database application password |
| DB_HOST | Database server address |
| DB_PORT | PostgreSQL connection port |

The following additional application variables are also required:

- SECRET_KEY
- DEBUG
- ALLOWED_HOSTS

### 4.2 Database Configuration Values

The existing development database uses:

`DB_NAME=healthdata_manager`

`DB_USER=healthdata_user`

`DB_HOST=127.0.0.1`

`DB_PORT=5432`

The actual database password and application secret must remain private in the local `.env` file.

Do not copy actual passwords or secret values into project documentation, GitHub commits, screenshots or public communication.

### 4.3 Django Database Settings

The Django database configuration is maintained in:

`config/settings.py`

The settings file loads the database connection values from the environment configuration.

The database connection must use the PostgreSQL backend and the configured environment variables rather than hardcoded credentials.

The expected Django database engine is:

`django.db.backends.postgresql`

## 5. Database User and Privilege Management

HealthData_Manager uses a dedicated PostgreSQL application role:

`healthdata_user`

This role is configured with login privileges and is not a PostgreSQL superuser.

### 5.1 Application Database Ownership

The existing database configuration is:

| Property | Value |
|---|---|
| Database | healthdata_manager |
| Owner | healthdata_user |
| Application role | healthdata_user |
| Superuser privilege | No |

The application role should have only the privileges required for its approved application operations.

### 5.2 Fresh Installation: Creating the Role and Database

The following commands are intended only for a fresh installation where the application role and database do not already exist.

Connect to PostgreSQL using an authorised administrative account:

`CREATE ROLE healthdata_user WITH LOGIN;`

Set the password interactively:

`\password healthdata_user`

Create the application database:

`CREATE DATABASE healthdata_manager OWNER healthdata_user;`

Exit the PostgreSQL command-line interface:

`\q`

If the role or database already exists, verify its configuration instead of attempting to recreate it.

Do not execute these creation commands against the existing installation as part of routine verification.

## 6. Django and PostgreSQL Integration

HealthData_Manager uses Django as its application framework and PostgreSQL as its relational database management system.

The Django application connects to PostgreSQL through the Psycopg database adapter.

### 6.1 Database Connection Configuration

Django database connection settings are maintained in:

`config/settings.py`

Database credentials and connection parameters are loaded from the project's `.env` file using `django-environ`.

The configured connection parameters are:

| Parameter | Configuration |
|---|---|
| Database engine | PostgreSQL |
| Database name | healthdata_manager |
| Database user | healthdata_user |
| Database host | 127.0.0.1 |
| Database port | 5432 |
| Database password | Stored privately in `.env` |

### 6.2 Database Connection Security

Database credentials must remain outside the application source code.

The `.env` file must:

- Remain in the project root directory.
- Be excluded from Git tracking through `.gitignore`.
- Never be uploaded to GitHub.
- Be accessible only to authorised users and processes.

### 6.3 Application Database Access

Django communicates with PostgreSQL through its configured database connection.

Database operations must follow the application's approved data access and organisation-isolation rules.

The application must not bypass its authorisation controls when accessing organisation-owned records.


## 7. Database Connection Verification

Database connectivity must be verified to confirm that Django can communicate successfully with the configured PostgreSQL database.

The following checks are used to verify the database configuration.

### 7.1 PostgreSQL Service Verification

Confirm that the PostgreSQL Windows service is running.

The configured service name is:

`postgresql-x64-18`

PowerShell verification command:

`Get-Service postgresql-x64-18`

The service status should indicate that PostgreSQL is running.

### 7.2 Django System Check

Run the Django system check:

`python manage.py check`

A successful check should report:

`System check identified no issues (0 silenced).`

### 7.3 Database Connection Test

Run the following command to verify the Django database connection:

`python manage.py shell -c "from django.db import connection; connection.ensure_connection(); print('Database vendor:', connection.vendor); print('Database name:', connection.settings_dict['NAME'])"`

A successful connection should identify:

- Database vendor: `postgresql`
- Database name: `healthdata_manager`

### 7.4 Verification Requirements

The database configuration is considered operational when:

- The PostgreSQL service is running.
- Django system checks complete without errors.
- Django successfully establishes a database connection.
- The expected PostgreSQL database is identified.

These checks verify connectivity and configuration. They do not constitute a database backup or restoration test.


## 8. Database Backup Procedures

Regular database backups are essential for protecting HealthData_Manager against accidental data loss, database corruption, hardware failure and other operational incidents.

PostgreSQL provides the `pg_dump` utility for creating logical backups of individual databases.

### 8.1 Backup Method

HealthData_Manager will use PostgreSQL's custom-format backup option for database backups.

The custom format supports flexible restoration using PostgreSQL's `pg_restore` utility.

### 8.2 Database Backup Command

The following command illustrates how to create a database backup:

`pg_dump -h 127.0.0.1 -p 5432 -U healthdata_user -F c -f "healthdata_manager_backup.dump" healthdata_manager`

The command parameters are:

| Parameter | Description |
|---|---|
| `-h` | PostgreSQL server address |
| `-p` | PostgreSQL server port |
| `-U` | Database user |
| `-F c` | Custom backup format |
| `-f` | Backup output file |
| Final argument | Database to back up |

PostgreSQL may request the database user's password during execution.

### 8.3 Backup Storage and Security

Database backup files must be protected against unauthorised access, modification and disclosure.

The following practices must be observed:

- Store backups in an authorised and secure location outside the project source-code repository.
- Restrict access to authorised personnel.
- Encrypt backups and protect encryption keys appropriately.
- Use meaningful backup filenames and record backup dates.
- Maintain appropriate backup retention periods.
- Keep additional copies in an approved separate storage location where operationally appropriate.
- Never upload database backups containing sensitive information to a public repository.

### 8.4 Backup Verification

A successful backup process should include verification that:

- The backup file was created.
- The file has a non-zero size.
- The backup can be recognised by PostgreSQL backup utilities.
- The backup is stored in the approved location.
- Restoration testing is performed under an approved procedure.

Creating a backup file alone does not establish that the database can be successfully restored.


## 9. Database Restoration Considerations

Database restoration is the process of recovering database information from a previously created backup.

Restoration may be required following accidental data loss, database corruption, system failure or other operational incidents.

### 9.1 Restoration Requirements

Before restoring a database backup, the following conditions must be considered:

- Confirm that the selected backup file exists and is accessible.
- Verify that the backup file is valid and readable.
- Confirm compatibility between the backup and the PostgreSQL environment.
- Ensure that the required database roles and permissions are available.
- Identify the intended restoration database.
- Obtain the necessary administrative authorisation.
- Preserve the existing database where required before undertaking restoration.

### 9.2 Database Restoration Command

PostgreSQL provides the `pg_restore` utility for restoring custom-format backups created using `pg_dump`.

Example restoration command:

`pg_restore -h 127.0.0.1 -p 5432 -U healthdata_user -d healthdata_manager healthdata_manager_backup.dump`

The command parameters are:

| Parameter | Description |
|---|---|
| `-h` | PostgreSQL server address |
| `-p` | PostgreSQL server port |
| `-U` | Database user |
| `-d` | Target database |
| Final argument | Backup file to restore |

The target database must exist before using this example command.

### 9.3 Restoration Safety

Database restoration must only be performed by authorised personnel following an approved recovery procedure.

The following safeguards apply:

- Do not restore a backup over an active production database without explicit approval.
- Where practical, restore into a separate test database first.
- Verify the recovered records and database structure before approving operational use.
- Confirm that application permissions and organisation-level data isolation remain intact.
- Document the restoration activity and its outcome.
- Protect recovered data using the same security and confidentiality controls as the original database.

### 9.4 Restoration Testing

Restoration procedures should be tested periodically under an approved testing schedule.

A successful restoration test should establish that the backup can be recovered and that the restored database is usable.

Backup creation without successful restoration testing does not establish full recovery capability.


## 10. Database Security and Access Control

Database security is essential to protecting the confidentiality, integrity and availability of information managed by HealthData_Manager.

Access to the database must be restricted to authorised application processes and personnel according to their approved responsibilities.

### 10.1 Database User Privileges

The application connects to PostgreSQL through the dedicated database role:

`healthdata_user`

The application role must not have PostgreSQL superuser privileges.

Database privileges should follow the principle of least privilege, granting only the permissions required for approved application operations.

Administrative database activities must be restricted to appropriately authorised personnel.

### 10.2 Credential Protection

Database credentials must be protected against unauthorised access and disclosure.

The following requirements apply:

- Store database credentials in the protected `.env` file.
- Exclude `.env` from Git tracking.
- Never hardcode database passwords in application source code.
- Do not share database credentials through public channels.
- Restrict access to configuration files.
- Rotate credentials when required by the approved security policy or following suspected compromise.

### 10.3 Organisation-Level Data Isolation

HealthData_Manager uses a shared database architecture supporting multiple healthcare organisations.

Organisation-owned records must be associated with the appropriate organisation context.

The application backend must enforce organisation-level access restrictions when retrieving, creating, updating, exporting or deleting records.

Users must not gain access to another organisation's information merely because they can connect to the application.

Cross-organisation access requires explicit authorisation and must be recorded through the appropriate audit mechanisms.

### 10.4 Patient Information Protection

Patient-level information requires additional confidentiality safeguards.

Access must be restricted according to approved user roles, organisation membership, facility assignments and applicable resource-level permissions.

Patient information must not be exposed through unrestricted public interfaces, reports, exports or document downloads.

### 10.5 PostgreSQL Row-Level Security

PostgreSQL Row-Level Security (RLS) may be evaluated as an additional database-level protection mechanism.

If implemented, RLS policies must be designed to support the approved organisation-isolation architecture.

RLS must complement, not replace, Django application-level authorisation.

Its implementation must account for database connection pooling, background processing and reliable organisation-context handling.

### 10.6 Audit and Security Monitoring

Database-related security activities must be supported by the application's audit and monitoring mechanisms.

Relevant events include:

- Authentication and access-control activities.
- Access to sensitive patient information.
- Data creation, modification and deletion.
- Data imports and exports.
- Administrative operations.
- Unauthorised access attempts.

Audit records must be protected against unauthorised modification and access.


## 11. Database Migration Management

Database migrations are used to manage changes to the HealthData_Manager database structure as application models and requirements evolve.

Django provides a migration framework that records and applies database schema changes in a controlled and structured manner.

### 11.1 Migration Management Approach

HealthData_Manager will use Django's built-in migration framework to manage database schema changes.

Migration files are generated from changes to Django application models and are maintained within the respective application migration directories.

Migration files must be included in Git version control.

### 11.2 Initial Migration Requirements

The initial database migration must not be performed until the following requirements have been satisfied:

- The custom user model has been implemented in the `accounts` application.
- The `AUTH_USER_MODEL` setting has been configured correctly.
- The custom user model and authentication architecture have been reviewed.
- The initial database model definitions have been reviewed.
- The database configuration has been verified.
- The initial migration plan has received formal approval.

This safeguard helps prevent complications arising from changing the custom user model after the initial database migration.

### 11.3 Migration Commands

Django provides the following commands for migration management:

Generate migration files:

`python manage.py makemigrations`

Review migration operations:

`python manage.py sqlmigrate app_name migration_number`

Apply approved migrations:

`python manage.py migrate`

The commands must be executed in the appropriate development, testing or production environment according to the approved migration procedure.

### 11.4 Migration Control and Version Management

The following practices must be observed:

- Review generated migration files before applying them.
- Include approved migration files in Git version control.
- Test migrations in the development and testing environments.
- Review potentially destructive schema changes before execution.
- Preserve appropriate database backups before significant production changes.
- Document migration failures and corrective actions.
- Avoid manually modifying database structures outside the approved migration process.

### 11.5 Migration Approval

Database migrations affecting production must follow an approved change-management procedure.

The procedure must consider application compatibility, data integrity, backup availability, recovery options and potential service interruption.


## 12. Troubleshooting

This section identifies common problems that may occur when configuring or connecting HealthData_Manager to PostgreSQL.

The troubleshooting procedures provide guidance for diagnosing and resolving database-related issues.

### 12.1 PostgreSQL Service Not Running

**Possible cause:**

The PostgreSQL Windows service is stopped or has failed to start.

**Recommended action:**

Check the service status:

`Get-Service postgresql-x64-18`

If authorised, start the service:

`Start-Service postgresql-x64-18`

### 12.2 Database Connection Failure

**Possible causes:**

- Incorrect database host or port.
- PostgreSQL service unavailable.
- Incorrect database credentials.
- Database does not exist.
- Network or connection configuration problems.

**Recommended action:**

Verify the `.env` database configuration, confirm that PostgreSQL is running and test the connection through Django.

### 12.3 Authentication Failure

**Possible causes:**

- Incorrect database username.
- Incorrect database password.
- Database role does not have LOGIN privileges.
- Authentication configuration restrictions.

**Recommended action:**

Verify the database role and its login privileges using an authorised PostgreSQL administrative account. Check the credentials privately without disclosing passwords.

### 12.4 Database Does Not Exist

**Possible cause:**

The configured database name does not match an existing PostgreSQL database.

**Recommended action:**

Verify the database name and confirm that the expected database exists before changing application configuration.

Do not recreate an existing database as a troubleshooting shortcut.

### 12.5 Django Database Configuration Errors

**Possible causes:**

- Incorrect database settings in `config/settings.py`.
- Missing environment variables.
- Incorrect `.env` file configuration.
- Missing or incompatible database adapter.

**Recommended action:**

Verify the environment variables, Django database settings and installed Psycopg package.

Run:

`python manage.py check`

### 12.6 Migration Errors

**Possible causes:**

- Incorrect application model definitions.
- Inconsistent migration history.
- Database permission problems.
- Unresolved model dependencies.

**Recommended action:**

Review the migration error and affected application models before making changes.

Do not delete migration files or modify database tables manually as an immediate workaround.

All migration corrections must follow the approved migration management procedure.

### 12.7 Security and Access Errors

**Possible causes:**

- Insufficient database privileges.
- Invalid organisation context.
- Application authorisation restrictions.
- Incorrect resource-level permissions.

**Recommended action:**

Review the relevant database privileges and application access controls. Investigate organisation-isolation failures carefully and preserve appropriate audit records.


## 13. Configuration Verification Checklist

The following checklist provides a summary of the database configuration requirements for HealthData_Manager.

It is intended to support technical verification and documentation of the development environment.

### 13.1 Database Infrastructure

- [ ] PostgreSQL 18.6 is installed.
- [ ] PostgreSQL Windows service is running.
- [ ] The application database `healthdata_manager` exists.
- [ ] The database owner is `healthdata_user`.
- [ ] The application database role has LOGIN privileges.
- [ ] The application database role does not have superuser privileges.

### 13.2 Django Integration

- [ ] Django 6.1.3 is installed.
- [ ] Psycopg 3.3.9 is installed.
- [ ] Database connection settings are configured in `config/settings.py`.
- [ ] Database credentials are loaded from `.env`.
- [ ] Django successfully connects to PostgreSQL.
- [ ] Django system checks complete without errors.

### 13.3 Security Configuration

- [ ] `.env` is excluded from Git tracking.
- [ ] Database credentials are not hardcoded in application source code.
- [ ] The application database role follows the least-privilege principle.
- [ ] Organisation-level data isolation is designed into the approved application architecture and will be enforced during implementation.
- [ ] Patient information is protected through appropriate access controls.
- [ ] Database and application audit requirements are documented.

### 13.4 Backup and Recovery

- [ ] Database backup procedures are documented.
- [ ] Backup storage and access protection requirements are documented.
- [ ] Database restoration procedures are documented.
- [ ] Restoration testing requirements are documented.

### 13.5 Migration Management

- [ ] The custom user model implementation requirement is documented.
- [ ] `AUTH_USER_MODEL` configuration is identified as a prerequisite.
- [ ] Initial migration safeguards are documented.
- [ ] Migration review and approval requirements are documented.
- [ ] No premature database migrations have been executed.

### 13.6 Verification Status

This checklist is a verification framework. Each item must be checked only after supporting evidence has been obtained.

Items concerning future implementation, backup execution, restoration testing and production deployment must remain unchecked until those activities have actually been completed and verified.



## 14. Conclusion

This document records the database infrastructure configured for HealthData_Manager, the verified connection between Django and PostgreSQL, and the documented procedures and requirements for database security, backup, restoration and migration management.

The development database environment and application connection have been established and verified. However, documented procedures for backup and restoration have not yet been demonstrated through actual backup and recovery tests.

Organisation-level data isolation, database access controls and other security measures will be implemented and tested during the relevant development phases. PostgreSQL Row-Level Security remains a potential additional safeguard for future evaluation.

Initial database migrations must remain pending until the custom user model has been implemented in the accounts application, AUTH_USER_MODEL has been configured, and the initial migration plan has received formal review and approval.

Production database deployment, operational backup arrangements, restoration testing and regulatory compliance assessments remain outside the completion status of this configuration document and require separate verification and approval.
