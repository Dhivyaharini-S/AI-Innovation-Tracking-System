# Business Decision & Assumptions Register

**Project:** AI Innovation Tracking & Automated Follow-up Management System  
**Document:** `business_decision_and_assumptions_register.md`  
**Status:** Draft for business review and approval  
**Decision coverage:** BQ-01 to BQ-46  
**Primary business reference:** Original 28-page project requirement PDF  
**Scope:** Business decisions and their implications only. This document does not authorize application development or source-code generation.

---

## 1. Project Overview

The AI Innovation Tracking & Automated Follow-up Management System is an enterprise application for collecting, reviewing, approving, assigning, monitoring and completing employee innovation ideas across technology towers. It also supports automated follow-up notifications, overdue escalation, dashboards, reports, notification history and auditability.

The original requirement PDF identifies six system roles and seven technology towers. It describes a workflow from employee submission through Tower Lead review, assignment, progress monitoring, reminders, escalation, final review and management reporting.

### 1.1 Confirmed technology stack

The following stack was selected by the project owner and is fixed for the project:

| Component | Confirmed technology |
|---|---|
| Frontend | React JS |
| UI framework | Bootstrap |
| Backend | C# / ASP.NET Core Web API |
| Database | Microsoft SQL Server |
| ORM | Entity Framework Core |
| Authentication | JWT |
| Authorization | Role-Based Access Control (RBAC) |
| API style | REST API |

The PDF discusses AI-assisted software engineering tools and proposes architectural concepts; it does not override this selected implementation stack. Python FastAPI, SQLAlchemy, Celery or Redis are not part of the confirmed stack.

### 1.2 Approved role names

Only these six roles are in scope:

1. Super Admin
2. Innovation Manager
3. Tower Lead
4. Employee
5. Project Manager
6. Management

### 1.3 Technology towers identified in the PDF

- Application Development
- Quality Assurance
- DevOps
- Data Engineering
- Infrastructure Management
- Cyber Security
- AI and Automation

---

## 2. Purpose and Scope

This register consolidates all 46 business-question answers confirmed during the project-planning conversation. It is intended to:

- Preserve each selected option and its confirmed rule.
- Distinguish requirements already stated in the PDF from decisions added during business clarification.
- Identify the roles affected by each decision.
- Highlight dependencies, possible overlaps and implementation questions that remain open.
- Provide a review baseline before these decisions are reflected in the wider project documentation.

### 2.1 Evidence labels used in this register

| Label | Meaning |
|---|---|
| **PDF requirement** | The original PDF explicitly states the underlying requirement or workflow. |
| **PDF example / proposed content** | The PDF contains an example or proposed design, but does not make it a binding business rule. |
| **Additional confirmed decision** | The project owner selected or confirmed this rule during the BQ discussion; the PDF does not establish it in this level of detail. |
| **Partly PDF-supported** | The PDF supports the general capability, while the selected option adds a more specific rule. |
| **Requires verification** | The available conversation record does not safely establish the answer. No such decision is silently inferred in this register. |

**Important:** A decision can be confirmed by the project owner even when it is not specified in the PDF. “Additional confirmed decision” does not mean optional or unapproved; it means the rule was added through the BQ process.

---

## 3. Summary of All 46 Business Decisions

| BQ ID | Question area | Selected option | Short confirmed decision |
|---|---|---|---|
| BQ-01 | Editing after submission | C | Restricted editing; employee edits only when a reviewer requests modifications. |
| BQ-02 | Withdrawal | B | Employee may request withdrawal; Tower Lead must approve it. |
| BQ-03 | Duplicate submissions | D | System flags possible duplicates; Tower Lead decides whether the submission proceeds. |
| BQ-04 | Attachments on submission | B | Supporting attachments are optional. |
| BQ-05 | Mandatory submission fields | Explicit confirmation: fields 1–8 mandatory | All eight listed fields are required and validated; attachments remain optional. |
| BQ-06 | Initial approver | A | Tower Lead performs the initial review for their technology tower. |
| BQ-07 | Innovation Manager override | A | Innovation Manager can override Tower Lead approval or rejection. |
| BQ-08 | Rejection reason | A | A reason is mandatory when rejecting. |
| BQ-09 | Resubmission after rejection | A | Employee may correct and resubmit a rejected innovation. |
| BQ-10 | Resubmission limit | D | Configurable maximum number of modification/resubmission attempts; configuration owner is unresolved. |
| BQ-11 | Final completion reviewer | C | Project Manager performs the final completion review. |
| BQ-12 | Assignment model | C | One innovation is assigned to one employee OR one team, not both simultaneously. |
| BQ-13 | Team coordination | A | Each assigned team has one designated Team Lead responsible for coordination and progress updates. |
| BQ-14 | Assignment changes | D | Tower Lead and Innovation Manager can change assignments. |
| BQ-15 | Extension approval | C | Project Manager approves or rejects deadline-extension requests. |
| BQ-16 | Number of extensions | C | Maximum number of extension requests is configurable; configuration owner is unresolved. |
| BQ-17 | Reminders during pending extension | C | Normal reminders continue against the existing deadline; overdue escalation is temporarily paused pending the Project Manager's decision. |
| BQ-18 | Assignment change and schedule | B | Existing reminder schedule continues; new assignee is notified based on that schedule; no restart. |
| BQ-19 | Progress update frequency | D | Configurable progress-update frequency; configuration owner is unresolved. |
| BQ-20 | Progress percentage | A | Progress percentage is entered manually by the assigned employee or designated Team Lead. |
| BQ-21 | Completion evidence | A | Completion summary/description is mandatory; supporting attachments are optional. |
| BQ-22 | Return completed work | A | Project Manager can return work for changes and must provide a reason. |
| BQ-23 | Submission for completion review | A | Employee or designated Team Lead submits work for review; Project Manager gives final approval and completion status. |
| BQ-24 | Reminder schedule | C | Configurable schedule; the PDF's 15-day schedule is the initial default. |
| BQ-25 | Schedule by tower/priority | A | One common schedule applies across all towers and priorities. |
| BQ-26 | WhatsApp delivery failure | C | Retry WhatsApp first; after configured retries, use email fallback. |
| BQ-27 | Maximum retries | D | Configurable retry count; configuration ownership at this setting level requires confirmation. |
| BQ-28 | Retry interval | E | Configurable retry interval; configuration ownership at this setting level requires confirmation. |
| BQ-29 | Missing phone number | C | Send email and alert the administrator that the phone number is missing; the exact approved role receiving this alert requires confirmation. |
| BQ-30 | Final delivery failure | B | Alert administrator and responsible manager; record the failure in notification logs. The exact approved role represented by “administrator” requires confirmation. |
| BQ-31 | Later escalation recipients | E | Configurable later escalation recipient(s); configuration ownership at this setting level requires confirmation. |
| BQ-32 | Workdays and holidays | C | Calendar-day/working-day calculation mode and holiday calendar are configurable; configuration owner is unresolved. |
| BQ-33 | Time zone | C | The system time zone is configurable. The confirmed decision identifies deadlines, reminders, progress updates and escalation as following the configured system time zone; detailed scheduling semantics remain to be clarified. |
| BQ-34 | Tower membership | C | Each employee has exactly one primary tower and may have multiple secondary towers. |
| BQ-35 | Multiple roles per user | B | A user may hold multiple of the six approved roles simultaneously. |
| BQ-36 | Innovation Manager permissions | C | Permissions 1–6 from the discussed list; not employee-account/role administration. |
| BQ-37 | Project Manager permissions | B | Permissions 1–5 and 7 from the discussed list; not assignment changes or reminder configuration. |
| BQ-38 | Management individual access | C | Management may view individual records and performance information but cannot edit them. |
| BQ-39 | Account and role administration | A | Super Admin alone creates accounts, manages user details and assigns/modifies the six roles. |
| BQ-40 | Password/JWT security | B | Enhanced security: strong passwords, lockout after repeated failures, expiring JWT access tokens, refresh tokens and password-expiration rules. |
| BQ-41 | Reporting filters | A | All ten proposed reporting filters are included. |
| BQ-42 | Completion-rate definition | D | Provide overall, assigned-innovation and tower-wise completion rates. |
| BQ-43 | Notification-history retention | E | Super Admin can configure the notification-history retention period. |
| BQ-44 | WhatsApp provider | A | Direct integration with Meta WhatsApp Business Cloud API. |
| BQ-45 | Email and telephony providers | C | Email and telephony integrations are configurable so providers can be selected or changed later. |
| BQ-46 | Runtime AI provider | D | Architecture allows configurable AI providers; exact provider, purpose and AI features remain to be specified. |

