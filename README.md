# AI Innovation Tracking & Automated Follow-up Management System

> **Documentation status:** Planning / documentation phase  
> **Application status:** Not yet verified as implemented or running

## 1. Project Overview

The AI Innovation Tracking & Automated Follow-up Management System is intended to manage employee innovation submissions from initial submission through review, assignment, progress tracking, completion verification, and reporting.

The system is also intended to automate follow-up notifications and overdue escalation so that responsible employees and managers can track outstanding work.

This README describes the approved project direction. Features marked as planned must not be considered implemented until they have been developed and tested.

## 2. Project Objectives

- Provide a central place for employees to submit innovation ideas.
- Support review and decision-making by the appropriate roles.
- Track assignments, deadlines, progress, and completion evidence.
- Manage deadline-extension requests.
- Automate configurable reminders and overdue escalation.
- Provide role-appropriate dashboards and reports.
- Maintain notification and workflow history.

## 3. Key Features

The following capabilities are in the project scope. Their implementation status must be updated after development and testing.

| Feature | Status |
|---|---|
| User authentication | Planned |
| Role-based access control | Planned |
| Innovation submission | Planned |
| Tower Lead review | Planned |
| Innovation Manager override | Planned |
| Employee or team assignment | Planned |
| Progress updates | Planned |
| Deadline-extension requests | Planned |
| Completion evidence and final review | Planned |
| WhatsApp, email, and phone-call notifications | Planned |
| Notification retry and fallback | Planned |
| Overdue escalation | Planned |
| Dashboards and reports | Planned |

## 4. Approved User Roles

The system has six approved roles:

1. **Super Admin**
2. **Innovation Manager**
3. **Tower Lead**
4. **Employee**
5. **Project Manager**
6. **Management**

A user may hold multiple approved roles simultaneously. Do not add a seventh system role. A designated Team Lead is a team-assignment responsibility, not an additional system role.

Detailed permissions must follow the approved Business Decision & Assumptions Register.

## 5. Technology Stack

| Layer | Selected technology |
|---|---|
| Frontend | React JS |
| UI framework | Bootstrap |
| Backend language | C# |
| Backend framework | ASP.NET Core Web API |
| Database | Microsoft SQL Server |
| ORM | Entity Framework Core |
| Authentication | JWT |
| Authorization | Role-Based Access Control (RBAC) |
| API style | REST API |

Planned integrations and supporting technologies:

- **WhatsApp:** Meta WhatsApp Business Cloud API directly.
- **Email:** Configurable email provider.
- **Telephony:** Configurable telephony provider.
- **AI:** Architecture intended to support a configurable AI provider. Exact provider and runtime AI features remain unresolved.
- **Background processing:** Scheduled/background jobs and reliable notification processing, with the final implementation approach to be documented and validated.
- **Version control:** Git and GitHub.
- **Containerization:** Docker where required by the approved deployment design.

The selected backend stack is ASP.NET Core and Entity Framework Core. Do not replace it with Python FastAPI or SQLAlchemy.

## 6. High-Level System Architecture

The planned solution has three main application layers:

1. **React frontend:** Provides the user interface and sends requests to the backend API.
2. **ASP.NET Core Web API:** Handles authentication, authorization, business rules, workflow operations, and integration with supporting services.
3. **SQL Server database:** Stores application data and workflow records through Entity Framework Core.

Notification providers and background processing are supporting components. Their detailed design and configuration must be documented before implementation.

## 7. Proposed Project Folder Structure

The following is a **proposed structure only**. It is not a statement that these folders or source files already exist.

```text
AI-Innovation-Tracking-System/
├── frontend/
│   └── (React JS application - planned)
├── backend/
│   └── (ASP.NET Core Web API - planned)
├── database/
│   └── (database scripts and schema documentation)
├── docs/
│   └── (project documentation and diagrams)
├── tests/
│   └── (automated test projects - planned)
├── .gitignore
└── README.md
```

The final structure may be refined during implementation without changing approved business requirements.

## 8. Prerequisites

The development environment is expected to require:

- Windows or another supported development operating system.
- A supported .NET SDK compatible with the selected ASP.NET Core target framework.
- Visual Studio with the ASP.NET and web development workload, or another suitable .NET development environment.
- Microsoft SQL Server.
- SQL Server Management Studio (SSMS), if preferred for database administration.
- Node.js and npm for React development.
- Git.
- A modern web browser.

Exact supported versions must be selected and recorded during environment setup. Do not assume a particular SDK or database version from this README.

## 9. Installation Instructions

**These are setup placeholders, not verified project-specific commands.** The exact commands must be updated after the frontend and backend source projects have been created.

