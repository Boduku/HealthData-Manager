# HealthData_Manager

## Git and GitHub Workflow Guide

**Document:** Git and GitHub Workflow Guide
**Filename:** git_github_workflow.md
**Project:** HealthData_Manager
**Version:** 1.0
**Status:** Formally Approved
**Phase:** Phase 3 - Development Environment and Project Infrastructure Setup

---

## 1. Introduction

This document establishes the version control procedures and repository management practices for HealthData_Manager.

Git is used to track changes to the project's source code, configuration files and technical documentation. GitHub provides the remote repository for maintaining project history, synchronising development work and supporting collaboration.

The guide describes the existing Git environment and defines recommended procedures for repository management, branch organisation, commit practices, synchronisation, collaboration and protection of sensitive project information.

The procedures in this document apply throughout the development lifecycle of HealthData_Manager.

## 2. Version Control System

### 2.1 Git

Git is the distributed version control system used to manage changes within the HealthData_Manager project.

Git provides the following capabilities:

- Tracking changes to project files.
- Maintaining a history of development activities.
- Recording changes through commits.
- Supporting development branches.
- Comparing different versions of project files.
- Recovering previous versions when necessary.
- Supporting controlled development and maintenance.

### 2.2 GitHub

GitHub is used as the remote hosting platform for the HealthData_Manager Git repository.

The GitHub repository provides a central location for storing and maintaining the project's version-controlled files.

It supports:

- Remote source-code storage.
- Synchronisation between local and remote repositories.
- Development history and commit tracking.
- Branch management.
- Collaboration and code review.
- Issue tracking and project documentation.

### 2.3 Version Control Configuration

The verified development environment uses:

| Configuration | Current Value |
|---|---|
| Version control system | Git |
| Git version | 2.56.0.windows.4 |
| Remote repository platform | GitHub |
| Local branch | main |
| Remote name | origin |
| Repository URL | https://github.com/Boduku/HealthData-Manager.git |
| Git username | Henry Peter Boduku |
| Git email | hpboduku@gmail.com |
| Initial commit | 14d67fa |

The repository is configured with a local working directory and a remote GitHub repository.

## 3. Git Repository Structure

### 3.1 Project Root Directory

The HealthData_Manager Git repository is maintained within the project root directory:

`C:\Users\Boduku\Documents\HealthData_Manager`

The project root contains the Django application, configuration files, dependency definitions and technical documentation.

### 3.2 Repository Organisation

The project repository includes the following important files and directories:

| File or Directory | Purpose |
|---|---|
| `manage.py` | Django project management utility |
| `config/` | Django project configuration |
| `documentation/` | Project documentation and technical guides |
| `requirements.txt` | Python dependency definitions |
| `.gitignore` | Specifies files and directories excluded from Git |
| `.env` | Stores environment variables and sensitive configuration |
| `.venv/` | Local Python virtual environment |

Additional Django applications, testing directories, static files, templates and other project components will be introduced as development progresses.

### 3.3 Files Tracked by Git

Git should track project files required for development, maintenance and documentation.

These include:

- Django application source code.
- Project configuration files that do not contain secrets.
- Approved technical documentation.
- Dependency definition files.
- Database migration files.
- Automated tests.
- Frontend source files.
- Other essential project resources.

### 3.4 Files Excluded from Git

Files containing sensitive information, temporary development data or locally generated resources must be excluded where appropriate.

The existing `.gitignore` configuration excludes:

- `.env` environment configuration file.
- `.venv/` Python virtual environment.
- `__pycache__/` Python cache directories.
- `*.py[cod]` compiled Python files.
- `db.sqlite3` local SQLite database.
- `media/` uploaded media directory.

The `.gitignore` file must be reviewed and updated as new applications, tools and development requirements are introduced.

Sensitive credentials, private keys, production database backups and confidential patient information must never be committed to the repository.


**Important distinction:** The project working directory contains both tracked and untracked or excluded resources. The `.env` file and `.venv/` directory are local development resources and must remain excluded from Git. Their appearance in the repository organisation table does not mean they are committed to version control. The `.gitignore` file itself must be tracked so that exclusion rules are maintained across development environments.

## 4. Git Configuration

### 4.1 Git Installation

Git must be installed and accessible from the Windows PowerShell terminal before performing version-control operations.

The installed Git version can be verified using:

`git --version`