---

## 4. Detailed BQ-01 to BQ-46 Decision Register

The “PDF relationship” column classifies whether the selected, specific rule is stated in the original PDF. The role column identifies roles explicitly involved in the confirmed decision; it is not a complete authorization matrix.

### BQ-01 — Can employees modify an innovation after submission?

- **Selected option:** C — Restricted editing.
- **Confirmed business rule:** Employees can edit a submitted innovation only when a reviewer requests modifications. The employee does not have unrestricted editing after submission.
- **Responsible roles:** Employee; reviewer (normally Tower Lead during initial review).
- **PDF relationship:** **Partly PDF-supported.** The PDF supports review and modification requests in the approval workflow, but does not define this exact edit restriction.

### BQ-02 — Can an employee withdraw a submitted innovation?

- **Selected option:** B — Yes, with permission.
- **Confirmed business rule:** An employee can request withdrawal, but the Tower Lead must approve the withdrawal.
- **Responsible roles:** Employee; Tower Lead.
- **PDF relationship:** **Additional confirmed decision.** The PDF does not define an employee withdrawal request and approval rule.

### BQ-03 — Are duplicate submissions allowed?

- **Selected option:** D — Tower Lead decision.
- **Confirmed business rule:** The system flags potential duplicate submissions. The Tower Lead reviews the flagged submission and decides whether it proceeds.
- **Responsible roles:** System; Tower Lead; submitting Employee.
- **PDF relationship:** **Additional confirmed decision.** Duplicate detection and the Tower Lead's decision authority are not specified in the PDF.

### BQ-04 — Are supporting attachments mandatory at submission?

- **Selected option:** B — Optional.
- **Confirmed business rule:** Supporting attachments are optional when an employee submits an innovation.
- **Responsible roles:** Employee.
- **PDF relationship:** **Additional confirmed decision.** The PDF lists an Attachments database table but does not state whether submission attachments are mandatory.

### BQ-05 — Which submission fields are mandatory?

- **Selected option:** Explicit confirmation — fields 1–8 are mandatory; attachments are optional.
- **Confirmed business rule:** The following eight fields must be provided and validated before an employee can submit an innovation:
  1. Innovation Title
  2. Problem Statement
  3. Proposed Solution
  4. Expected Benefits
  5. Technology Tower
  6. Innovation Category
  7. Business Impact
  8. Estimated Effort

  Supporting attachments remain optional.
- **Responsible roles:** Employee; system validation.
- **PDF relationship:** **Additional confirmed decision.** The PDF gives sample innovation-record fields, but it does not establish this exact eight-field mandatory submission set.

### BQ-06 — Who is the initial approver?

- **Selected option:** A — Tower Lead.
- **Confirmed business rule:** The Tower Lead reviews submissions belonging to their technology tower before the next stage.
- **Responsible roles:** Tower Lead; Employee.
- **PDF relationship:** **PDF requirement.** The PDF explicitly assigns initial review and approval of tower submissions to the respective Tower Lead.

### BQ-07 — Can the Innovation Manager override a Tower Lead decision?

- **Selected option:** A — Yes.
- **Confirmed business rule:** The Innovation Manager can override either a Tower Lead approval or a Tower Lead rejection.
- **Responsible roles:** Innovation Manager; Tower Lead.
- **PDF relationship:** **Additional confirmed decision.** The PDF says the Innovation Manager monitors all towers, but does not grant this explicit override authority.

### BQ-08 — Must a rejection include a reason?

- **Selected option:** A — Mandatory.
- **Confirmed business rule:** A reviewer must provide a reason before rejecting an innovation.
- **Responsible roles:** Tower Lead; Innovation Manager when exercising override authority.
- **PDF relationship:** **Additional confirmed decision.** The PDF supports rejection as a workflow action but does not explicitly require a reason.

### BQ-09 — Can an employee resubmit a rejected innovation?

- **Selected option:** A — Yes.
- **Confirmed business rule:** An employee can correct a rejected innovation and resubmit it.
- **Responsible roles:** Employee; reviewing role.
- **PDF relationship:** **Additional confirmed decision.** The PDF supports modification requests but does not expressly define post-rejection resubmission.

### BQ-10 — How many modification/resubmission cycles are allowed?

- **Selected option:** D — Configurable.
- **Confirmed business rule:** The maximum number of modification/resubmission attempts is configurable.
- **Configuration ownership:** **Requires confirmation.** The BQ answer used “administrator” but did not identify which approved role owns this setting. BQ-39 confirms Super Admin-only account and role administration; it does not, by itself, assign all business configuration settings to Super Admin.
- **Responsible roles:** Employee; reviewer; configuration owner to be confirmed.
- **PDF relationship:** **Additional confirmed decision.** The PDF does not define an attempt limit or its configuration.

### BQ-11 — Who performs the final completion review?

- **Selected option:** C — Project Manager.
- **Confirmed business rule:** The Project Manager reviews the completion evidence and makes the final decision to mark an innovation as completed.
- **Responsible roles:** Project Manager; assigned Employee or designated Team Lead.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires a manager to verify implementation and mark completion, but does not identify the Project Manager as that final reviewer. The specific role is an additional confirmed decision.

### BQ-12 — Can an innovation be assigned to multiple employees or teams?

- **Selected option:** C — One employee OR one team.
- **Confirmed business rule:** Each innovation is assigned either to one individual employee or to one team. It is not assigned to both simultaneously. This decision does not permit multiple individual assignees or multiple teams for the same innovation assignment.
- **Responsible roles:** Assignment-authorised roles; assigned Employee or Team.
- **PDF relationship:** **Partly PDF-supported.** The PDF allows assignment to an employee or team, but does not specify the one-person-or-one-team exclusivity rule.

### BQ-13 — Does an assigned team need a designated lead?

- **Selected option:** A — Yes.
- **Confirmed business rule:** Each assigned team must have one designated Team Lead responsible for coordinating the team and submitting progress updates.
- **Responsible roles:** Designated Team Lead; assigned team; assignment-authorised roles.
- **PDF relationship:** **Additional confirmed decision.** The PDF permits team assignment but does not define a Team Lead responsibility. “Team Lead” here is a responsibility within the team, not an additional system role beyond the six approved roles.

### BQ-14 — Who can change an assignment?

- **Selected option:** D — Tower Lead and Innovation Manager.
- **Confirmed business rule:** Both Tower Lead and Innovation Manager can change innovation assignments.
- **Responsible roles:** Tower Lead; Innovation Manager.
- **PDF relationship:** **Additional confirmed decision.** The PDF supports assignment as a workflow step but does not specify who may change an existing assignment.

### BQ-15 — Who approves deadline extensions?