1. Obtain or clone the project source repository.
2. Install the prerequisites listed above.
3. Configure the SQL Server connection using the application's secure configuration method.
4. Restore backend dependencies.
5. Apply the approved Entity Framework Core database migrations when they exist.
6. Install frontend dependencies.
7. Configure required environment variables.
8. Start the backend and frontend using the final project-specific instructions.

Do not run commands against a project folder until that folder and its project files have actually been created.

## 10. Backend Run Instructions

The backend is planned as a C# ASP.NET Core Web API.

After the backend project is created, its exact project path, target framework, configuration requirements, and run command must be added here.

Typical .NET commands may include:

```bash
dotnet restore
dotnet build
dotnet run
```

These commands are general examples only. Run them from the actual backend project directory and follow the final project configuration.

## 11. Swagger Access Instructions

Swagger/OpenAPI is intended to document and test the backend REST API.

The actual Swagger URL depends on the backend launch configuration and environment. It must be recorded after the API is created and successfully started.

Do not assume a localhost port or claim Swagger is available until it has been verified in a running application.

## 12. SQL Server Database Configuration

The application is planned to use Microsoft SQL Server with Entity Framework Core.

Database setup must document:

- The approved database name.
- The SQL Server instance and authentication method.
- The connection-string configuration key.
- Entity Framework Core provider and migration process.
- Database creation and update instructions.
- Seed data, if approved and implemented.
- Backup and recovery procedures.

Never commit real passwords, access tokens, API keys, or production connection strings to source control. Use local secret storage or environment-based configuration for sensitive values.

## 13. Frontend Run Instructions

The frontend is planned as a React JS application using Bootstrap.

After the frontend project is created, add its actual folder path, package manager, scripts, environment variables, and run command here.

Typical npm commands may include:

```bash
npm install
npm run dev
```

These are general examples only. Use the scripts defined in the actual `package.json`.

## 14. Environment Configuration and Secrets

Environment-specific settings must be kept separate from source code.

Potential configuration items include:

- SQL Server connection settings.
- JWT signing configuration and token settings.
- Frontend API base URL.
- Email provider settings.
- Meta WhatsApp Business Cloud API settings.
- Telephony provider settings.
- Background job settings.
- AI provider settings, if an AI runtime feature is approved.

The exact configuration keys and required values must be documented when implementation decisions are finalized.

Do not place secrets in README files, source code, screenshots, logs, or committed configuration files. Use appropriate secret-management mechanisms and restrict access.

## 15. Testing Instructions

Testing is planned at multiple levels:

- Unit testing of backend business logic.
- API testing, including authentication and authorization.
- Database and persistence testing.
- Frontend component and interaction testing.
- Integration testing across frontend, API, and database.
- Workflow testing for submission, review, assignment, progress, extension, and completion.
- Notification scheduling, retry, fallback, and escalation testing.
- Role-permission and security testing.

The final test commands, test projects, test data, and results must be added after they exist and have been executed.

## 16. Security Considerations

The implementation must follow the approved security decisions and requirements, including:

- JWT-based authentication.
- Role-based authorization using the six approved roles.
- Strong password rules.
- Account lockout after repeated failed login attempts.
- Expiring JWT access tokens.
- Refresh-token support.
- Password-expiration rules.
- Server-side authorization checks for protected operations.
- Secure handling of provider credentials and personal data.
- Appropriate audit and notification logs.

Exact thresholds, token lifetimes, and other unresolved security settings must remain open until approved. Do not invent default values.

## 17. Documentation Index

The original project PDF defines the required documentation and diagrams. The business-decision register is stored at [`docs/01_Requirements/business_decision_and_assumptions_register.md`](docs/01_Requirements/business_decision_and_assumptions_register.md). It records BQ-01 to BQ-46 and distinguishes confirmed rules from unresolved details. Its formal approval checklist remains open.

### Current documentation

