# Low-Level Design

## 1. Application structure (proposed)
```text
src/
  InnovationTracking.Api/
    Controllers/
    Middleware/
    Contracts/
  InnovationTracking.Application/
    Services/
    Interfaces/
    Validation/
    Authorization/
  InnovationTracking.Domain/
    Entities/
    Enums/
    Rules/
  InnovationTracking.Infrastructure/
    Persistence/
    Identity/
    Notifications/
    Integrations/
  InnovationTracking.Worker/   (if deployed separately)
frontend/
  src/components/
  src/pages/
  src/services/
  src/routes/
  src/context/

tests/
  UnitTests/
  IntegrationTests/

docs/
```
This is a proposed maintainable layout, not a claim that these folders already exist.

## 2. API request path
Controller receives request → authenticate token → authorize role and record scope → validate DTO → invoke application service → apply business rule → persist through EF Core transaction → return consistent response.

## 3. Transaction boundaries
- Submission: persist innovation and initial status atomically.
- Review decision: persist decision, reason where required, status transition and audit event atomically.
- Assignment change: persist new assignment and assignment history; preserve original deadline and reminder schedule.
- Extension decision: persist request decision and relevant deadline state consistently.
- Completion: persist submitted summary; only a Project Manager approval changes status to Completed.
- Notification: persist attempt state before/after external call with a stable processing identity to prevent duplicate processing.

## 4. State transition safeguards
Do not permit arbitrary status updates through generic CRUD endpoints. Use explicit commands for submit, approve, reject, request-modification, override, assign, request-extension, decide-extension, update-progress, submit-completion, return-for-rework and approve-completion. Validate actor, current state and required reason for each command.

## 5. Background worker behavior
Worker obtains due candidates, locks/claims work safely, reloads current state, applies pre-send conditions, checks idempotency, sends via adapter and stores outcome. Retry policy and time calculations come from approved configuration. A completed innovation suppresses pending reminders. Pending extension suppresses overdue escalation only.

## 6. Security implementation notes
- Use ASP.NET Core authentication/authorization policies.
- Derive user identity from validated claims, never from a client-supplied actor ID.
- Apply object-level authorization to every innovation read/write.
- Keep JWT and provider secrets in environment/secret storage.
- Validate uploads and protect file access.
- Verify provider webhook signatures/tokens according to provider guidance.

## 7. Error handling and observability
Return consistent validation, unauthenticated, forbidden, not-found and conflict responses. Log correlation ID, operation, actor identifier and outcome without logging secrets or unnecessary personal data. Add health checks for API, database and worker dependencies.

## 8. Unresolved detailed design
Entity property lists, exact status enum, concurrency strategy, API DTO schemas, database indexes, file-storage provider, scheduler product, lock durations and retry numeric defaults require design approval.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