- **Selected option:** C — Project Manager.
- **Confirmed business rule:** The Project Manager approves or rejects deadline-extension requests.
- **Responsible roles:** Project Manager; extension requester (the exact requester eligibility was not separately confirmed).
- **PDF relationship:** **Additional confirmed decision.** The PDF supports target dates and configurable escalation but does not specify an extension-approval role.

### BQ-16 — Can more than one deadline extension be requested?

- **Selected option:** C — Configurable maximum.
- **Confirmed business rule:** The maximum number of deadline-extension requests per innovation is configurable.
- **Configuration ownership:** **Requires confirmation.** The BQ answer confirms configurability but does not identify which approved role may change the maximum.
- **Responsible roles:** Project Manager; extension requester; configuration owner to be confirmed.
- **PDF relationship:** **Additional confirmed decision.** The PDF does not define extension-request limits.

### BQ-17 — What happens to reminders while an extension request is pending?

- **Selected option:** C — Normal reminders continue; overdue escalation is paused.
- **Confirmed business rule:** Normal reminders continue according to the existing deadline while an extension request is pending. Only overdue escalation is temporarily paused until the Project Manager makes a decision.
- **Responsible roles:** System notification process; Project Manager; assigned Employee or designated Team Lead.
- **PDF relationship:** **Additional confirmed decision.** The PDF requires checks for pending extension requests before notifications, but does not state this precise handling rule.

### BQ-18 — Does an assignment change restart the reminder schedule?

- **Selected option:** B — Continue the existing schedule.
- **Confirmed business rule:** An assignment change does not restart the reminder schedule. The original deadline and reminder timeline remain in place. The new assignee receives notifications based on the existing schedule.
- **Responsible roles:** Tower Lead; Innovation Manager; new assignee; notification process.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires the notification engine to check whether the manager changed the assignment before sending. Continuing the original schedule and notifying the new assignee are additional confirmed details.

### BQ-19 — How frequently must progress be updated?

- **Selected option:** D — Configurable.
- **Confirmed business rule:** The required progress-update frequency is configurable.
- **Configuration ownership:** **Requires confirmation.** The BQ answer does not identify which approved role may change this setting.
- **Responsible roles:** Assigned Employee or designated Team Lead; configuration owner to be confirmed.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires regular progress updates but does not define an administrator-configurable frequency.

### BQ-20 — Is progress percentage entered manually?

- **Selected option:** A — Manual.
- **Confirmed business rule:** The assigned Employee or designated Team Lead manually enters and updates the progress percentage.
- **Responsible roles:** Assigned Employee; designated Team Lead.
- **PDF relationship:** **Partly PDF-supported.** The PDF includes a sample progress percentage and requires progress monitoring, but does not explicitly define manual entry or the Team Lead's role in entering it.

### BQ-21 — What evidence is required when work is submitted as complete?

- **Selected option:** A — Mandatory completion summary/description.
- **Confirmed business rule:** A completion summary or description is mandatory when submitting work for completion review. Supporting attachments are optional.
- **Responsible roles:** Assigned Employee or designated Team Lead; Project Manager.
- **PDF relationship:** **Additional confirmed decision.** The PDF requires the manager to verify implementation but does not specify this mandatory summary or optional attachment rule.

### BQ-22 — Can the Project Manager return completed work for changes?

- **Selected option:** A — Yes, with mandatory reason.
- **Confirmed business rule:** The Project Manager can return submitted completion work for changes and must provide a reason.
- **Responsible roles:** Project Manager; assigned Employee or designated Team Lead.
- **PDF relationship:** **Additional confirmed decision.** The PDF describes final verification but does not specify this return-for-changes action or its mandatory reason.

### BQ-23 — Who submits work for final completion review?

- **Selected option:** A — Employee or designated Team Lead submits.
- **Confirmed business rule:** The assigned Employee or designated Team Lead submits the completed work for review. The Project Manager performs final approval; only after that approval does the innovation become Completed. Submission for review and final approval are separate actions.
- **Responsible roles:** Assigned Employee; designated Team Lead; Project Manager.
- **PDF relationship:** **Partly PDF-supported.** The PDF says the employee submits completed work and a manager verifies it. The designated Team Lead option and explicit Project Manager authority are additional confirmed details.

### BQ-24 — Is the PDF's 15-day reminder schedule the default?

- **Selected option:** C — Configurable; PDF schedule is initial default.
- **Confirmed business rule:** The reminder schedule is configurable. The PDF's example describes a 15-day target-completion/reminder period, with the Day 15 deadline notification as the end-of-target-period alert. The Day 16 overdue escalation is a separate post-deadline escalation event; it is not part of the 15-day target-completion period. The initial example is:
  - Day 1: Assignment confirmation — WhatsApp
  - Day 3: Progress reminder — WhatsApp
  - Day 5: Follow-up reminder — Email
  - Day 8: Progress update request — WhatsApp
  - Day 10: Formal reminder — Email
  - Day 12: Personal follow-up — Phone call
  - Day 14: Final reminder — WhatsApp and Email
  - Day 15: Target deadline notification — Manager alert
  - Day 16: Separate overdue escalation after the target deadline — Employee and Manager
- **Configuration ownership:** Innovation Manager has confirmed authority to manage reminder and notification configurations under BQ-36. Whether every individual schedule parameter is included in that authority should be confirmed when defining the configuration permissions.
- **Responsible roles:** Innovation Manager (general reminder/notification configuration authority); notification process; assigned Employee; responsible Manager.
- **PDF relationship:** **PDF example / proposed content, with additional confirmation.** The schedule and configurability are stated in the PDF as an example. The BQ confirmation makes it the initial default, not a permanently fixed schedule.

### BQ-25 — Can reminder schedules differ by tower or priority?

- **Selected option:** A — One common schedule.
- **Confirmed business rule:** One common reminder schedule applies across all technology towers and priorities. The administrator can configure the common schedule.
- **Responsible roles:** Super Admin / administrator; notification process.
- **PDF relationship:** **Additional confirmed decision.** The PDF allows configurable reminder intervals and escalation rules but does not specify whether schedules vary by tower or priority.

### BQ-26 — What happens if WhatsApp delivery fails?

- **Selected option:** C — Retry WhatsApp, then email fallback.
- **Confirmed business rule:** The system retries WhatsApp delivery first. After the configured number of retries is exhausted, it uses email as the fallback channel.
- **Responsible roles:** Notification process; administrator responsible for configuration; recipient.
- **PDF relationship:** **Additional confirmed decision.** The PDF requires retry mechanisms and multiple channels but does not define this channel-specific fallback order.

### BQ-27 — What is the maximum notification retry count?

- **Selected option:** D — Configurable.
- **Confirmed business rule:** The maximum retry count is configurable.
- **Configuration ownership:** Innovation Manager has confirmed authority to manage reminder and notification configurations under BQ-36. Whether this specific retry-count setting is included in that authority requires confirmation; do not infer Super Admin ownership from the word “administrator”.
- **Responsible roles:** Innovation Manager (general notification-configuration authority); notification process; exact setting-level owner requires confirmation.
- **PDF relationship:** **Additional confirmed decision.** The PDF mentions retry mechanisms but does not define the count or who configures it.

### BQ-28 — What is the notification retry interval?

- **Selected option:** E — Configurable.
- **Confirmed business rule:** The interval between retries is configurable.
- **Configuration ownership:** Innovation Manager has confirmed authority to manage reminder and notification configurations under BQ-36. Whether this specific retry-interval setting is included in that authority requires confirmation; do not infer Super Admin ownership from the word “administrator”.
- **Responsible roles:** Innovation Manager (general notification-configuration authority); notification process; exact setting-level owner requires confirmation.
- **PDF relationship:** **Additional confirmed decision.** The PDF mentions retry mechanisms but does not define retry intervals.

### BQ-29 — What happens if an employee has no phone number?

