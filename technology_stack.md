# Technology Stack

**Project:** AI Innovation Tracking & Automated Follow-up Management System  
**Document:** `technology_stack.md`  
**Stage:** Stage 2 – Software Architecture Design  
**Version:** 1.0 (Corrected Draft)  
**Status:** Confirmed technology choices recorded; background-processing implementation and external providers remain pending.  
**Primary references:** Project PDF §5, §8, §11, §13, §17, §21 and the user's confirmed technology decisions.

---

## 1. Purpose

This document records the selected technologies for the application. The selected stack below is confirmed and must be used consistently in the architecture, database, workflow and API documents. The original PDF's technology list is a recommendation; the confirmed user selection takes priority where it differs.

## 2. Confirmed Technology Stack

| Layer / Concern | Selected technology | Status | Responsibility |
|---|---|---|---|
| Frontend | React JS | **CONFIRMED** | Builds the browser-based user interface. |
| UI framework | Bootstrap | **CONFIRMED** | Provides responsive layout and common UI components. |
| Backend | ASP.NET Core Web API | **CONFIRMED** | Exposes REST endpoints and hosts application services. |
| Backend language | C# | **CONFIRMED** | Implements backend application and business logic. |
| Database | Microsoft SQL Server | **CONFIRMED** | Stores users, towers, innovations, assignments, updates, approvals, notifications, escalations and audit records. |
| ORM | Entity Framework Core | **CONFIRMED** | Maps C# application entities to SQL Server data and manages database access. |
| Authentication | JWT | **CONFIRMED** | Supports authenticated API requests using signed tokens. Token lifetime, refresh and revocation details require security design. |
| API style | REST API | **CONFIRMED** | Defines resource-oriented HTTP endpoints and JSON request/response contracts. |

## 3. Application Architecture Fit

The application will use a simple layered, modular architecture rather than a microservices architecture.

| Layer | Main responsibility | Technology / approach |
|---|---|---|
| Presentation | Role-based screens, forms, dashboards and reports | React JS + Bootstrap |
| API | HTTP endpoints, authentication and request validation | ASP.NET Core Web API + JWT |
| Application / business | Submission, approval, assignment, deadline, progress, notification and reporting rules | C# application services and modules |
| Data access | Queries, transactions and entity mapping | Entity Framework Core |
| Data storage | Relational records and history | Microsoft SQL Server |

The API is the controlled entry point to backend functionality. The frontend must not connect directly to SQL Server. Authorization must be enforced by the backend, not only by hiding frontend controls.

## 4. Background Processing and Scheduled Follow-up

The PDF requires scheduled reminders, overdue monitoring, escalation, retry handling, notification logs and operation independent of an employee being logged in (§5.2–§5.4). Those are confirmed system capabilities. The specific .NET background-processing product is **not yet selected**.

ASP.NET Core-compatible options to assess:

| Option | Suitable use | Status / decision |
|---|---|---|
| .NET `BackgroundService` / hosted worker | A worker process for scheduled polling and due jobs; suitable for a simple initial design. | **PROPOSED**; assess hosting, persistence and recovery needs. |
| A persistent database-backed job scheduler | Durable scheduling, retries and visibility of job state. | **PROPOSED**; compare operational complexity and licensing before selection. |
| A separate message broker / queue | Useful if measured workload or reliability needs justify decoupled dispatch. | **PENDING**; not mandatory and no product is selected. |

The implementation must not rely only on an in-memory timer for long-term schedules. SQL Server remains the system of record for business data and planned notification state. Jobs must be safe to retry and must prevent duplicate notifications. The final scheduler/worker arrangement, hosting model, retry policy and any queue product require a technical decision.

## 5. External Notification Integrations

| Channel | Business requirement | Provider / implementation |
|---|---|---|
| WhatsApp | **CONFIRMED** channel | **PENDING** provider and account selection. |
| Email | **CONFIRMED** channel | **PENDING** email service and delivery configuration. |
| Automated phone call | **CONFIRMED** channel | **PENDING** telephony provider and call workflow. |

The PDF names example integration approaches, but this document does not select a provider. Provider callbacks, consent/contact requirements, message templates, delivery receipts and retry limits need confirmation and design.

## 6. AI-Assisted Development and Runtime AI

The PDF describes Claude, Claude Code and ChatGPT as AI-assisted software engineering tools. This is a development methodology, not a requirement to embed an AI service in the running application. Any runtime AI feature is outside the confirmed scope unless separately approved. Confidential company information, employee records, credentials, API keys and sensitive business documents must not be sent to external AI tools without explicit organisational authorisation (PDF §21, Rule 8).

## 7. Technologies Not Selected

Alternative backend and infrastructure products from the original recommendation are not part of the confirmed stack and must not appear as implementation dependencies. A separate queue product is not assumed to be required. Docker, Git/GitHub and hosting choices may be considered in later deployment documentation, but no extra infrastructure is made mandatory by this document.

## 8. Version and Compatibility Decisions

Exact versions of React, Bootstrap, .NET, Entity Framework Core, SQL Server and JWT libraries must be selected together during technical setup. Use supported versions with compatible lifecycle dates. Record the chosen versions in the later deployment / environment documentation. No version numbers are assumed here.

## 9. Cross-Document Rules

- `system_architecture.md`, `high_level_design.md` and `low_level_design.md` must use the same confirmed stack.
- `database_design.md` and `database_relationships.md` must describe SQL Server relational structures suitable for Entity Framework Core.
- `api_specification.md` must describe REST APIs secured using JWT and role-based authorization.
- The four workflow documents must describe required business behavior without assuming a specific notification provider or job scheduler.
- Unresolved role permissions and business rules remain **PENDING** even though the technology stack is confirmed.

## 10. Pending Technical Decisions

| ID | Decision | Why it is pending |
|---|---|---|
| TS-P01 | Background worker and scheduler approach | Must support durable scheduled jobs, independent operation, retries and recovery. |
| TS-P02 | Whether a separate queue is needed | Depends on expected workload and operational requirements; not assumed mandatory. |
| TS-P03 | WhatsApp provider | The PDF specifies the channel, not the selected provider/account. |
| TS-P04 | Email provider | The PDF specifies the channel, not the selected provider/account. |
| TS-P05 | Telephony provider | The PDF specifies automated phone calls, not the selected provider/account. |
| TS-P06 | Hosting and deployment environment | To be addressed in deployment architecture. |
| TS-P07 | Exact supported framework and database versions | To be selected as a compatible set during environment planning. |

## 11. Review Checklist

- [x] React JS and Bootstrap are confirmed.
- [x] ASP.NET Core Web API and C# are confirmed.
- [x] Microsoft SQL Server and Entity Framework Core are confirmed.
- [x] JWT and REST API are confirmed.
- [x] No unselected language-specific backend or ORM dependency is selected.
- [x] Background processing is treated as a required capability, with implementation choice pending.
- [x] WhatsApp, Email and automated Phone Calls remain required channels; providers are pending.
- [x] Runtime AI is not assumed to be an application feature.