The verified development environment uses Git version `2.56.0.windows.4`.

### 4.2 Git User Identity

Git requires a username and email address to associate commits with their author.

The verified repository identity is:

| Configuration | Value |
|---|---|
| User name | Henry Peter Boduku |
| User email | hpboduku@gmail.com |

These settings can be inspected using:

`git config user.name`

`git config user.email`

Git configuration may be defined at the system, global or repository level. Repository-level settings take precedence over global settings, while global settings provide defaults for repositories that do not define their own values.

### 4.3 Configuring Git Identity

If Git identity settings are missing or need correction, they can be configured globally using:

`git config --global user.name "Your Name"`

`git config --global user.email "your-email@example.com"`

Alternatively, repository-specific identity settings can be configured without changing the global Git identity:

`git config user.name "Your Name"`

`git config user.email "your-email@example.com"`

The example values above must be replaced with the appropriate identity details before execution.

Existing verified settings should not be changed unnecessarily.

### 4.4 Repository Configuration

The HealthData_Manager repository uses the following configuration:

| Setting | Current Value |
|---|---|
| Local branch | `main` |
| Remote name | `origin` |
| Remote URL | `https://github.com/Boduku/HealthData-Manager.git` |

The configured remote can be inspected using:

`git remote -v`

The current branch can be checked using:

`git branch --show-current`

The repository configuration should be verified before performing important synchronisation or publishing operations.


## 5. Branch Management Strategy

### 5.1 Introduction to Git Branches

A Git branch provides an independent line of development within a repository. It allows changes to be developed and tested without immediately modifying the main branch.

Branches help organise development activities, isolate new features, correct defects and support controlled integration of changes.

### 5.2 Current Branch Configuration

The HealthData_Manager repository currently uses the `main` branch as its primary development branch.

The current branch configuration can be verified using:

`git branch --show-current`

The `main` branch contains the initial project infrastructure commit. Additional project documentation and application development work will be incorporated through reviewed commits.

### 5.3 Recommended Branch Naming Convention

As development progresses, the following branch naming convention may be adopted:

| Branch Prefix | Purpose | Example |
|---|---|---|
| `feature/` | Development of new functionality | `feature/user-authentication` |
| `fix/` | Correction of identified defects | `fix/login-validation` |
| `docs/` | Documentation development or updates | `docs/security-guide` |
| `refactor/` | Restructuring existing code without changing intended functionality | `refactor/account-model` |

These are recommended naming conventions and are not currently configured branches.

### 5.4 Creating and Switching Branches

A new development branch can be created and checked out using:

`git switch -c feature/feature-name`

To switch back to the main branch:

`git switch main`

To display available local branches:

`git branch`

The example branch name must be replaced with a meaningful name describing the intended development task.

### 5.5 Integrating Completed Changes

After development and testing, a feature branch may be integrated into `main` through a reviewed merge.

The merge process should include:

- Verification that the intended changes are complete.
- Review of the changes before integration.
- Execution of relevant tests.
- Resolution of any merge conflicts.
- Confirmation that the main branch remains functional.

For a solo developer, short-lived feature branches may be used when they provide a practical benefit. They are not mandatory for every small change.

### 5.6 Branch Management Principles

The following principles will guide branch management:

- Keep `main` in a stable and functional state.
- Use meaningful branch names.
- Avoid mixing unrelated changes in one branch.
- Test changes before merging them into `main`.
- Do not overwrite existing work when switching or merging branches.
- Avoid force-pushing to `main`.
- Preserve a clear history of development activities.


## 6. Commit Message Conventions

### 6.1 Purpose of Commit Messages

A Git commit records a set of changes to the project repository. Each commit should have a clear message describing the changes introduced.

Consistent commit messages make project history easier to understand, review, maintain and troubleshoot.

### 6.2 Commit Message Structure

HealthData_Manager will adopt a concise commit message convention based on the following structure:

`type: brief description`

The type identifies the general category of the change, while the description summarises the work performed.

### 6.3 Recommended Commit Types

| Commit Type | Purpose | Example |
|---|---|---|
| `feat` | Introduces new functionality | `feat: add organisation management` |
| `fix` | Corrects an identified defect | `fix: correct login validation` |
| `docs` | Adds or updates documentation | `docs: add database configuration guide` |
| `refactor` | Improves code structure without changing intended behaviour | `refactor: simplify account services` |
| `test` | Adds or updates tests | `test: add organisation model tests` |
| `chore` | Handles maintenance and supporting tasks | `chore: update project dependencies` |