- [Business requirements](docs/01_Requirements/business_requirements.md)
- [Functional requirements](docs/01_Requirements/functional_requirements.md)
- [Non-functional requirements](docs/01_Requirements/non_functional_requirements.md)
- [Roles and permissions](docs/01_Requirements/user_roles_and_permissions.md)
- [Business rules](docs/01_Requirements/business_rules.md)
- [System architecture](docs/02_Architecture/system_architecture.md)
- [High-level design](docs/02_Architecture/high_level_design.md)
- [Low-level design](docs/02_Architecture/low_level_design.md)
- [Technology stack](docs/02_Architecture/technology_stack.md)
- [Database design](docs/03_Database/database_design.md)
- [Database relationships](docs/03_Database/database_relationships.md)
- [Innovation workflow](docs/04_Workflows/innovation_workflow.md)
- [Approval workflow](docs/04_Workflows/approval_workflow.md)
- [Notification workflow](docs/04_Workflows/notification_workflow.md)
- [Escalation workflow](docs/04_Workflows/escalation_workflow.md)
- [API specification](docs/05_API/api_specification.md)
- [API endpoints](docs/05_API/api_endpoints.md)
- [Screen design](docs/06_UI_UX/screen_design.md)
- [Navigation flow](docs/06_UI_UX/navigation_flow.md)
- [Test plan](docs/07_Testing/test_plan.md)
- [Test cases](docs/07_Testing/test_cases.md)
- [Deployment architecture](docs/08_Deployment/deployment_architecture.md)
- [Deployment guide](docs/08_Deployment/deployment_guide.md)
- [Security architecture](docs/02_Architecture/security_architecture.md)
- [Assignment workflow](docs/04_Workflows/assignment_workflow.md)
- [API request/response contracts](docs/05_API/api_request_response.md)
- [UI components](docs/06_UI_UX/ui_components.md)
- [Open questions and assumptions](docs/01_Requirements/open_questions_and_assumptions.md)
- [SQL Server schema draft](docs/03_Database/database_schema.sql)
- [Mermaid diagrams](../diagrams/)
- [Project review](docs/PROJECT_REVIEW.md)
- [Final documentation review report](docs/FINAL_REVIEW_REPORT.md)

These are planning documents. A draft SQL Server schema and 13 Mermaid diagram source files are now present under `docs/03_Database/` and `diagrams/`. They still require SQL Server execution/migration validation and Mermaid rendering. Application source code is not yet present or verified.

It should link to the available documents covering:

- Business and functional requirements.
- Business rules and role permissions.
- Architecture and technology stack.
- Database design, schema, and relationships.
- Submission, approval, assignment, and completion workflows.
- Notification and escalation workflows.
- API specifications.
- UI/UX specifications.
- Security.
- Testing.
- Deployment and operations.
- Open questions and assumptions.
- Architecture, database, and workflow diagrams.

Only add links to files that actually exist in the delivered documentation package.

## 18. Development Status

| Area | Status |
|---|---|
| Original project requirements | Provided for analysis |
| Business Decision & Assumptions Register | 46 decisions recorded; formal document approval pending |
| Selected technology stack | Confirmed |
| Documentation completion | Core Markdown, SQL schema draft and 13 Mermaid diagram files present; technical validation and formal approval pending |
| Backend implementation | Not verified / planned |
| Frontend implementation | Not verified / planned |
| Database implementation | Not verified / planned |
| Swagger verification | Not verified |
| Notification integrations | Not verified / planned |
| End-to-end testing | Not verified |
| Deployment | Not verified / planned |

Update this table only when the corresponding work has actually been completed and verified.

## 19. Source of Truth and Change Control

Use the original 28-page project requirement PDF as the primary source for the business scenario, required capabilities, documentation deliverables, and five-phase roadmap. Use the business-decision register in `docs/01_Requirements/` for the 46 clarified BQ decisions, while retaining its draft/formal-review status until the project owner completes the approval checklist.

Where the PDF's recommended technology table conflicts with the project owner's selected implementation stack, use the confirmed project stack in Section 5: React JS, Bootstrap, C# / ASP.NET Core Web API, SQL Server, Entity Framework Core, JWT, RBAC, and REST APIs. Do not introduce Python FastAPI, SQLAlchemy, Celery, or Redis as if approved.

Do not silently convert proposed examples into binding requirements. Keep provider defaults, retry thresholds, schedule configuration ownership, security thresholds, AI use cases, and other unresolved items open until explicitly decided. Record material changes in Git with a clear commit message and update affected documents together.

## 20. Open Questions and Assumptions

The following items must remain unresolved until an authorized project decision is recorded:

- Which approved role receives administrator alerts for the relevant notification scenarios.
- Default maximum resubmission attempts.
- Default WhatsApp retry count and retry interval.
- Default progress update interval.
- Default system time zone.
- Exact JWT expiry, refresh-token, account-lockout, and password-expiration settings.
- Completion-rate denominator treatment for rejected, withdrawn, and resubmitted records.
- AI provider, credentials, and exact runtime AI features.
- Self-approval and permission-conflict handling for users with multiple roles.
- Any other open items recorded in the approved Business Decision & Assumptions Register.

Do not treat technical suggestions or placeholder values as approved business decisions.

---

**Project note:** This README is a planning and navigation document. It does not certify that the application has been implemented, tested, deployed, or integrated with external providers.