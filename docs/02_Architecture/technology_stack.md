# Technology Stack and Rationale

## 1. Confirmed implementation stack
| Layer | Technology | Rationale / responsibility |
|---|---|---|
| Frontend | React JS | Component-based browser application |
| UI framework | Bootstrap | Responsive UI components and layout |
| Backend | C# / ASP.NET Core Web API | REST API and server-side business rules |
| Database | Microsoft SQL Server | Relational persistence |
| ORM | Entity Framework Core | .NET data access and migrations |
| Authentication | JWT | Token-based API authentication |
| Authorization | RBAC | Role and permission enforcement |
| API style | REST | HTTP resource/command interface |
| Source control | Git / GitHub | Versioning and collaboration |

## 2. External providers
- WhatsApp: Meta WhatsApp Business Cloud API directly (BQ-44).
- Email: provider configurable (BQ-45); vendor not selected.
- Telephony: provider configurable (BQ-45); vendor not selected.
- AI: configurable provider architecture (BQ-46); provider and runtime use cases not approved.

## 3. PDF recommendation conflict
The PDF's sample technology table lists Python FastAPI, SQLAlchemy, Celery and Redis. The project owner has selected ASP.NET Core and Entity Framework Core. The owner-selected stack is the project implementation baseline. Do not add the PDF's alternative stack as though it were approved.

## 4. Background processing
The PDF requires scheduled/background processing and describes queues, retries and notification logs. It does not mandate a specific scheduler, message broker or product. Select a durable .NET-compatible option after comparing operational complexity, persistence, retry behavior, observability and hosting constraints. Redis/Celery are not approved requirements.

## 5. Version and environment decisions still open
Confirm .NET SDK/target framework, Node.js version, SQL Server edition/version, supported browsers, development/staging/production environments, deployment provider, CI/CD and secret storage. Do not infer these from this document.

## 6. Development principles
Use supported versions, dependency updates, reproducible setup, environment-specific configuration, automated tests, secure secret handling and documented migration procedures.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