These prefixes represent the project's recommended convention. They are not special Git commands or automatically enforced Git features.

### 6.4 Commit Message Guidelines

Commit messages should:

- Be brief, clear and descriptive.
- Explain the main change introduced.
- Use the appropriate commit type.
- Avoid vague descriptions such as `updates`, `changes` or `final work`.
- Focus on one logical set of related changes.
- Avoid including passwords, credentials, patient information or other confidential data.

### 6.5 Creating a Commit

A commit can be created using:

`git commit -m "docs: add installation guide"`

The example illustrates the required format. The actual message must describe the changes being committed.

Before creating a commit, review the staged changes to confirm that only the intended files and modifications are included.

### 6.6 Commit History Review

The project commit history can be inspected using:

`git log --oneline`

To inspect detailed information about a particular commit, use:

`git show <commit-id>`

Commit history should provide a reliable record of project development, documentation updates, corrections and completed implementation activities.

### 6.7 Commit Management Principles

The following principles will guide commit management:

- Create commits after meaningful and reviewable units of work.
- Use consistent commit message prefixes.
- Review changes before committing.
- Do not commit environment credentials or confidential information.
- Track Django migration files when they are introduced and reviewed.
- Keep commits focused rather than combining unrelated changes.
- Preserve commit history and avoid rewriting shared history unnecessarily.


## 7. Daily Git Workflow

### 7.1 Introduction

The daily Git workflow defines the procedures for checking the repository, reviewing changes, recording development activities and synchronising work with GitHub.

Following a consistent workflow helps maintain source-code integrity and reduces the risk of losing or unintentionally publishing changes.

### 7.2 Step 1: Check Repository Status

Before starting development work, inspect the repository status using:

`git status`

This command identifies modified, staged, untracked and deleted files and shows the current branch.

The repository status should be reviewed before performing other version-control operations.

### 7.3 Step 2: Synchronise with the Remote Repository

When remote updates may exist, inspect and synchronise the local repository with GitHub before beginning new work.

The following command updates the current branch only when the operation can be completed as a fast-forward:

`git pull --ff-only`

Before running this command, ensure that local changes have been reviewed and safely committed or otherwise protected.

If the working tree contains uncommitted changes, do not assume that synchronisation is safe. Review the changes first and resolve any issues before proceeding.

### 7.4 Step 3: Develop and Test Changes

Perform the intended development activity, such as:

- Creating or modifying application code.
- Updating database models.
- Developing user-interface components.
- Updating project documentation.
- Writing or improving automated tests.
- Correcting identified defects.

Run the relevant checks and tests before preparing changes for a commit.

### 7.5 Step 4: Review Changes

Inspect the changes made to tracked files using:

`git diff`

Check for whitespace errors and other patch-formatting problems using:

`git diff --check`

Review the repository status again:

`git status`

Newly created untracked files may not appear in `git diff`, so inspect them separately before staging.

### 7.6 Step 5: Stage Intended Files

Stage only the files intended for the next commit.

Use:

`git add <file-path>`

For example:

`git add documentation/project_overview.md`

Avoid staging every file automatically without first reviewing the repository contents.

### 7.7 Step 6: Review Staged Changes

Inspect the staged changes before committing:

`git diff --cached`

Confirm that the staged files contain only the intended work and do not include credentials, confidential information, patient records or unrelated changes.

### 7.8 Step 7: Commit Changes

After reviewing and approving the staged changes, create a commit using a descriptive message:

`git commit -m "docs: update project documentation"`

The commit message should follow the conventions established in Section 6.

### 7.9 Step 8: Push Changes to GitHub

Publish the committed changes to the corresponding remote branch.

For a branch being published for the first time:

`git push -u origin <branch-name>`

For a branch that already tracks its remote counterpart:

`git push`

Verify the result after pushing. Do not use force-push as a routine method of resolving synchronisation problems.

### 7.10 Step 9: Verify Repository Status

After synchronisation, verify the local repository status:

`git status`

Where applicable, confirm that the local branch is up to date with its remote counterpart and that no unintended changes remain.

### 7.11 Daily Workflow Principles

The following principles apply throughout development:

- Inspect repository status before starting and after completing work.
- Review remote updates before synchronising.
- Test changes before committing them.
- Stage only intended files.
- Inspect staged changes before creating commits.
- Use meaningful commit messages.
- Push changes to the appropriate remote branch.
- Never commit credentials, confidential patient information or unauthorised production data.
- Protect existing work before switching branches or resolving conflicts.


## 8. GitHub Repository Management

### 8.1 Introduction

GitHub provides remote repository hosting for HealthData_Manager. It serves as the central location for maintaining the project's published source code, approved documentation and version-control history.

The GitHub repository supports source-code preservation, project documentation, development tracking and future collaboration.

### 8.2 Project Repository

The project's configured GitHub remote is:

| Configuration | Value |
|---|---|
| Repository name | HealthData-Manager |
| GitHub owner | Boduku |
| Remote name | `origin` |
| Remote URL | `https://github.com/Boduku/HealthData-Manager.git` |
| Primary branch | `main` |

The repository URL can be opened through a web browser to inspect its contents and management settings.

### 8.3 Repository Content Management

The GitHub repository should contain approved and relevant project resources, including:

- Application source code.
- Django project configuration files that are safe to publish.
- Approved project documentation.
- `requirements.txt` and other dependency-management files.
- `.gitignore`.
- Django database migration files when created.
- Automated tests and supporting development resources.

Files containing credentials, confidential patient information, private keys, local environment configuration or unauthorised production data must not be published.

### 8.4 Repository Access and Permissions

Access to the GitHub repository should be restricted according to the project's development and collaboration requirements.

Repository administrators should manage access carefully and grant collaborators only the permissions necessary for their responsibilities.

The repository's current visibility setting and collaborator permissions must be verified directly through GitHub before they are documented as confirmed configurations.

### 8.5 Repository Issues and Project Tracking

GitHub Issues may be used to record and track:

- Identified software defects.
- Development tasks.
- Documentation corrections.
- Feature requests.
- Technical questions.
- Proposed improvements.

Issues should include clear descriptions and sufficient information to support investigation and resolution.

These capabilities may be adopted as project development progresses; their current use has not been established.

### 8.6 Pull Requests and Code Review

Pull Requests provide a controlled method for proposing changes from one branch into another.

Where feature branches or multiple contributors are used, Pull Requests may support:

- Review of proposed code changes.
- Discussion of implementation decisions.
- Verification of automated tests.
- Identification of defects.
- Approval before merging changes into the primary branch.

Pull Requests are a recommended future collaboration procedure and are not a confirmed part of the current single-branch workflow.

### 8.7 Repository Maintenance

The repository should be maintained through regular reviews of:

- Source-code organisation.
- Documentation accuracy.
- Dependency files.
- Unnecessary or obsolete files.
- Access permissions.
- Sensitive information exposure.
- Commit and branch history.

Repository maintenance should preserve the integrity, security and traceability of project development activities.


## 9. Remote Repository Synchronisation

### 9.1 Introduction

Remote repository synchronisation ensures that the local HealthData_Manager development environment and the GitHub repository maintain consistent versions of project files and commit history.

Git provides commands for retrieving remote changes and publishing locally committed changes.

### 9.2 Remote Repository Configuration

The local repository uses `origin` as its remote name.

The remote configuration can be inspected using:

`git remote -v`

The expected remote URL is:

`https://github.com/Boduku/HealthData-Manager.git`

### 9.3 Retrieving Remote Changes

The following command retrieves updates from the remote repository without automatically integrating them into the current branch:

`git fetch origin`

To inspect the relationship between local and remote branches:

`git branch -vv`

Remote changes should be reviewed before integration.

### 9.4 Integrating Remote Changes

Where the local working tree is clean and the local branch can be updated through a fast-forward, the following command may be used:

`git pull --ff-only`

This command retrieves and integrates remote changes without creating a merge commit.

If Git reports that the branches have diverged or the operation cannot be completed as a fast-forward, stop and investigate the repository history before attempting further synchronisation.

### 9.5 Publishing Local Changes

Committed local changes can be published to GitHub using:

`git push`

For a new branch that has not yet been linked to a remote tracking branch, use:

`git push -u origin <branch-name>`

Only reviewed and intentionally committed changes should be published.

### 9.6 Synchronisation Verification

After synchronisation, inspect the repository using:

`git status`

To inspect recent commits, use:

`git log --oneline -5`