- **Selected option:** C — Email and administrator alert.
- **Confirmed business rule:** If the employee has no phone number, the system sends email and alerts the administrator that the phone number is missing.
- **Unresolved role clarification:** The exact approved system role responsible for receiving this administrator alert has not been confirmed. The term “administrator” must not be assumed to mean Super Admin. The alert recipient must be mapped to one of the six approved roles; no seventh role is created.
- **Responsible roles:** Notification process; administrator alert recipient (approved role requires confirmation); affected Employee.
- **PDF relationship:** **Additional confirmed decision.** The PDF includes phone-call notifications but does not define missing-phone handling.

### BQ-30 — What happens if delivery fails after retries and fallback?

- **Selected option:** B — Alert administrator and responsible manager.
- **Confirmed business rule:** If notification delivery still fails after the configured retries and fallback, the system alerts both the administrator and the responsible manager. The failure is recorded in notification logs.
- **Unresolved role clarification:** The exact approved system role responsible for receiving the administrator alert has not been confirmed. The term “administrator” must not be assumed to mean Super Admin. The alert recipient must be mapped to one of the six approved roles; no seventh role is created. The identity/role of the responsible manager remains governed by the applicable workflow context.
- **Responsible roles:** Administrator alert recipient (approved role requires confirmation); responsible Manager; notification process.
- **PDF relationship:** **Partly PDF-supported.** Notification logs and escalation are PDF requirements; the exact alert recipients and failure rule are additional confirmed decisions.

### BQ-31 — Who receives escalation after the initial manager alert?

- **Selected option:** E — Configurable recipient(s).
- **Confirmed business rule:** The recipient or recipients for later escalation are configurable.
- **Configuration ownership:** Innovation Manager has confirmed authority to manage reminder and notification configurations under BQ-36. Whether this specific later-escalation recipient setting is included in that authority requires confirmation; do not infer Super Admin ownership from the word “administrator”.
- **Responsible roles:** Innovation Manager (general reminder/notification configuration authority); configured escalation recipients; exact setting-level owner requires confirmation.
- **PDF relationship:** **Additional confirmed decision.** The PDF refers to escalation to responsible managers but does not define later escalation levels or configurable recipients.

### BQ-32 — Should deadlines and reminders use working days or calendar days?

- **Selected option:** C — Configurable.
- **Confirmed business rule:** The system can be configured to use calendar days or working days, and a holiday calendar can be configured.
- **Configuration ownership:** **Requires confirmation.** The BQ answer does not identify which approved role may change the day-counting mode or holiday calendar.
- **Responsible roles:** Notification and deadline processes; configuration owner to be confirmed.
- **PDF relationship:** **Additional confirmed decision.** The PDF provides a sample day-based schedule but does not define workday or holiday handling.

### BQ-33 — Which time zone governs deadlines and notifications?

- **Selected option:** C — Configurable system time zone.
- **Confirmed business rule:** The system time zone is configurable. The confirmed decision identifies deadlines, reminders, progress updates and escalation as following the configured system time zone.
- **Configuration ownership:** **Requires confirmation.** No BQ answer explicitly assigns system time-zone configuration to Super Admin or Innovation Manager.
- **Scheduling clarification still required:** Define how the configured zone applies to date-only deadlines, daylight-saving transitions where relevant, changes to the configured zone, and jobs already scheduled before a zone change. These details do not alter the confirmed configurable system-time-zone decision.
- **Responsible roles:** All employees and roles affected by system scheduling; configuration owner to be confirmed.
- **PDF relationship:** **Additional confirmed decision.** The PDF does not specify a time-zone rule.

### BQ-34 — Can an employee belong to multiple technology towers?

- **Selected option:** C — One primary tower plus multiple secondary towers.
- **Confirmed business rule:** Each employee has exactly one primary tower and may have multiple secondary towers.
- **Responsible roles:** Employee; Tower Lead; the role authorised to maintain tower membership requires confirmation.
- **PDF relationship:** **Additional confirmed decision.** The PDF classifies innovations by tower but does not define multi-tower user membership.

### BQ-35 — Can a user hold multiple roles?

- **Selected option:** B — Yes.
- **Confirmed business rule:** A user may hold multiple roles simultaneously, limited to the six approved roles.
- **Responsible roles:** Super Admin (role assignment); all role-holding users.
- **PDF relationship:** **Additional confirmed decision.** The PDF defines RBAC and six roles but does not state whether multiple roles can be assigned to one user.

### BQ-36 — What permissions does the Innovation Manager have?

- **Selected option:** C — Permissions 1–6, excluding permission 7.
- **Confirmed business rule:** The Innovation Manager can:
  1. View all innovation submissions across towers.
  2. Override Tower Lead approval and rejection.
  3. Change employee/team assignments.
  4. Monitor progress across all towers.
  5. View dashboards and reports.
  6. Manage reminder and notification configurations.

  The Innovation Manager cannot manage employee accounts and roles under this decision.
- **Responsible roles:** Innovation Manager; Super Admin for account/role administration.
- **PDF relationship:** **Partly PDF-supported.** The PDF says the Innovation Manager monitors all towers. Override, assignment-change and reminder-configuration permissions are additional confirmed decisions. Exclusion from account/role management is also confirmed through the BQ answer.

### BQ-37 — What permissions does the Project Manager have?

- **Selected option:** B — Permissions 1–5 and 7.
- **Confirmed business rule:** The Project Manager can:
  1. View all assigned innovations.
  2. View progress updates and completion evidence.
  3. Approve or reject deadline extensions.
  4. Perform final completion review.
  5. Return incomplete work for changes with a mandatory reason.
  7. View dashboards and reports.

  The Project Manager cannot change assignments or manage reminder/notification configuration under this decision.
- **Responsible roles:** Project Manager; Tower Lead and Innovation Manager for assignment changes; Super Admin / administrator for configuration.
- **PDF relationship:** **Partly PDF-supported.** The PDF supports project monitoring and manager verification at completion, but does not allocate these exact permissions to the Project Manager.

### BQ-38 — Can Management access individual employee records?

- **Selected option:** C — Restricted individual access.
- **Confirmed business rule:** Management can view individual employee records, assignments, progress and performance, but cannot edit them.
- **Responsible roles:** Management; Super Admin for role administration.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires consolidated management dashboards and employee-wise performance reporting. Individual record access and read-only restrictions are additional confirmed decisions.

### BQ-39 — Who manages employee accounts and roles?

- **Selected option:** A — Super Admin only.
- **Confirmed business rule:** Only Super Admin can create employee accounts, manage user details and assign or modify the six approved roles.
- **Responsible roles:** Super Admin.
- **PDF relationship:** **Partly PDF-supported.** The PDF says Super Admin manages the complete application and can configure the system, but does not explicitly reserve all account and role administration exclusively to this role.

### BQ-40 — What password and JWT security policy is required?

- **Selected option:** B — Enhanced security.
- **Confirmed business rule:** The system must apply strong password requirements, account lockout after repeated failed login attempts, JWT access tokens with expiration, refresh tokens and password-expiration rules.
- **Responsible roles:** Super Admin for relevant administration; all authenticated users; system authentication service.
- **PDF relationship:** **Partly PDF-supported.** Security and RBAC are PDF requirements. These specific password and token controls are additional confirmed decisions.
- **Implementation details still open:** Exact password complexity, failed-attempt threshold, lockout duration, access-token lifetime, refresh-token lifetime/rotation/revocation and password-expiration interval are not specified by this BQ answer.

### BQ-41 — Which reporting filters are required?

- **Selected option:** A — All ten filters.
- **Confirmed business rule:** Reports must support all of the following filters:
  1. Technology Tower
  2. Innovation Status
  3. Assigned Employee or Team
  4. Innovation Category
  5. Priority
  6. Submission Date Range
  7. Deadline Date Range
  8. Completion Date Range
  9. Employee
  10. Project Manager
