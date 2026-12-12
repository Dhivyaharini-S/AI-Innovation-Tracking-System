# Business Rules

## 1. Rule authority
The complete BQ-01 to BQ-46 register is authoritative for clarified decisions. This file summarises implementation-critical rules; if wording differs, resolve against the register and project owner before coding.

## 2. Submission and review rules
- BR-001: All eight submission fields are mandatory; attachments are optional.
- BR-002: Employees may edit after submission only when a reviewer requests modifications.
- BR-003: Withdrawal is a request and requires Tower Lead approval.
- BR-004: Possible duplicates are flagged; Tower Lead decides whether the submission proceeds.
- BR-005: Tower Lead is the initial reviewer for the relevant tower.
- BR-006: Innovation Manager may override Tower Lead approval or rejection.
- BR-007: Rejection requires a reason.
- BR-008: Rejected innovation may be corrected and resubmitted.
- BR-009: Maximum resubmission/modification attempts are configurable; default unresolved.

## 3. Assignment rules
- BR-010: An innovation is assigned to one employee OR one team, never both at the same time.
- BR-011: A team assignment has one designated Team Lead coordinating the team and submitting progress updates.
- BR-012: Tower Lead and Innovation Manager may change assignment; Project Manager may not.
- BR-013: Assignment change preserves existing deadline and reminder schedule; it does not restart the schedule.

## 4. Deadline and progress rules
- BR-014: Project Manager alone approves/rejects deadline extensions.
- BR-015: Maximum extension requests are configurable; default unresolved.
- BR-016: While extension is pending, normal reminders continue using the existing deadline; overdue escalation pauses only.
- BR-017: Progress update frequency is configurable; default unresolved.
- BR-018: Assigned employee or designated Team Lead manually enters progress percentage.
- BR-019: Completion summary is mandatory; completion attachments are optional.
- BR-020: Employee or Team Lead submits work for completion review; only Project Manager gives final approval and marks Completed.
- BR-021: Project Manager may return work for rework with a mandatory reason.

## 5. Notification rules
- BR-022: One common configurable schedule applies across towers and priorities.
- BR-023: Initial default follows the PDF example: Day 1 WhatsApp; Day 3 WhatsApp; Day 5 Email; Day 8 WhatsApp; Day 10 Email; Day 12 phone call; Day 14 WhatsApp + Email; Day 15 manager alert; Day 16 overdue escalation.
- BR-024: Day 15 target-period alert and Day 16 overdue escalation are distinct events.
- BR-025: Before sending, check completion, progress, extension, pending extension, assignment changes and whether the notification was already sent.
- BR-026: Completed innovations stop all pending reminders.
- BR-027: WhatsApp failure triggers configured retries; after retries are exhausted, use email fallback.
- BR-028: Missing phone number means email only plus administrator warning; exact administrator role unresolved.
- BR-029: Ultimate delivery failure alerts administrator and responsible manager and is logged; exact administrator role unresolved.
- BR-030: Later escalation recipients are configurable.
- BR-031: Calendar/working-day mode, holiday calendar and system time zone are configurable.
- BR-032: Notification-history retention is configurable by Super Admin.

## 6. Roles, reporting and security rules
- BR-033: Exactly six system roles; users may hold multiple approved roles.
- BR-034: One primary tower and optional multiple secondary towers per employee.
- BR-035: Super Admin alone creates accounts, manages user details and assigns/modifies roles.
- BR-036: Management may view individual performance records but cannot modify them.
- BR-037: Apply enhanced password/JWT controls; exact thresholds and durations remain open.
- BR-038: Reporting supports all ten BQ-41 filters and honors RBAC.
- BR-039: Provide three completion-rate formulas: overall = completed / total submitted × 100; assigned = completed / total assigned × 100; tower-wise = completed in tower / total submitted in tower × 100.

## 7. Integration and AI rules
- BR-040: WhatsApp provider is Meta WhatsApp Business Cloud API directly.
- BR-041: Email and telephony providers are configurable.
- BR-042: Architecture supports configurable AI provider; no specific runtime AI feature/provider is approved.

## 8. Open rule details
Do not invent defaults for configurable limits, retry counts/intervals, recipient roles, escalation recipients, time zone, security thresholds, reporting exclusions, permission precedence or post-extension schedule behavior. Refer to the decision register for full dependencies and open questions.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