Where applicable, verify that the local branch is up to date with its remote tracking branch.

### 9.7 Synchronisation Failure Handling

If synchronisation fails:

- Read the complete Git error message.
- Check the current branch using `git branch --show-current`.
- Inspect repository status using `git status`.
- Verify the remote configuration using `git remote -v`.
- Check whether local and remote branches have diverged.
- Investigate authentication or network connectivity problems where indicated.
- Preserve existing local work before attempting corrective operations.

Do not use force-push, destructive reset commands or deletion of local changes as routine solutions to synchronisation problems.

### 9.8 Remote Synchronisation Principles

The following principles apply:

- Maintain the correct remote repository configuration.
- Retrieve and review remote changes before integration.
- Protect uncommitted local work.
- Publish only reviewed and committed changes.
- Investigate synchronisation failures before taking corrective action.
- Preserve the integrity of local and remote commit history.


## 10. Collaboration and Code Review

### 10.1 Introduction

Collaboration and code review provide structured methods for managing contributions from multiple developers.

Although the current development workflow is centred on a single developer, HealthData_Manager should support controlled collaboration as the project expands.

### 10.2 Developer Responsibilities

Where additional developers participate, responsibilities should be clearly defined.

Contributors should:

- Work within their assigned development responsibilities.
- Follow the project's coding and documentation conventions.
- Use appropriate branches for development activities.
- Test changes before submitting them.
- Avoid committing credentials or confidential information.
- Provide clear descriptions of proposed changes.

### 10.3 Code Review Procedures

Code review involves examining proposed changes before they are integrated into the main branch.

Reviews should assess:

- Correctness of the implementation.
- Consistency with the approved system architecture.
- Code readability and maintainability.
- Security and access-control implications.
- Organisation-level data isolation.
- Database and migration implications.
- Test coverage and relevant test results.
- Documentation updates where necessary.

### 10.4 Pull Request Review

When collaboration through feature branches is adopted, contributors may submit Pull Requests on GitHub.

A Pull Request should include:

- A meaningful title.
- A description of the proposed changes.
- The reason for the changes.
- Relevant testing information.
- Related issue references where applicable.
- Any important database, security or architectural implications.

Changes should be reviewed before they are merged into `main`.

### 10.5 Review and Approval Responsibilities

Reviewers should have sufficient technical knowledge and repository permissions to assess the proposed changes.

Changes affecting authentication, authorisation, patient information, organisation isolation, database structure or sensitive data handling should receive particular attention.

Approval of a Pull Request should not replace required functional testing, security assessment or formal project acceptance.

### 10.6 Collaboration Safeguards

The following safeguards should guide collaborative development:

- Grant repository access according to assigned responsibilities.
- Avoid sharing user credentials or personal access tokens.
- Do not commit confidential patient records or production data.
- Resolve review comments before merging.
- Preserve a clear history of changes.
- Document significant technical decisions.
- Avoid merging untested or unauthorised changes.

These procedures describe the recommended future collaboration approach. Multiple-developer collaboration and Pull Request enforcement have not been confirmed as currently implemented.


## 11. Sensitive File and Credential Protection

### 11.1 Introduction

HealthData_Manager requires strict protection of sensitive files and confidential information throughout development and version control.

Git and GitHub must not be used to publish passwords, database credentials, private keys, patient records or other information that could compromise system security or individual privacy.

### 11.2 Environment Configuration Files

The project's `.env` file contains local environment configuration and sensitive database connection information.

The file must remain outside version control.

The existing `.gitignore` configuration includes:

`.env`

The exclusion can be verified using:

`git check-ignore -v .env`

The `.env` file must never be added to a Git commit or published to GitHub.

### 11.3 Virtual Environment Protection

The Python virtual environment contains locally installed packages and environment-specific files.

The project's `.gitignore` configuration excludes:

`.venv/`

The virtual environment should be recreated using the documented dependency requirements rather than committed to the repository.

### 11.4 Protection of Credentials and Secrets

The following information must never be committed to Git:

- Database passwords.
- Django secret keys.
- API keys and access tokens.
- GitHub personal access tokens.
- Private encryption or authentication keys.
- Production server credentials.
- Other confidential authentication information.

Secrets should be stored using appropriate protected configuration or secret-management mechanisms.

Credentials must not be embedded in source code, commit messages, documentation examples or remote repository URLs.

