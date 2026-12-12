# Functional Requirements Specification

## 1. Requirement conventions
IDs are stable identifiers for traceability. “Must” means required by the PDF or confirmed BQ decision. Configuration values without an approved default must be supplied through an approved configuration process before production use.

## 2. Authentication and access
- FR-AUTH-01: The system must authenticate users before protected functions are available.
- FR-AUTH-02: The system must enforce RBAC for the six approved roles.
- FR-AUTH-03: A user may hold multiple approved roles simultaneously (BQ-35).
- FR-AUTH-04: Only Super Admin may create accounts, manage user details and assign/modify roles (BQ-39).
- FR-AUTH-05: Apply the enhanced password/JWT controls in BQ-40; numeric thresholds remain configurable/open pending approval.

## 3. Employee and tower data
- FR-ORG-01: Maintain employee and tower information.
- FR-ORG-02: Each employee has exactly one primary tower and may have multiple secondary towers (BQ-34).
- FR-ORG-03: Support the seven towers named in the PDF; whether administrators may add or deactivate towers requires confirmation.

## 4. Innovation submission
- FR-INV-01: Authenticated employees can submit an innovation.
- FR-INV-02: Require title, problem statement, proposed solution, expected benefits, technology tower, category, business impact and estimated effort.
- FR-INV-03: Allow optional supporting attachments.
- FR-INV-04: Store submitter and submission date/time.
- FR-INV-05: Flag possible duplicates for Tower Lead review; the Tower Lead decides whether the submission proceeds (BQ-03).
- FR-INV-06: Restrict post-submission editing to reviewer-requested modification windows (BQ-01).
- FR-INV-07: Permit withdrawal requests; require Tower Lead approval (BQ-02).
- FR-INV-08: Support rejection with mandatory reason and corrected resubmission (BQ-08/BQ-09).
- FR-INV-09: Enforce the configured resubmission limit; its initial value is unresolved (BQ-10).

## 5. Review and approval
- FR-REV-01: Route initial review to the Tower Lead for the relevant tower.
- FR-REV-02: Support approve, reject and request-modification outcomes.
- FR-REV-03: Require a reason for rejection.
- FR-REV-04: Permit Innovation Manager to override Tower Lead approval or rejection.
- FR-REV-05: Preserve decision history for traceability; detailed retention policy for audit records requires confirmation.

## 6. Assignment and deadline
- FR-ASG-01: Assign an approved innovation to one employee OR one team, never both simultaneously.
- FR-ASG-02: For team assignments, identify one designated Team Lead responsible for coordination and progress updates.
- FR-ASG-03: Permit Tower Lead and Innovation Manager to change assignments.
- FR-ASG-04: Assignment changes must not restart the existing deadline/reminder schedule.
- FR-ASG-05: Support target completion dates and deadline-extension requests.
- FR-ASG-06: Only Project Manager decides extension approval/rejection.
- FR-ASG-07: Enforce configurable maximum extension requests; initial value unresolved.

## 7. Progress and completion
- FR-PROG-01: Assigned employee or designated Team Lead can submit manual progress percentage.
- FR-PROG-02: Support configurable progress-update frequency; exact default unresolved.
- FR-PROG-03: Record progress updates with actor and timestamp as an implementation traceability requirement.
- FR-COMP-01: Require a completion summary; completion attachments are optional.
- FR-COMP-02: Employee or Team Lead submits work for completion review.
- FR-COMP-03: Project Manager alone makes final completion decision and marks status Completed.
- FR-COMP-04: Project Manager may return work for rework and must provide a reason.

## 8. Reminder and escalation
- FR-NOT-01: Support WhatsApp, email and automated phone-call channels.
- FR-NOT-02: Provide one common configurable reminder schedule across towers/priorities.
- FR-NOT-03: Use the PDF's sample Day 1, 3, 5, 8, 10, 12, 14, 15 and Day 16 sequence as the initial default confirmed by BQ-24.
- FR-NOT-04: Check completion, progress, extension status, pending extension, assignment changes and prior send status before sending.
- FR-NOT-05: Stop pending reminders when the innovation is completed.
- FR-NOT-06: Continue normal reminders during a pending extension; pause overdue escalation only.
- FR-NOT-07: On WhatsApp failure, retry using configurable count and interval, then use email fallback.
- FR-NOT-08: If phone is missing, use email and alert the configured administrator recipient; exact role remains open.
- FR-NOT-09: If delivery ultimately fails, alert administrator and responsible manager and record the failure.
- FR-NOT-10: Make later escalation recipients configurable.
- FR-NOT-11: Support configurable calendar-day/working-day mode, holiday calendar, system time zone and notification-history retention.

## 9. Reporting and audit
- FR-REP-01: Provide dashboards and reports for management and authorised roles.
- FR-REP-02: Support filters: tower, status, assigned employee/team, category, priority, submission date range, deadline date range, completion date range, employee and Project Manager.
- FR-REP-03: Calculate overall, assigned and tower-wise completion rates using BQ-42 formulas.
- FR-REP-04: Enforce RBAC and data scope on every report/filter.
- FR-AUD-01: Maintain audit history for significant workflow and administrative actions; exact audit retention is unresolved and must not be equated with notification retention.
- FR-NLOG-01: Maintain notification logs including attempts, delivery status, failures and retry history.

## 10. Integrations and AI
- FR-INT-01: Integrate directly with Meta WhatsApp Business Cloud API.
- FR-INT-02: Isolate email and telephony providers behind configurable integration boundaries.
- FR-AI-01: Design for a configurable AI provider, but do not enable runtime AI features until use cases, provider, data permissions and controls are approved.

## 11. Open functional questions
See the decision register's unresolved-items section, especially administrator alert recipients, exact status catalogue, role-scope precedence, extension behavior after decision, and reporting exclusions.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
