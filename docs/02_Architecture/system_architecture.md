# System Architecture

## 1. Architectural style
Use a layered client-server architecture with a React presentation layer, ASP.NET Core REST API/application layer, SQL Server data layer and external integration/background-processing boundary. This aligns with the PDF's four layers while retaining the project owner's selected stack.

## 2. Logical layers
### Presentation
- React JS application using Bootstrap.
- Role-aware navigation and screens for Employee, Tower Lead, Innovation Manager, Project Manager, Super Admin and Management.
- UI visibility is not a security boundary; API authorization remains mandatory.

### Application/API
- ASP.NET Core Web API.
- Authentication and authorization.
- Innovation submission and lifecycle services.
- Review/approval and override services.
- Assignment and team responsibility services.
- Deadline, extension and progress services.
- Completion review service.
- Reporting service.
- Notification orchestration and configuration services.

### Data
- Microsoft SQL Server accessed through Entity Framework Core.
- Persist users/roles, towers, innovations, assignments, progress, approvals, extensions, notification rules/logs, escalation and audit history, attachments metadata.

### Integration/background
- Meta WhatsApp Business Cloud API.
- Configurable email provider.
- Configurable telephony provider.
- Background scheduler/worker for due reminders and escalation.
- Optional runtime AI provider adapter only after explicit approval.

## 3. Main request flow
React client → HTTPS REST API → authentication/authorization → application service → EF Core → SQL Server. Responses return through the API to React. External integrations are invoked through isolated adapters, not directly from UI components.

## 4. Background notification flow
Scheduler identifies due work → notification processor reloads current innovation/deadline/extension/assignment state → applies pre-send checks → records attempt → invokes selected channel adapter → records provider response → retries/fallback/escalates under configured rules. Processing must be independent of a logged-in browser session.

## 5. Cross-cutting concerns
- RBAC plus tower/record scope.
- Input validation and consistent error responses.
- Audit events for sensitive workflow transitions.
- Structured logging and health monitoring.
- Secrets management and data privacy.
- Idempotent scheduled processing and duplicate-send protection.

## 6. Deployment topology
The PDF asks for deployment architecture but does not specify a hosting vendor or topology. A production design should separate frontend hosting, ASP.NET API, background worker and SQL Server where operationally justified. Exact hosting, network boundaries, TLS termination, backup and scaling plan require approval.

## 7. Architecture constraints
Do not substitute Python FastAPI/SQLAlchemy for the selected ASP.NET Core/EF Core stack. Do not assume Redis, Celery or a specific scheduler product; select a .NET-compatible durable processing approach during detailed design.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