### 11.5 Patient and Healthcare Information

HealthData_Manager is designed to manage healthcare information, including potentially identifiable patient-level records.

The following information must not be committed to GitHub:

- Patient names and contact details.
- Patient identification numbers.
- Medical histories and clinical records.
- Confidential facility or organisational records.
- Unauthorised health-data exports.
- Production database backups containing identifiable information.

Development and testing should use synthetic or appropriately de-identified data, subject to applicable approval and safeguards.

### 11.6 Database Backups and Exported Files

Database backups and exported files may contain sensitive organisational or patient information.

They must be stored in appropriately protected locations and excluded from version control unless a specific, documented and authorised reason permits otherwise.

Production backups must never be published as ordinary project repository files.

### 11.7 Git Ignore Limitations

The `.gitignore` file prevents matching untracked files from being included in ordinary Git staging operations.

However, `.gitignore` does not automatically remove files that have already been committed or are already tracked.

Therefore, sensitive files must be checked before staging and committing changes.

The current `.gitignore` configuration should be reviewed as new applications, storage locations and development tools are introduced.

### 11.8 Accidental Exposure of Sensitive Information

If a credential or confidential file is accidentally committed or published:

- Stop further publication of the affected information.
- Identify the exposed credential or information.
- Revoke or rotate exposed credentials immediately.
- Assess possible access or disclosure.
- Follow the applicable incident-response and notification procedures.
- Arrange appropriate repository-history remediation where necessary.
- Document the incident and corrective actions.

Deleting an exposed file in a later commit does not remove its earlier versions from Git history.

### 11.9 Sensitive Information Protection Principles

The following principles apply throughout project development:

- Never commit `.env` or other secret-bearing files.
- Keep `.venv/` outside version control.
- Never publish identifiable patient information or confidential healthcare records.
- Protect database backups and exported data.
- Review staged changes before committing.
- Use synthetic or appropriately de-identified development data.
- Revoke exposed credentials immediately.
- Maintain appropriate access restrictions on the GitHub repository.


## 12. Conflict Resolution and Recovery

### 12.1 Introduction

Git conflicts may occur when different changes affect the same files or when local and remote repository histories cannot be integrated automatically.

Conflict resolution and recovery procedures must protect existing project files, preserve important changes and maintain repository integrity.

### 12.2 Identifying Repository Conflicts

When Git reports a conflict or an unsuccessful operation, inspect the repository status using:

`git status`

This command identifies files with unresolved conflicts and indicates the current repository operation.

Read the complete Git error message before attempting corrective actions.

### 12.3 Understanding Merge Conflicts

A merge conflict occurs when Git cannot automatically reconcile competing changes.

Conflicted files may contain markers such as:

`<<<<<<< HEAD`

`=======`

`>>>>>>> branch-name`

These markers identify competing sections that require review.

The developer must examine the changes, determine the intended final content and remove the conflict markers after resolving the conflict.

### 12.4 Resolving Conflicts

The recommended conflict-resolution procedure is:

1. Inspect the affected files.
2. Identify the conflicting changes.
3. Understand the purpose of each change.
4. Determine the correct combined result.
5. Edit the affected files to resolve the conflict.
6. Remove all conflict markers.
7. Review the corrected files.
8. Run relevant tests and validation checks.
9. Stage the resolved files.
10. Complete the pending Git operation where appropriate.

Do not automatically accept one version of a conflicted file without reviewing the consequences.

### 12.5 Protecting Uncommitted Changes

Before switching branches, merging changes or attempting recovery, inspect the working tree:

`git status`

Uncommitted changes should be committed or safely preserved before performing operations that may affect them.

Git stash may be used to temporarily preserve working changes:

`git stash push -m "Temporary work preservation"`

To inspect available stashes:

`git stash list`

To restore the most recent stash while retaining it in the stash list:

`git stash apply`

Stashed changes must be reviewed and tested after restoration.

### 12.6 Recovering Previous Versions

Git commit history provides a record of previously committed project states.

Recent commits can be inspected using:

`git log --oneline`

A particular commit can be examined using:

`git show <commit-id>`

Where an existing commit needs to be safely reversed, Git revert may be used:

`git revert <commit-id>`

This creates a new commit that reverses the changes introduced by the specified commit, preserving the existing commit history.

### 12.7 Destructive Recovery Operations

