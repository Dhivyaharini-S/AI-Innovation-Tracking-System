# Project Review and Documentation Baseline

**Project:** AI Innovation Tracking & Automated Follow-up Management System  
**Review date:** 2026-12-12  
**Sources reviewed:** Original 28-page project requirement PDF; project README; Business Decision & Assumptions Register (BQ-01 to BQ-46).  
**Repository:** `Dhivyaharini-S/AI-Innovation-Tracking-System`, branch `main`.

## 1. Repository inspection

At the initial inspection, the repository contained only `.gitignore` and a starter README. The documentation pass has since added the core Markdown planning set under `docs/`. The repository still has no verified frontend application, ASP.NET Core API, SQL schema/migrations, completed diagram package, executed tests or deployment configuration. This is a documentation review, not a source-code or running-application review.

## 2. Actions in this commit

- Expanded the root README with the project scope, selected stack, setup cautions, status tracking, source-of-truth rules, and a link to the decision register.
- Added the full BQ-01 to BQ-46 register under `docs/01_Requirements/`.
- Added requirements, architecture, database-design, workflow, API, UI/UX, testing and deployment Markdown documents under the eight PDF folder categories.
- Added a repository documentation index to the README.
- Preserved the existing `.gitignore`.
- Did not generate application code, executable SQL schema, or external-service credentials.

## 3. PDF requirements mapped

The PDF describes these major capabilities:
1. Employee innovation submission and tower classification.
2. Tower Lead review, approval/rejection, and modification requests.
3. Assignment to an employee or team.
4. Target completion dates and progress tracking.
5. Automated WhatsApp, email, and phone-call notifications.
6. Deadline monitoring, reminders, and overdue escalation.
7. Management dashboards and performance reports.
8. Notification history and audit logs.
9. Role-based access for six named roles.
10. Testing, deployment, background processing, logging, monitoring, backup, and recovery.

The PDF's Markdown folder structure is now represented by a core set of documents in the corresponding `docs/01_Requirements` through `docs/08_Deployment` folders. The SQL schema, ER diagram, several required Mermaid diagram files, and any additional deliverables in the PDF's shorter 15-item prompt are not yet present. The Markdown set is a first draft and still requires stakeholder review.

## 4. Technology-stack conflict resolved

The PDF's recommended technology table proposes Python FastAPI and SQLAlchemy, and also mentions Celery and Redis. The project owner separately selected this implementation stack:

- Frontend: React JS
- UI: Bootstrap
- Backend: C# / ASP.NET Core Web API
- Database: Microsoft SQL Server
- ORM: Entity Framework Core
- Authentication: JWT
- Authorization: RBAC
- API: REST

The selected project stack is the implementation baseline. Python/FastAPI, SQLAlchemy, Celery, and Redis must not be added as approved technologies without a new explicit decision. The background scheduler/worker capability is required, but its ASP.NET-compatible implementation remains a technical design decision.

## 5. Confirmed decision constraints that must be reflected in design

- Exactly six system roles; users may hold multiple approved roles.
- Each employee has one primary tower and may have multiple secondary towers.
- Employee submission requires all eight specified business fields; attachments are optional.
- Tower Lead is the initial reviewer; Innovation Manager can override Tower Lead decisions.
- Rejection and return-for-rework require reasons.
- Assignment is to one employee OR one team, never both simultaneously.
- A team assignment has one designated Team Lead; this is a responsibility designation, not a seventh system role.
- Project Manager controls extension decisions and final completion approval.
- A pending extension pauses overdue escalation only; normal reminders continue against the existing deadline.
- Assignment changes do not restart the reminder schedule.
- WhatsApp retries are followed by email fallback after configured retries.
- Meta WhatsApp Business Cloud API is the selected WhatsApp provider; email and telephony providers remain configurable.
- Super Admin alone manages user accounts and role assignments.
- Management has read-only access to individual records and performance information.
- Notification-history retention is configurable.
- Runtime AI-provider configurability is an architectural direction only; AI provider, purpose, credentials, and runtime features remain open.

## 6. Important unresolved decisions — do not invent defaults

