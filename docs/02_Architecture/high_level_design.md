# High-Level Design

## 1. Component overview
| Component | Responsibility | Main interactions |
|---|---|---|
| React web client | Screens, forms, dashboards | REST API |
| ASP.NET Core API | HTTP boundary, validation, auth | Application services |
| Authentication service | Login, token lifecycle | User/role store |
| Authorization service | Role and data-scope checks | API endpoints and services |
| Innovation service | Submission and lifecycle | SQL Server |
| Review service | Tower Lead decisions and override | Approval history |
| Assignment service | Employee/team assignment | Employee/team data |
| Progress service | Progress history and target dates | SQL Server |
| Completion service | Evidence and final Project Manager decision | Innovation and approval records |
| Notification orchestrator | Select channel and process outcomes | Provider adapters, logs |
| Scheduler/worker | Find due reminders/escalations | Notification orchestrator |
| Reporting service | Filtered metrics and dashboards | SQL Server |
| Integration adapters | WhatsApp/email/telephony | External providers |

## 2. Key user journeys
### Employee
Sign in → create innovation → view permitted own records → respond to modification request → request withdrawal if needed → update progress when assigned → submit completion summary.

### Tower Lead
View submissions in permitted tower scope → inspect duplicate flag → approve/reject with reason/request modification → approve withdrawal → participate in assignment management within confirmed permissions.

### Innovation Manager
Monitor all towers → override Tower Lead decisions → change assignments → monitor progress → view reports → manage reminder/notification configurations.

### Project Manager
View assigned innovations → decide extension requests → review completion summary/evidence → approve completion or return with reason → view reports.

### Super Admin and Management
Super Admin manages accounts/roles and approved system administration. Management views dashboards and individual performance records read-only.

## 3. Domain boundaries
Separate identity/organisation, innovation lifecycle, assignment/progress, notification orchestration, reporting and integration concerns. These are logical modules; a single deployable ASP.NET Core application is acceptable initially. Microservices are not mandated.

## 4. Data ownership
SQL Server is the system of record for business workflow and notification history. External providers are delivery channels, not the authoritative store of innovation status. Provider callbacks update delivery records only after validation.

## 5. Design decisions still required
Choose .NET version, scheduler/worker implementation, attachment storage, email and telephony providers, hosting topology, API versioning, and numeric non-functional targets. These choices must be documented before production design approval.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