- **Responsible roles:** Management; Innovation Manager; Project Manager, subject to their approved access scope.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires management dashboards and tower-/employee-wise performance reports, but does not list this exact set of ten filters.

### BQ-42 — How is Innovation Completion Rate calculated?

- **Selected option:** D — All three calculations.
- **Confirmed business rule:** The system provides all three calculations:
  1. **Overall completion rate** = Completed innovations ÷ Total submitted innovations × 100.
  2. **Assigned innovation completion rate** = Completed innovations ÷ Total assigned innovations × 100.
  3. **Tower-wise completion rate** = Completed innovations within each tower ÷ Total submitted innovations within that tower × 100.
- **Responsible roles:** Management; Innovation Manager; Project Manager, subject to reporting access.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires completion rates and tower-/employee-related reporting, but does not define these three formulas.
- **Implementation detail still open:** Treatment of a zero denominator and the reporting date/as-of-date basis have not been specified.

### BQ-43 — How long is notification history retained?

- **Selected option:** E — Configurable.
- **Confirmed business rule:** Super Admin can configure the retention period for notification history, including WhatsApp messages, emails, phone-call records, delivery statuses, failures and retry logs.
- **Responsible roles:** Super Admin; system retention process; authorised audit/report users.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires notification history/logs and auditability, but does not define a retention period or its administrator configurability.

### BQ-44 — Which WhatsApp Business API provider is used?

- **Selected option:** A — Meta WhatsApp Business Cloud API.
- **Confirmed business rule:** The system integrates directly with Meta's official WhatsApp Business Cloud API for WhatsApp notifications and delivery-status handling.
- **Responsible roles:** System integration administrator / Super Admin; notification process.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires a WhatsApp Business API integration, but does not name Meta Cloud API as the selected provider.

### BQ-45 — Which email and telephony providers are used?

- **Selected option:** C — Configurable integrations.
- **Confirmed business rule:** Email and telephony providers must be configurable so that providers can be selected or changed later without redesigning the core notification workflow.
- **Responsible roles:** Super Admin / authorised integration administrator; notification process.
- **PDF relationship:** **Partly PDF-supported.** The PDF requires Email Service and Telephony/Voice API integrations, but does not select providers or require provider configurability.

### BQ-46 — Should Claude/OpenAI services be integrated at runtime?

- **Selected option:** D — Configurable AI provider.
- **Confirmed business rule:** The application architecture must allow different AI providers to be integrated or switched later without redesigning the core application.
- **Responsible roles:** Business owner / authorised administrator for future provider and feature approval; technical team for later design.
- **PDF relationship:** **Partly PDF-supported.** The PDF explicitly discusses Claude and ChatGPT as AI-assisted software-engineering tools used during the SDLC. It does not establish an AI service as a runtime application feature. Provider configurability is an additional confirmed architectural decision.
- **Important boundary:** The exact runtime AI provider, purpose, features, data access and authorisation remain unresolved. The PDF also cautions against sending confidential enterprise data to external AI tools without explicit organisational authorisation.

---

## 5. Role and Permission Summary

This section consolidates only permissions confirmed by the BQ answers and role responsibilities stated in the PDF. It is not a complete screen-level or API-level permission matrix.

| Role | Confirmed responsibilities and permissions | Restrictions / boundaries |
|---|---|---|
| **Super Admin** | Sole role for creating employee accounts, managing user details and assigning/modifying the six roles. Can configure notification-history retention. The PDF describes Super Admin as managing/configuring the complete application. | Other detailed system-administration permissions should be mapped from the approved system requirements; do not infer unrestricted access to every business action beyond the confirmed scope. |
| **Innovation Manager** | View all submissions across towers; override Tower Lead approval/rejection; change employee/team assignments; monitor progress across all towers; view dashboards/reports; manage reminder and notification configurations. | Cannot manage employee accounts or roles under BQ-36. |
| **Tower Lead** | Initial review of submissions in their tower; decides whether a potential duplicate proceeds; approves employee withdrawal requests; can change assignments. PDF also identifies Tower Lead review/approval within the respective tower. | Must provide a reason for rejection. The BQ answers do not define every Tower Lead screen or every data-access boundary. |
| **Employee** | Submit innovations; edit only when modifications are requested; request withdrawal; correct and resubmit rejected innovations; provide manual progress updates when assigned; submit completed work for review when individually assigned. | Submission must include all eight mandatory fields. Attachments are optional. |
| **Project Manager** | View assigned innovations; view progress and completion evidence; approve/reject deadline extensions; conduct final completion review; return work for changes with a mandatory reason; view dashboards/reports. | Cannot change assignments or manage reminder/notification configuration under BQ-37. |
| **Management** | View dashboards/reports; view individual employee records, assignments, progress and performance. | Read-only for individual records; cannot edit them. |

### 5.1 Multiple roles and tower membership

- A user may hold multiple of the six approved roles simultaneously (BQ-35).
- Each employee has exactly one primary technology tower and may have multiple secondary towers (BQ-34).
- A designated Team Lead is a team-coordination responsibility under BQ-13. It is not a seventh system role.
- The exact rules for resolving conflicting permissions when one user holds multiple roles are not yet specified.

### 5.2 Configuration ownership matrix

This matrix separates explicit ownership from generic references to an “administrator”. It does not assign settings to a role merely because that role has broad administrative responsibilities.

| Setting / decision | Configuration ownership established by the BQ answers | Status and boundary |
|---|---|---|
| Reminder schedule (BQ-24) | Innovation Manager has confirmed general authority to manage reminder and notification configurations (BQ-36). | General ownership is confirmed. Whether every schedule field and timing parameter is included should be confirmed in the detailed permission specification. |
| Common schedule across towers/priorities (BQ-25) | Innovation Manager has confirmed general reminder/notification configuration authority (BQ-36). | General ownership is confirmed; setting-level scope should be confirmed. |
| Maximum modification/resubmission attempts (BQ-10) | Not identified. | **Requires confirmation.** BQ-10 says configurable but does not name an approved role. |
| Maximum deadline-extension requests (BQ-16) | Not identified. | **Requires confirmation.** Project Manager decides extension requests (BQ-15); that does not grant configuration authority over the maximum. |
| Progress-update frequency (BQ-19) | Not identified. | **Requires confirmation.** The answer confirms configurability, not the role that changes the frequency. |
| WhatsApp retry count (BQ-27) | Innovation Manager has general notification-configuration authority (BQ-36). | **Setting-level ownership requires confirmation.** Do not assume the general permission automatically covers every retry control. |
| Notification retry interval (BQ-28) | Innovation Manager has general notification-configuration authority (BQ-36). | **Setting-level ownership requires confirmation.** |
| Later escalation recipient(s) (BQ-31) | Innovation Manager has general reminder/notification configuration authority (BQ-36). | **Setting-level ownership requires confirmation.** |
| Calendar-day/working-day mode and holiday calendar (BQ-32) | Not identified. | **Requires confirmation.** |
| System time zone (BQ-33) | Not identified. | **Requires confirmation.** |
| Notification-history retention period (BQ-43) | Super Admin. | **Explicitly confirmed** by BQ-43. |
| Employee account and role administration (BQ-39) | Super Admin only. | **Explicitly confirmed** by BQ-39. This does not establish Super Admin ownership of every other configurable business setting. |

**Boundary rule:** BQ-36 explicitly gives the Innovation Manager the permission to manage reminder and notification configurations. BQ-39 explicitly reserves employee-account and role administration to Super Admin. Neither decision establishes that Super Admin owns all configuration settings, nor does BQ-36 enumerate every individual notification-related parameter. Where a setting-level mapping is not explicit, this register marks it as requiring confirmation.

