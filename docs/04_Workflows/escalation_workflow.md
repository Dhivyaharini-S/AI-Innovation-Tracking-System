# Escalation Workflow

## 1. Escalation events
Distinguish (a) deadline/overdue escalation from (b) notification-delivery failure alerts. They have different triggers and recipient rules.

## 2. Deadline escalation
- Day 15: manager alert in the initial schedule.
- Day 16: overdue escalation to the assigned employee and responsible manager, as specified in the PDF; this is after the 15-day target period.
- Any later escalation recipient(s) are configurable under BQ-31.
- Calendar-day or working-day calculation and holiday calendar are configurable.
- System time zone is configurable.

## 3. Pending extension
While a Project Manager decision is pending, normal reminders continue against the existing deadline. Pause overdue escalation only. Do not interpret this as stopping all communication.

## 4. Delivery-failure escalation
If a phone number is missing, send email only and warn the administrator. If notification delivery ultimately fails after configured handling, alert both administrator and responsible manager and write a notification failure log. The administrator recipient must be mapped to one of the six approved roles; this is unresolved.

## 5. Escalation record fields (proposed)
Event type, innovation reference, trigger date/time, configured rule, recipient, channel, attempt/result, status, correlation reference and created timestamp. Final schema is part of database design approval.

## 6. Mermaid escalation flow
```mermaid
flowchart TD
 A[Evaluate reminder or deadline event] --> B{Extension decision pending?}
 B -->|Yes| C[Continue normal reminders]
 C --> D[Pause overdue escalation only]
 B -->|No| E{Day 15 deadline alert?}
 E -->|Yes| F[Send manager alert]
 E -->|No| G{Day 16 or later?}
 G -->|Yes| H[Notify assigned employee and responsible manager]
 H --> I[Apply configured later escalation recipients if applicable]
 G -->|No| J[Continue normal reminder schedule]
 I --> K[Record escalation outcome]
 F --> K
 L[Notification delivery ultimately fails] --> M[Alert administrator and responsible manager]
 M --> N[Log delivery failure]
```

## 7. Open points
Confirm administrator alert role, responsible-manager resolution, escalation recipient sequence, escalation frequency after Day 16, stop conditions other than completion, and whether escalation events are repeated or one-time.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