Commands such as the following can permanently discard local changes or remove untracked files:

`git reset --hard`

`git clean -fd`

These commands must not be used as routine troubleshooting procedures.

Before considering a destructive operation, confirm the exact files affected and create an appropriate backup or recovery copy.

Execution requires deliberate review and approval.

### 12.8 Recovery and Conflict Management Principles

The following principles apply:

- Inspect repository status before attempting recovery.
- Read and understand Git error messages.
- Preserve uncommitted work.
- Review conflicting changes before resolving them.
- Test files after conflict resolution.
- Prefer history-preserving recovery methods where appropriate.
- Avoid destructive reset and cleanup commands without explicit approval.
- Never use force-push as a routine conflict-resolution method.
- Maintain backups of important project resources.


## 13. Version Control Verification Checklist

### 13.1 Purpose

This checklist provides a structured method for verifying the Git and GitHub configuration and assessing whether recommended version-control practices are being followed.

It distinguishes between configurations already verified and procedures that must be implemented or assessed as development progresses.

### 13.2 Verified Development Environment

The following configurations have been verified:

| No. | Verification Item | Verified Status |
|---:|---|---|
| 1 | Git is installed and accessible through PowerShell. | Verified |
| 2 | Git version is `2.56.0.windows.4`. | Verified |
| 3 | Git user identity is configured. | Verified |
| 4 | Git repository is initialised. | Verified |
| 5 | Primary branch is named `main`. | Verified |
| 6 | Remote repository is configured as `origin`. | Verified |
| 7 | GitHub remote URL is correctly configured. | Verified |
| 8 | Initial project infrastructure commit exists. | Verified |
| 9 | `.env` is excluded through `.gitignore`. | Verified |
| 10 | `.venv/` is excluded through `.gitignore`. | Verified |
| 11 | GitHub synchronisation has been tested successfully. | Verified |

### 13.3 Version Control Practices

The following practices must be observed throughout development:

- [ ] Check repository status before making changes.
- [ ] Review local and remote changes before synchronisation.
- [ ] Use meaningful branch names where additional branches are required.
- [ ] Follow the project commit message convention.
- [ ] Review modified and untracked files before staging.
- [ ] Stage only intended files.
- [ ] Inspect staged changes before committing.
- [ ] Run relevant tests and validation checks.
- [ ] Push only reviewed and committed changes.
- [ ] Verify repository status after synchronisation.
- [ ] Protect credentials and confidential information.
- [ ] Preserve important work before recovery operations.

### 13.4 Repository Security Verification

The following security controls should be reviewed regularly:

- [ ] Confirm `.env` remains excluded from Git.
- [ ] Confirm `.venv/` remains excluded from Git.
- [ ] Check that credentials and private keys are not committed.
- [ ] Confirm patient-level information is not published.
- [ ] Protect database backups and confidential exports.
- [ ] Review repository visibility and collaborator permissions.
- [ ] Review newly introduced files against `.gitignore` requirements.
- [ ] Investigate any accidental exposure of sensitive information.

### 13.5 Future Workflow and Collaboration Controls

The following controls are recommended for implementation or assessment as the project develops:

- Feature-branch workflow where appropriate.
- Pull Request review for collaborative development.
- Appropriate GitHub repository access restrictions.
- Branch protection where justified by project collaboration requirements.
- Automated testing before important changes are integrated.
- Release tagging for approved project milestones.
- Periodic review of repository security and dependency management.

These items are recommendations and must not be treated as currently implemented without verification.

### 13.6 Verification Principles

Verification results must reflect actual evidence from the local development environment and GitHub repository.

A control should only be marked as verified when its configuration or successful operation has been demonstrated.

The checklist should be updated as the project evolves and additional version-control controls are introduced.


## 14. Conclusion

This document establishes the Git and GitHub version-control procedures for HealthData_Manager.

It describes the configured Git environment, repository structure, branch management strategy, commit message conventions, daily development workflow, remote repository synchronisation, collaboration practices, sensitive information protection, and conflict recovery procedures.

The existing Git configuration, local repository, GitHub remote connection, initial project commit, and exclusion of sensitive local resources have been verified.

The procedures and recommendations documented in this guide will support controlled source-code management, traceability of development changes, repository security, and reliable collaboration as the project progresses.

The guide should be reviewed and updated when significant changes are made to the project's development workflow or repository management arrangements.