---

## 6. Workflow and Business Rule Summary

### 6.1 Submission and initial review

1. Employee submits an innovation with all eight mandatory fields.
2. Attachments may be included but are optional.
3. System flags potential duplicates.
4. Tower Lead reviews the submission and decides whether a flagged potential duplicate proceeds.
5. Tower Lead can approve, reject or request modifications as supported by the PDF workflow.
6. Rejection requires a reason.
7. Innovation Manager can override Tower Lead approval or rejection.
8. Employee editing after submission is restricted to cases where a reviewer requests modifications.
9. Rejected innovations may be corrected and resubmitted, subject to the administrator-configured attempt limit.
10. Employee withdrawal is a request and requires Tower Lead approval.

### 6.2 Assignment

- Each innovation is assigned to one employee OR one team, not both simultaneously.
- If assigned to a team, one designated Team Lead coordinates the team and submits progress updates.
- Tower Lead and Innovation Manager can change assignments.
- Assignment changes do not restart the original reminder schedule or deadline. The new assignee receives notifications based on the existing schedule.

### 6.3 Deadline extensions

- Project Manager approves or rejects extension requests.
- The maximum number of extension requests per innovation is configurable; the role authorised to change this setting remains unresolved.
- While an extension request is pending, normal reminders continue against the existing deadline.
- Only overdue escalation is paused until the Project Manager decides.
- The BQ answers do not specify who may submit an extension request or how an approved extension affects every already-scheduled reminder; those details need implementation clarification.

### 6.4 Progress tracking

- Progress-update frequency is configurable; its configuration owner remains unresolved.
- Progress percentage is entered manually by the assigned Employee or designated Team Lead.
- The BQ answers do not define required progress-update fields beyond the manual percentage, nor the permitted percentage increments or validation boundaries.

### 6.5 Completion and final review

1. Assigned Employee or designated Team Lead submits completed work for review.
2. A completion summary/description is mandatory; attachments are optional.
3. Project Manager reviews the evidence.
4. Project Manager may return work for changes and must provide a reason.
5. Project Manager gives final approval.
6. Only after final approval does the innovation become Completed.

### 6.6 Workflow controls requiring careful implementation

- Do not treat “submitted for completion review” as the same status/action as “Completed”.
- Do not treat a pending extension as an approved deadline change.
- Do not restart reminder timing when assignment changes.
- Do not allow the overdue escalation process to continue while an extension request is pending; only that escalation is paused, while normal reminders continue.
- Do not permit submission with missing mandatory fields.
- Do not require supporting attachments at submission or completion.

---

## 7. Notification and Integration Decisions

### 7.1 Channels and providers

| Channel | Confirmed decision | Provider status |
|---|---|---|
| WhatsApp | Supported | Meta WhatsApp Business Cloud API selected |
| Email | Supported | Provider must be configurable; specific provider not selected |
| Automated phone calls | Supported | Provider must be configurable; specific provider not selected |

The three notification channels are stated in the PDF. The provider selections/configurability above come from BQ-44 and BQ-45.

### 7.2 Reminder schedule

The schedule is configurable and uses the PDF's 15-day target-completion example as its initial default. The Day 16 overdue escalation is a separate event after the target deadline, not part of the 15-day target period. One common schedule applies to every tower and priority.

| Timing | Notification | Channel / recipient |
|---|---|---|
| Day 1 | Assignment confirmation | WhatsApp |
| Day 3 | Progress reminder | WhatsApp |
| Day 5 | Follow-up reminder | Email |
| Day 8 | Progress update request | WhatsApp |
| Day 10 | Formal reminder | Email |
| Day 12 | Personal follow-up | Phone call |
| Day 14 | Final reminder | WhatsApp + Email |
| Day 15 | Target deadline notification at the end of the 15-day target-completion period | Manager alert |
| Day 16 | Separate overdue escalation after the target deadline | Employee + Manager |

This is an initial example/default, not an immutable timeline. The 15-day period is the target-completion/reminder period; Day 16 is a separate overdue escalation after that deadline. The schedule is configurable. The configured workday/calendar-day mode, holiday calendar and system time zone are relevant, while their detailed scheduling semantics remain subject to clarification.

### 7.3 Confirmed pre-send checks from the PDF

Before each notification, the system checks:

1. Whether the innovation is already completed.
2. Whether the employee has updated progress.
3. Whether the deadline has been extended.
4. Whether an extension request is pending.
5. Whether the manager has changed the assignment.
6. Whether the notification has already been sent.

If an innovation is completed, all pending reminders must automatically stop.

### 7.4 Failure handling

- WhatsApp is retried first.
- After the configured WhatsApp retry count, email is used as fallback.
- Retry count and retry interval are configurable. Innovation Manager has confirmed general authority to manage reminder and notification configurations (BQ-36), but the precise setting-level ownership of retry count and retry interval requires confirmation.
- If no phone number exists, email is sent and the administrator is alerted. The exact approved role that receives this administrator alert is unresolved; do not assume it is Super Admin.
- If delivery still fails after retries and fallback, both the administrator and responsible manager are alerted, and the failure is logged. The exact approved role that receives the administrator alert is unresolved; do not assume it is Super Admin.
- Later escalation recipient(s) are configurable. Innovation Manager has confirmed general authority to manage reminder and notification configurations (BQ-36), but precise setting-level ownership requires confirmation.
- Notification history retention is configurable by Super Admin.

### 7.5 AI provider boundary

The application architecture must allow a configurable AI provider. This is not confirmation that a runtime AI feature is already approved. Provider choice, AI purpose, features, data permissions, privacy controls, cost controls and human review requirements remain unresolved.

---

## 8. Reporting and Calculation Rules

### 8.1 Confirmed reporting filters

All ten filters are confirmed:

1. Technology Tower
2. Innovation Status
3. Assigned Employee or Team
4. Innovation Category
5. Priority
6. Submission Date Range
7. Deadline Date Range
8. Completion Date Range
9. Employee
10. Project Manager

Management can view individual employee information, assignments, progress and performance but cannot edit those records. Innovation Manager and Project Manager reporting access must follow their confirmed permissions and any applicable record scope.

### 8.2 Confirmed completion-rate calculations

**Overall completion rate**

`Completed innovations ÷ Total submitted innovations × 100`

**Assigned innovation completion rate**

`Completed innovations ÷ Total assigned innovations × 100`

**Tower-wise completion rate**

`Completed innovations within a tower ÷ Total submitted innovations within that tower × 100`

All three calculations are required.

### 8.3 Calculation details still requiring specification

The business answers do not define:
- What to display when a denominator is zero.
- Whether the report is a current snapshot or calculated as of a selected date.
- How cancelled or withdrawn submissions are treated in denominators.
- Whether a resubmission is counted as the same innovation record or as a new submission.
- Whether an innovation reassigned from one employee/team to another affects historical assigned counts.
- How an innovation with a changed tower is attributed in historical tower-wise reports.

These are unresolved calculation semantics and must not be silently assumed.

---

## 9. Confirmed Decisions vs Original PDF Requirements

### 9.1 Requirements explicitly stated in the PDF

The PDF directly establishes or describes:

