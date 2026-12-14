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
 S[Submitted] --> TL[Tower Lead review]
 TL --> D{Tower Lead decision}
 D -->|Request modification| MR[Modification requested]
 MR --> EMP[Employee edits in permitted window]
 EMP --> TL
 D -->|Approve or reject| DEC[Record Tower Lead decision]
 DEC --> OV{Innovation Manager overrides?}
 OV -->|No| FINAL{Recorded decision}
 OV -->|Yes| OVR[Record override of approval or rejection]
 OVR --> FINAL
 FINAL -->|Approved| AP[Approved]
 FINAL -->|Rejected| RJ[Rejected with reason]
 RJ --> RS[Employee may correct and resubmit within configured limit]
 RS --> TL
 AP --> AS[Assignment]
 AS --> CS[Completion submitted]
 CS --> PM[Project Manager review]
 PM --> FD{Final decision}
 FD -->|Return with reason| AS
 FD -->|Approve| DONE[Completed]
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
