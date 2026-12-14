# Innovation Workflow

## 1. Lifecycle overview
Employee submission → Tower Lead review → approved/rejected/modification requested → assignment → progress tracking and reminders → completion submission → Project Manager review → Completed or returned for rework.

## 2. Submission and initial review
1. Employee authenticates and completes all eight mandatory fields.
2. System validates fields and stores submission.
3. System flags possible duplicates where its detection capability identifies candidates; matching algorithm/threshold is not specified.
4. Tower Lead reviews submissions in the relevant tower.
5. Tower Lead approves, rejects with mandatory reason, or requests modification.
6. Rejected items may be corrected and resubmitted within configurable attempt limit.
7. Innovation Manager may override Tower Lead approval/rejection.

## 3. Assignment
After approval, the innovation is assigned to one employee OR one team. A team assignment has one designated Team Lead. Tower Lead and Innovation Manager may change assignments. Project Manager cannot change assignments. Assignment change does not restart the existing deadline/reminder schedule.

## 4. Progress and deadline
Assigned employee or designated Team Lead manually updates progress according to configurable frequency. Target date is monitored. Extension requests are decided only by Project Manager. While an extension is pending, normal reminders continue against existing deadline; overdue escalation pauses.

## 5. Completion
Employee or Team Lead submits mandatory completion summary and optional attachments. Project Manager reviews evidence. Project Manager either approves and marks Completed, or returns work for rework with mandatory reason. Completion submission alone does not mean Completed.

## 6. Mermaid lifecycle diagram
```mermaid
flowchart TD
 A[Employee submits innovation] --> B[Validate eight mandatory fields]
 B --> C[Possible duplicate screening]
 C --> D[Tower Lead review]
 D --> E{Tower Lead decision}
 E -->|Modification requested| F[Employee edits in permitted window]
 F --> D
 E -->|Approve or reject| G[Record Tower Lead decision]
 G --> H{Innovation Manager overrides?}
 H -->|Yes| I[Record override decision]
 H -->|No| J{Final decision}
 I --> J
 J -->|Rejected with reason| K[Employee may correct and resubmit within configured limit]
 K --> D
 J -->|Approved| L[Assign one employee OR one team]
 L --> M[Progress tracking and reminders]
 M --> N[Completion summary submitted]
 N --> O[Project Manager final review]
 O --> P{Decision}
 P -->|Return with reason| M
 P -->|Approve| Q[Completed]
```

## 7. Open workflow details
Initial assignment actor, status catalogue, exact duplicate detection method, extension behavior after decision, rework reminder behavior and handling of approved withdrawal require confirmation.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