- Centralised collection of employee innovation ideas.
- Organisation of innovations by technology tower.
- The six named system roles.
- Role-Based Access Control as a requirement.
- Employee submission and permitted-record viewing.
- Tower Lead review of submissions in their tower.
- Innovation Manager monitoring across towers.
- Super Admin management/configuration of the application.
- Management dashboards and consolidated reporting.
- The innovation lifecycle: submission, initial review, approval, assignment, target date, progress, reminders, escalation, completion and reporting.
- Three notification channels: WhatsApp, Email and automated Phone Calls.
- A sample 15-day reminder schedule, explicitly described as an example.
- Administrator configurability of reminder intervals and escalation rules.
- Six pre-send notification checks.
- Stopping pending reminders when an innovation is completed.
- Background job processing, scheduled tasks, task queues, notification services, retry mechanisms, notification logs, escalation rules and event-based processing.
- Security, performance, scalability, reliability, availability, maintainability, auditability and data privacy as NFR topics.
- The proposed 12-table database baseline.
- Preliminary API examples, explicitly not final API decisions.
- Proposed screens for Employee, Tower Lead, Admin and Management.
- Testing areas and deployment preparation topics.
- AI-assisted SDLC use of Claude and ChatGPT, including the need for human review.
- The caution that confidential enterprise data must not be sent to external AI tools without explicit organisational authorisation (as reflected in the documentation review of the PDF).

### 9.2 Additional confirmed business decisions

The following details were added by the BQ process rather than explicitly prescribed by the PDF:

- Restricted post-submission editing.
- Employee withdrawal request and Tower Lead approval.
- Potential-duplicate flagging and Tower Lead disposition.
- Exact eight mandatory submission fields and optional attachment rule.
- Innovation Manager override of Tower Lead approval/rejection.
- Mandatory rejection reason.
- Resubmission after rejection and configurable attempt limit.
- Project Manager as the specific final completion reviewer.
- Exclusive one-employee-or-one-team assignment model.
- Designated Team Lead for a team assignment.
- Tower Lead and Innovation Manager assignment-change authority.
- Project Manager extension approval and configurable extension-request limit.
- Pending-extension reminder/escalation handling.
- No reminder schedule restart after assignment changes.
- Configurable progress-update frequency and manual progress percentage.
- Mandatory completion summary and optional completion attachments.
- Project Manager return-for-changes action with mandatory reason.
- Explicit separation of completion submission and final completion approval.
- PDF sample reminder schedule adopted as initial default.
- One common schedule across towers and priorities.
- WhatsApp-first retry then email fallback.
- Configurable retry count and interval.
- Missing-phone handling and delivery-failure alerts.
- Configurable later escalation recipients.
- Configurable workday/calendar-day calculations, holiday calendar and time zone.
- One primary tower plus multiple secondary towers per user.
- Multiple roles per user.
- Detailed Innovation Manager and Project Manager permission sets.
- Read-only individual employee records for Management.
- Super Admin-only account and role administration.
- Enhanced password and JWT security controls.
- Exact ten reporting filters and three completion-rate formulas.
- Configurable notification-history retention.
- Meta WhatsApp Business Cloud API provider selection.
- Configurable email and telephony providers.
- Configurable runtime AI provider architecture.

### 9.3 PDF examples that are not automatically binding

- The PDF's sample reminder timeline is an example. BQ-24 confirms it as the initial default while preserving configurability.
- The PDF's sample innovation record and sample progress value do not establish the complete mandatory submission schema.
- Preliminary API endpoints are examples, not approved API contracts.
- The PDF's proposed database tables are a baseline for design, not a final approved schema.
- Proposed screens are not a complete approved screen/permission specification.

---

## 10. Unresolved Implementation Details

The 46 business questions are answered, but that does not mean every technical or operational detail is final. The following items remain unresolved unless separately approved.

### 10.1 Authentication and security

- Exact password complexity rules.
- Number of failed login attempts before lockout.
- Lockout duration and unlock procedure.
- JWT access-token lifetime.
- Refresh-token lifetime, rotation, revocation and storage approach.
- Password-expiration interval and reset process.
- Signing-key storage, rotation and environment-specific configuration.
- Whether external identity/SSO integration is required.

### 10.2 Notification operations

- Specific email provider and account.
- Specific telephony/voice provider and account.
- Email retry/fallback behavior beyond the confirmed WhatsApp-to-email fallback.
- Phone-call retry and failure policy.
- WhatsApp template approval, language variants and opt-in/consent requirements.
- Exact notification content, templates and localisation.
- Exact configuration interface and setting-level permissions, including confirmation of ownership for BQ-10, BQ-16, BQ-19, BQ-27, BQ-28, BQ-31, BQ-32 and BQ-33.
- **BQ-29 and BQ-30 administrator-alert recipient:** confirm which of the six approved roles receives the administrator alert in each case. The generic term “administrator” does not establish that the recipient is Super Admin and does not create a seventh role.
- Whether a failed email fallback triggers a further channel or only the confirmed failure alerts.
- Delivery-status callback handling and reconciliation details.

### 10.3 Workflow and assignment

- Who initially performs the assignment after approval is not explicitly settled as a separate decision. BQ-14 confirms who can change assignments, not necessarily every initial assignment action.
- Who sets the first target completion date.
- Who is eligible to request an extension.
- What happens to the schedule after an extension is approved or rejected, beyond BQ-17's pending-request rule.
- Whether Tower Lead or Innovation Manager assignment changes require a reason or approval.
- How team membership is represented and maintained.
- How a Team Lead is selected, replaced or removed.
- How multiple roles interact when a user is both an assignee and a reviewer.
- Exact status catalogue, including whether “Overdue” is a status or a derived flag.
- Exact rules for cancelled/withdrawn innovations after withdrawal approval.

### 10.4 Progress and completion

- Exact progress-update fields and validation rules.
- Whether progress must be monotonic or can decrease.
- Whether progress updates require comments or evidence.
- Whether the completion summary has a length or format requirement.
- Whether completion attachments have file-type/size restrictions.
- What happens after the Project Manager returns work for changes, including resubmission limits and reminder handling.

### 10.5 Reporting

- Zero-denominator handling for completion rates.
- Reporting as-of date and historical snapshot behavior.
- Treatment of withdrawn, cancelled, duplicate, rejected and resubmitted innovations in metrics.
- Historical tower attribution after a tower change.
- Historical assignee attribution after reassignment.
- Exact report export formats and report scheduling, if required.

### 10.6 Data, audit and privacy

- Exact retention duration value and deletion/archive behavior once Super Admin configures retention.
- Whether audit-log retention is the same as notification-history retention. No such equivalence has been confirmed.
- Backup retention, recovery objectives and data archival policy.
- Attachment storage location and access controls.
- Personal-data handling, consent and privacy notice requirements.
- Whether notification payloads or provider responses must be retained in full or in a reduced form.

### 10.7 Technical architecture and deployment

- ASP.NET Core/.NET target version.
- SQL Server version and hosting environment.
- Durable background scheduler/worker choice compatible with ASP.NET Core.
- Whether a separate message broker is justified; no broker is confirmed as mandatory.
- Hosting, environments, CI/CD, monitoring and logging platform.
- Performance, availability, concurrency, backup and recovery targets.
- API versioning and final endpoint/request-response contracts.
- Database schema and relationship details.

### 10.8 Runtime AI

- Whether runtime AI features will actually be enabled in the application.
- Selected AI provider(s), model(s), credentials and provider-switching policy.
- Exact AI use cases and user roles allowed to invoke them.
- Data classification and redaction rules before sending information to an external AI service.
- Human review/approval requirements for AI-generated outputs.
- Audit, cost, rate-limit, retention and failure handling for AI calls.

---

## 11. Suggested Defaults Pending Approval

The following are suggestions for later design discussion only. They are **not confirmed decisions** and must not be implemented as approved business rules without explicit approval.

