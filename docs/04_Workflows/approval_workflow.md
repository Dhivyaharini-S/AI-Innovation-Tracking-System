# Approval Workflow

## 1. Actors
Employee, Tower Lead, Innovation Manager and Project Manager.

## 2. Initial review
- Submission enters the Tower Lead review queue for its relevant tower.
- Tower Lead may approve, reject with mandatory reason, or request modification.
- Potential duplicate flag is a review input; Tower Lead decides whether it may proceed.
- Employee editing is restricted to reviewer-requested modification windows.
- Rejected innovation may be corrected and resubmitted, subject to configured attempt limit.

## 3. Override
Innovation Manager may override either Tower Lead approval or rejection. Preserve the initial decision and override as distinct events, including actor, timestamp and reason where the override reason policy is approved. Exact mandatory override-reason requirement is not stated; do not invent it.

## 4. Completion review
Employee or designated Team Lead submits completion summary and optional evidence. Project Manager reviews. Project Manager either approves and marks Completed or returns for rework with mandatory reason. No other role is confirmed as final completion approver.

## 5. Mermaid approval diagram
```mermaid
flowchart TD
 A[Submitted] --> B[Tower Lead review]
 B --> C{Tower Lead decision}
 C -->|Request changes| D[Modification requested]
 D --> A
 C -->|Reject with reason| E[Rejected]
 E --> F[Correct and resubmit]
 F --> B
 C -->|Approve| G[Approved]
 C -->|Decision overridden| H[Innovation Manager override]
 H --> G
 G --> I[Assignment and delivery]
 I --> J[Completion submitted]
 J --> K[Project Manager review]
 K --> L{Decision}
 L -->|Return with reason| I
 L -->|Approve| M[Completed]
```

## 6. Control requirements
Use explicit state-transition commands; prevent direct status edits; enforce required reasons; record decision history; verify actor's role and tower/record scope; protect against concurrent decisions.

## 7. Open points
Confirm whether an override must include a reason, who may initially assign approved work, whether modification requests count toward the configured attempt limit, and the exact status labels.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