The register identifies open implementation details, including:
- Default resubmission and extension limits.
- Progress-update frequency.
- WhatsApp retry count and retry interval.
- Exact recipient role for “administrator” alerts.
- Later escalation recipients.
- Calendar-day/working-day and holiday-calendar configuration ownership.
- System time-zone default and precise scheduling semantics.
- Password, lockout, access-token, refresh-token, and password-expiration thresholds.
- Completion-rate treatment of rejected, withdrawn, and resubmitted records.
- Multiple-role permission precedence and scope-conflict handling.
- AI provider and actual AI-assisted runtime use cases.

These should be tracked as open questions or configuration decisions, not hard-coded guesses.

## 7. Key design risks to address before implementation

1. **Multiple roles:** define how permissions combine, how data scope is calculated, and how conflicting actions are handled.
2. **Approval override:** preserve the original Tower Lead decision and the Innovation Manager override in an auditable history.
3. **Assignment history:** retain old and new assignees, the actor, reason, and timestamp; preserve the existing deadline/reminder schedule.
4. **Team responsibility:** model the designated Team Lead without creating a seventh role.
5. **Reminder idempotency:** prevent duplicate notifications when background jobs retry or execute concurrently.
6. **Extension timing:** distinguish normal reminders from overdue escalation while an extension request is pending.
7. **Notification reliability:** persist attempts, provider responses, retry state, fallback state, and final delivery outcome.
8. **Auditability:** record security-sensitive and workflow-changing actions with actor and timestamp.
9. **Reporting formulas:** apply the approved three completion-rate formulas and document exclusions once clarified.
10. **Secrets and privacy:** never commit provider credentials, JWT secrets, real employee data, or production connection strings.

## 8. Recommended remaining documentation work

Create and validate the PDF's required documents in a consistent sequence:
- Requirements: business requirements, functional requirements, non-functional requirements, roles/permissions, business rules.
- Architecture: system architecture, high-level design, low-level design, technology stack.
- Database: database design, relationships, SQL schema, ER diagram.
- Workflows: innovation, approval, assignment, notification, escalation, sequence diagrams.
- API: API specification, endpoints, request/response contracts.
- UI/UX: screen design, navigation flow, UI components.
- Testing: test plan and test cases.
- Deployment: deployment architecture and guide.
- Diagrams: architecture, component, notification, database ER, use-case, activity, sequence, and deployment diagrams as applicable.

The PDF lists both detailed folder-structure deliverables and a shorter submission checklist. Maintain a traceability checklist so no listed deliverable is accidentally omitted.

## 9. Repository consistency findings

- The canonical documentation is under `docs/` and is linked from the root README.
- The repository also contains older-looking duplicate Markdown files at the repository root (for example `business_requirements.md`, `functional_requirements.md`, `database_design.md`, `system_architecture.md` and others). These were not part of the new `docs/` structure and were not deleted or overwritten. They should be compared with the canonical `docs/` versions and either archived/moved or removed after the project owner confirms they are obsolete.
- The canonical `docs/` files consistently identify React/Bootstrap/ASP.NET Core/SQL Server/EF Core/JWT/RBAC/REST as the selected stack.
- Configurable values and unresolved permissions are generally marked open rather than given invented defaults.
- The API endpoint catalogue is explicitly proposed, not represented as an implemented contract.
- The database documents are logical design only; no executable SQL schema was created.
- Test cases are planned cases; no tests were run.
- The diagram included in workflow/deployment Markdown is Mermaid source embedded in Markdown; separate `.mmd` deliverables remain outstanding.

## 10. Review conclusion

**Documentation status: core Markdown draft created; not fully complete against every PDF deliverable.** The root README and 46-decision register are present, and the core requirements, architecture, database design, workflow, API, UI/UX, testing and deployment documents have been added under the PDF folder structure.

**Business approval: pending.** The decision register's formal approval checklist remains open. Ambiguous administrator recipients, multiple-role permission precedence, exact configurable defaults, reporting exclusions, AI runtime scope and other listed questions still require owner decisions.

**Application implementation: not present / not verified.** No claim is made that the React frontend, ASP.NET Core API, SQL Server database, Swagger, notification providers, tests, or deployment are working.

**Next gate:** review and approve the draft documentation, reconcile duplicate root-level Markdown files, then create and validate the SQL Server schema and required Mermaid diagrams before implementation.