| Area | Suggested default for discussion | Status |
|---|---|---|
| Zero-denominator completion rate | Display “N/A” when denominator is zero. | Suggested; not approved |
| Progress percentage | Validate within 0–100%. | Suggested; not separately approved |
| Progress update history | Preserve each submitted update with timestamp and actor. | Suggested; confirm detailed audit behavior |
| Extension decision audit | Record requester, decision-maker, decision, reason and timestamps. | Suggested; not approved as a complete schema rule |
| Reassignment audit | Preserve old assignee, new assignee, actor, reason and timestamp. | Suggested; not approved as a complete schema rule |
| Notification deduplication | Use a stable event/schedule identity to prevent duplicate sends. | Suggested technical approach; PDF requires checking whether a notification was already sent |
| Retry safety | Use idempotent delivery tracking where provider capabilities permit. | Suggested technical approach |
| Time-zone storage | Store timestamps consistently and display them in the configured system time zone. | Suggested technical approach; confirm implementation convention |
| Retention expiry | Define whether expired records are deleted, archived or anonymised. | Pending business/legal decision |
| AI integration | Keep runtime AI disabled until use cases, data permissions and provider are explicitly approved. | Suggested safeguard; not a confirmed runtime feature decision |

No suggested default in this section changes or replaces any of the 46 confirmed decisions.

---

## 12. Dependencies and Conflict Analysis

### 12.1 Submission, review and resubmission

- **BQ-01, BQ-08, BQ-09 and BQ-10** must be implemented together. Restricted editing applies after submission; rejection requires a reason; rejected items can be resubmitted; the configured attempt limit must be enforced.
- **BQ-02 and BQ-06** depend on Tower Lead authority. Withdrawal is not an immediate employee action; it is a request awaiting Tower Lead approval.
- **BQ-03 and BQ-06** make the Tower Lead the decision-maker for potential duplicates within the relevant tower. The duplicate flag itself is a system function; the Tower Lead's decision is the business disposition.
- **BQ-07** introduces an override authority above the Tower Lead's decision. The system must preserve the original Tower Lead decision and the Innovation Manager's override as separate history events. This history recommendation is an implementation safeguard, not a separately approved schema.

### 12.2 Assignment and team structure

- **BQ-12 and BQ-13** are complementary: one assignment is either one employee or one team; if it is a team, that team has one designated Team Lead.
- **BQ-14 and BQ-36** align: Tower Lead and Innovation Manager can change assignments, and assignment changes are explicitly included in Innovation Manager permissions.
- **BQ-37** excludes Project Manager assignment changes. Do not grant this permission merely because the Project Manager monitors assigned innovations.
- **BQ-18** depends on BQ-14: a permitted reassignment changes the recipient, but does not reset the original deadline or reminder schedule.
- **BQ-34 and BQ-35** affect authorization. An employee can have multiple tower memberships, and a user may hold multiple roles, but the exact rule for combining role scope with primary/secondary tower scope is not yet specified.

### 12.3 Deadline extension and escalation

- **BQ-15 and BQ-37** align: Project Manager is both the extension decision-maker and has the permission to approve/reject extensions.
- **BQ-10, BQ-16, BQ-19 and BQ-32** confirm configurable settings but do not identify the approved role that owns each setting. Their configuration ownership remains unresolved.
- **BQ-27, BQ-28 and BQ-31** concern notification configuration. BQ-36 confirms the Innovation Manager's general authority to manage reminder and notification configurations, but the exact inclusion of each individual retry/escalation setting in that authority requires confirmation. Do not infer that Super Admin owns these settings solely because some BQ answers used the generic term “administrator”.
- **BQ-17** must not be interpreted as stopping all notifications. Normal reminders continue; only overdue escalation is paused while the extension is pending.
- **BQ-18 and BQ-17** both require the scheduler to use current workflow state before acting. Reassignment does not restart the schedule; a pending extension pauses only overdue escalation.
- **BQ-31** controls later escalation recipients, while **BQ-30** specifically requires administrator and responsible-manager alerts after delivery failure. These are different escalation situations and should not be conflated.

### 12.4 Progress and completion

- **BQ-19 and BQ-20** are consistent: the progress-update frequency is configurable (configuration owner unresolved), while the percentage itself is manually entered by the assigned Employee or designated Team Lead.
- **BQ-21, BQ-22, BQ-23 and BQ-11** define distinct completion stages: submit evidence, Project Manager reviews, Project Manager may return it with a reason, and Project Manager makes the final completion decision.
- Do not mark an innovation Completed merely because the employee/team submitted completion evidence.
- The exact handling of progress and reminders after a Project Manager returns work for changes remains open.

### 12.5 Notifications and integrations

- **BQ-24 and BQ-25** are consistent: one common configurable schedule across towers/priorities, initially based on the 15-day target-completion example; the Day 16 overdue escalation is separate.
- **BQ-26, BQ-27 and BQ-28** are interdependent: WhatsApp retries first, with administrator-configured retry count and interval, then email fallback.
- **BQ-29 and BQ-30** define different failure conditions: missing phone number triggers email plus administrator alert; failure after retries/fallback triggers administrator and responsible-manager alerts plus a log entry. For both BQs, the exact approved role receiving the administrator alert remains unconfirmed. “Administrator” must not be treated as synonymous with Super Admin, and the recipient must be mapped to one of the six approved roles without adding a seventh role.
- **BQ-43** covers notification-history retention. It does not automatically define audit-log, business-record or attachment retention.
- **BQ-44 and BQ-45** establish the WhatsApp provider while keeping email and telephony provider choices configurable. Integration contracts should isolate provider-specific behavior from core workflow logic.
- The PDF's six pre-send checks and stop-on-completion rule remain applicable alongside the new BQ notification decisions.

### 12.6 Roles, reporting and security

- **BQ-36, BQ-37, BQ-38 and BQ-39** must be reflected consistently in the role matrix, UI visibility, API authorization and report access.
- **BQ-35** permits multiple roles, but does not mean all role permissions should be merged without scope checks. Conflict resolution and effective-permission calculation remain open.
- **BQ-33** confirms a configurable system time zone and identifies the scheduling areas that follow it. Detailed rules for date boundaries, time-zone changes and already-scheduled jobs remain open.
- **BQ-38** permits Management to view individual performance records but explicitly prevents editing. This is more specific than the PDF's consolidated dashboard wording.
- **BQ-40** confirms enhanced security controls, but exact numeric policies remain unapproved.
- **BQ-41 and BQ-42** must be aligned: the ten filters should be available where appropriate for the three completion-rate calculations, while respecting each role's data scope.

### 12.7 Completion-rate interpretation

- The overall and tower-wise formulas use submitted innovations as their denominator.
- The assigned-innovation formula uses total assigned innovations as its denominator.
- These are intentionally different denominators and must not be collapsed into one generic completion-rate metric.
- Treatment of withdrawals, cancellations, duplicate submissions, resubmissions and reassignment history remains unresolved and can materially affect the reported rates.

### 12.8 AI and enterprise data

- **BQ-46** confirms configurable AI-provider architecture, not a specific runtime feature.
- The PDF's use of Claude and ChatGPT is primarily for AI-assisted SDLC work. Do not treat that as approval to send live enterprise records to an AI provider.
- Any future runtime AI feature must respect the PDF's confidentiality caution and receive explicit organisational authorisation for the data it processes.

### 12.9 Technology consistency

- The selected React JS, Bootstrap, C#, ASP.NET Core Web API, SQL Server, Entity Framework Core, JWT, RBAC and REST API stack remains fixed.
- Configurable external providers do not authorise changing the core application stack.
- Background processing, durable scheduling and any separate queue remain technical design decisions; the PDF lists concepts but does not mandate a specific product.

### 12.10 Conflicts found

No direct contradiction was identified among the 46 confirmed answers when interpreted together as recorded. The main risks are **unresolved boundary conditions**, not conflicting selections:

1. The PDF says “manager” for final review; BQ-11 identifies Project Manager.
2. The PDF says assignment to employee or team; BQ-12 adds exclusive one-employee-or-one-team assignment.