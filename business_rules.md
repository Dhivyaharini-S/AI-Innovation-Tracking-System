# Business Rules

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `business_rules.md`
**Location in repository:** `docs/01_Requirements/business_rules.md`
**Stage:** Stage 1 – Requirement Analysis
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project"
**Parent documents:** `business_requirements.md` (v0.3), `functional_requirements.md` (v0.1), `non_functional_requirements.md` (v0.1), `user_roles_and_permissions.md` (v0.1)

---

## Document Control

| Item | Details |
|---|---|
| Project Title | AI Innovation Tracking & Automated Follow-up Management System |
| Document Format | Markdown (`.md`) |
| Author | To be completed by the student |
| Reviewer | To be completed |
| Approval Status | Pending |

### Revision History

| Version | Date | Description |
|---|---|---|
| 0.1 | 04-12-2026 | First draft prepared for review |

### Table of Contents

- [About This Document](#about-this-document)
- [1. Innovation Submission Rules](#1-innovation-submission-rules)
- [2. Approval Rules](#2-approval-rules)
- [3. Assignment Rules](#3-assignment-rules)
- [4. Deadline Rules](#4-deadline-rules)
- [5. Progress Update Rules](#5-progress-update-rules)
- [6. Reminder Rules](#6-reminder-rules)
- [7. Overdue Escalation Rules](#7-overdue-escalation-rules)
- [8. Completion Rules](#8-completion-rules)
- [9. Notification Cancellation Rules](#9-notification-cancellation-rules)
- [10. Supporting Information](#10-supporting-information)
- [11. Proposed Rules Register](#11-proposed-rules-register)
- [12. Pending Decisions Register](#12-pending-decisions-register)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Rule Count Summary](#appendix-b-rule-count-summary)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

Business rules describe the **policies and conditions** that the system must follow when it handles an innovation, for example who may approve, when a reminder is sent, and when it must stop. They turn the workflow in PDF §4 and the notification logic in PDF §5 into clear, testable statements.

This document does **not** describe how the system is built. It contains no source code and does not select a backend technology, which is confirmed as ASP.NET Core Web API using C# (BRD C-02, PD-03).

### Three Rule Statuses

Every rule in this document has exactly one of three statuses. They are kept apart on purpose, so that a reader can see what is settled and what is not.

| Status | Meaning | Source | Can it be built now? |
|---|---|---|---|
| **CONFIRMED** | The project PDF states the rule. | PDF section shown in the Basis column | Yes. It matches the primary reference. |
| **PROPOSED** | The rule is **not** worded in the PDF. It is the minimum behaviour needed to deliver a confirmed rule. It is an **assumption** and must be approved. | Derived; listed in [Section 11](#11-proposed-rules-register) | Only after approval. |
| **PENDING** | The PDF does not give enough information, and **no rule exists yet**. The row describes the decision that is needed. No option is chosen in this document. | Listed in [Section 12](#12-pending-decisions-register) | No. A decision is needed first. |

The status words match the type words in the earlier documents: **Confirmed** is the same as *Stated*, **Proposed** is the same as *Derived*, and **Pending** is the same as *Pending*.

### Important Notes

- "Confirmed" means the rule is stated in the project PDF, which is the primary reference. It does not mean that the organisation has signed it off. Final approval is recorded in Appendix C.
- The 15-day reminder and escalation schedule in PDF §5.2 is an **example only**. The PDF says that the administrator must be able to configure intervals and escalation rules. This document therefore treats the schedule as an example (Section 10.1), not as a fixed rule.
- The PDF uses the word "manager" in several steps without naming a role. Rules that depend on it are **PENDING** (PD-06).
- This document does not invent important business policies. Where a policy is missing, the row is **PENDING** and the options in Section 12 are **for discussion only**.

### How to Read a Rule Table

| Column | Meaning |
|---|---|
| **ID** | Unique rule ID in the format `RULE-<CATEGORY>-<NUMBER>`. Within each category, confirmed rules come first, then proposed rules, then pending decisions. |
| **Rule** | The rule. For a pending item the text starts with "Decision needed". |
| **Status** | CONFIRMED, PROPOSED, or PENDING. |
| **Basis** | The PDF section that supports the rule, or the reason for a proposal or a pending decision. |
| **Related Requirements** | The functional requirements (FR) in `functional_requirements.md`. |
| **Assumption / Decision** | For a proposed rule, the assumption (A-xx). For a pending item, the decision (PD-xx). |

### Category Codes

| Section | Category | Code |
|---|---|---|
| 1 | Innovation Submission Rules | `SUB` |
| 2 | Approval Rules | `APR` |
| 3 | Assignment Rules | `ASN` |
| 4 | Deadline Rules | `DLN` |
| 5 | Progress Update Rules | `PRG` |
| 6 | Reminder Rules | `REM` |
| 7 | Overdue Escalation Rules | `ESC` |
| 8 | Completion Rules | `CMP` |
| 9 | Notification Cancellation Rules | `CAN` |

### Identifiers Used from Other Documents

| Identifier | Defined In | Meaning |
|---|---|---|
| BR-xxx | `business_requirements.md` | Business requirement |
| FR-xxx-nnn | `functional_requirements.md` | Functional requirement |
| NFR-xxx-nnn | `non_functional_requirements.md` | Non-functional requirement |
| PRM-xxx-nn | `user_roles_and_permissions.md` | Permission |
| A-01 to A-35, PD-01 to PD-48 | Earlier documents | Existing assumptions and pending decisions |
| A-36 to A-64, PD-49 to PD-56 | This document | New assumptions and pending decisions |

---

## 1. Innovation Submission Rules

**Purpose:** Rules for how employees submit innovation ideas and how a submission starts its life.
**Actors:** Employee, Tower Lead, System
**Source:** PDF §2, §4 Steps 1–2; BRD BR-001 to BR-005; FRD Section 2

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-SUB-01 | Only a logged-in employee can submit an innovation idea. | CONFIRMED | PDF §3.1, §4 Step 1 | FR-SUB-001, FR-AUTH-001 | — |
| RULE-SUB-02 | Every innovation is linked to an IT tower. | CONFIRMED | PDF §1.2 (2), §2 (sample record), §4 Step 2 | FR-SUB-005, FR-TWR-003 | — |
| RULE-SUB-03 | Every innovation has a unique Innovation ID. | CONFIRMED | PDF §2 (sample: INV-1001) | FR-SUB-003 | — |
| RULE-SUB-04 | A submitted innovation goes to the Tower Lead of its tower for review. | CONFIRMED | PDF §4 Step 2 | FR-SUB-007, FR-APR-001 | — |
| RULE-SUB-05 | When the Tower Lead requests modification, the employee can change the submission and submit it again for review. | CONFIRMED | PDF §4 Step 3, §15 (workflow example) | FR-SUB-010, FR-APR-007 | — |
| RULE-SUB-06 | The system records the submitter and the submission date automatically. The employee cannot change them. | PROPOSED | Derived from PDF §2 (Submitted By, Submission Date) | FR-SUB-004 | A-36 |
| RULE-SUB-07 | A submission with missing or invalid required information is not accepted, and the employee is shown what to correct. | PROPOSED | Derived from PDF §7.3 | FR-SUB-006 | A-37 |
| RULE-SUB-08 | An innovation belongs to one tower only. | PROPOSED | Derived from the single Tower field in PDF §2 | FR-SUB-005 | A-11 |
| RULE-SUB-09 | **Decision needed:** Which fields are required, the allowed values for Priority and Status, the Innovation ID format, and the date format. | PENDING | PDF §2 gives sample values only | FR-SUB-002, FR-SUB-003 | PD-05 |
| RULE-SUB-10 | **Decision needed:** Whether the employee selects the tower or the system uses the employee's own tower, and whether an employee can belong to more than one tower. | PENDING | PDF silent | FR-SUB-005, FR-TWR-004 | PD-10 |
| RULE-SUB-11 | **Decision needed:** Attachment rules: file types, size, number of files, and retention. | PENDING | PDF §9.1 names an Attachments table only | FR-SUB-008 | PD-09 |
| RULE-SUB-12 | **Decision needed:** Whether and until which status a submitter can edit or withdraw a submission. | PENDING | PDF §11.1 (preliminary endpoint only) | FR-SUB-011 | PD-22 |
| RULE-SUB-13 | **Decision needed:** Whether roles other than Employee can submit ideas. | PENDING | PDF §3.1 gives submission to Employee only | FR-SUB-001 | PD-42 |
| RULE-SUB-14 | **Decision needed:** How duplicate or similar ideas are handled. | PENDING | PDF silent | FR-SUB-006 | PD-49 |
| RULE-SUB-15 | **Decision needed:** Whether a Tower Lead can submit an idea in their own tower, and who reviews it. | PENDING | PDF silent | FR-TWR-005 | PD-47 |

## 2. Approval Rules

**Purpose:** Rules for how the Tower Lead reviews a submission and what each decision means.
**Actors:** Tower Lead, Employee, System
**Source:** PDF §4 Steps 2–4, §9.1, §15; BRD BR-008 to BR-011; FRD Section 4

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-APR-01 | The Tower Lead of the respective tower reviews each submission. | CONFIRMED | PDF §3.2, §4 Step 2 | FR-APR-001, FR-APR-002, FR-APR-004 | — |
| RULE-APR-02 | The Tower Lead decides to approve, reject, or request modification. | CONFIRMED | PDF §4 Step 3 | FR-APR-003 | — |
| RULE-APR-03 | Only an approved innovation can be assigned. | CONFIRMED | PDF §4 Steps 3–4 | FR-ASN-001, FR-APR-005 | — |
| RULE-APR-04 | Every approval decision is recorded in the approval history. | CONFIRMED | PDF §7.2, §9.1 (Approval_History) | FR-APR-009 | — |
| RULE-APR-05 | A request for modification returns the innovation to the employee. | CONFIRMED | PDF §4 Step 3, §15 | FR-APR-007 | — |
| RULE-APR-06 | Each approval history entry shows the decision, the decision maker, and the date and time. | PROPOSED | Derived from PDF §9.1 | FR-APR-009 | A-38 |
| RULE-APR-07 | A submission receives one decision. A new decision is possible only after the employee resubmits. | PROPOSED | Derived from PDF §4 Step 3 | FR-APR-010 | A-39 |
| RULE-APR-08 | A rejected innovation does not go to assignment. | PROPOSED | Derived from PDF §4 Step 4 (only approved innovations are assigned) | FR-APR-006 | A-40 |
| RULE-APR-09 | **Decision needed:** Whether other manager roles (for example, the Innovation Manager) can approve or reject. | PENDING | PDF §7.2 says "managers" without naming a role | FR-APR-004 | PD-06 |
| RULE-APR-10 | **Decision needed:** Whether a reason or comment is optional or required with a decision, and who can read it. | PENDING | PDF silent | FR-APR-008 | PD-21 |
| RULE-APR-11 | **Decision needed:** What happens after a rejection (for example, whether the employee can resubmit). | PENDING | PDF silent | FR-APR-006 | PD-07 |
| RULE-APR-12 | **Decision needed:** Whether a Tower Lead can approve their own submission. | PENDING | PDF silent | FR-APR-004 | PD-47 |
| RULE-APR-13 | **Decision needed:** Whether there is a time limit for review, and whether the Tower Lead is reminded of pending approvals. | PENDING | PDF §1.1 names pending ideas as a problem but gives no review rule | FR-APR-001 | PD-50 |
| RULE-APR-14 | **Decision needed:** What happens when a tower has no Tower Lead, has more than one, or the Tower Lead is absent. | PENDING | PDF silent | FR-TWR-005 | PD-32 |

## 3. Assignment Rules

**Purpose:** Rules for assigning approved innovations to an employee or a team and for changing an assignment.
**Actors:** Tower Lead (see A-09), authorised manager, System
**Source:** PDF §4 Step 4, §5.3, §12; BRD BR-012, BR-013; FRD Section 5

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-ASN-01 | An approved innovation is assigned to an employee or a team. | CONFIRMED | PDF §4 Step 4, §7.2 | FR-ASN-001, FR-ASN-003 | — |
| RULE-ASN-02 | Assignment details are recorded. | CONFIRMED | PDF §9.1 (Innovation_Assignments) | FR-ASN-004 | — |
| RULE-ASN-03 | A manager can change an assignment, and the system checks for an assignment change before sending notifications. | CONFIRMED | PDF §5.3 (check e) | FR-ASN-006, FR-NTF-014 | — |
| RULE-ASN-04 | The Tower Lead of the innovation's tower assigns approved innovations. | PROPOSED | PDF §12 (Assign Innovation screen in the Tower Lead Portal) | FR-ASN-002 | A-09 |
| RULE-ASN-05 | The assignee must be an active user. | PROPOSED | Derived from FR-AUTH-009 (a deactivated user cannot log in) | FR-ASN-003 | A-41 |
| RULE-ASN-06 | Each assignment change records the previous assignee, the new assignee, who changed it, and when. | PROPOSED | Derived from PDF §9.1 | FR-ASN-006 | A-42 |
| RULE-ASN-07 | After assignment, the status becomes Assigned, the innovation is shown to the assignee, and the reminder schedule is created. | PROPOSED | Derived from PDF §4 Steps 4–7 | FR-ASN-005, FR-NTF-008 | A-43 |
| RULE-ASN-08 | **Decision needed:** Which roles other than the Tower Lead can assign or change an assignment. | PENDING | PDF §5.3 says "manager" without naming a role | FR-ASN-002, FR-ASN-006 | PD-06 |
| RULE-ASN-09 | **Decision needed:** How a team assignment works: who is accountable, who updates progress, and who receives reminders. | PENDING | PDF §4 Step 4 says "employee or team" only | FR-ASN-008 | PD-17 |
| RULE-ASN-10 | **Decision needed:** Whether the assignee must belong to the same tower as the innovation. | PENDING | PDF silent | FR-ASN-003 | PD-51 |
| RULE-ASN-11 | **Decision needed:** Whether the assignee can be the same person as the submitter or the approver. | PENDING | PDF silent | FR-ASN-003 | PD-47 |
| RULE-ASN-12 | **Decision needed:** What happens to an assignment when the assignee changes role or tower, leaves, or is deactivated. | PENDING | PDF silent | FR-AUTH-009 | PD-48 |

## 4. Deadline Rules

**Purpose:** Rules for target completion dates, deadline monitoring, extensions, and the meaning of overdue.
**Actors:** Authorised manager, Employee, System
**Source:** PDF §4 Steps 5, 7, 8, §5.3; BRD BR-014 to BR-017; FRD Section 6

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-DLN-01 | Every assigned innovation has a target completion date. | CONFIRMED | PDF §2, §4 Step 5 | FR-DLN-001 | — |
| RULE-DLN-02 | The system tracks target completion dates and monitors pending activities against them. | CONFIRMED | PDF §4 Step 7, §7.2 | FR-DLN-003, FR-DLN-004 | — |
| RULE-DLN-03 | Deadline monitoring runs in the background. A user does not need to be logged in. | CONFIRMED | PDF §5.4 | FR-DLN-004 | — |
| RULE-DLN-04 | An innovation that is not completed within its defined timeline is overdue and is escalated. | CONFIRMED | PDF §1.2 (8), §4 Step 8, §5.2 (Day 16), §12 | FR-DLN-005, FR-ESC-001 | — |
| RULE-DLN-05 | A deadline can be extended. Before sending a notification, the system checks whether the deadline was extended and whether an extension request is pending. | CONFIRMED | PDF §5.3 (checks c, d) | FR-DLN-006, FR-DLN-007 | — |
| RULE-DLN-06 | The target completion date must be a valid calendar date. | PROPOSED | Derived from PDF §2 | FR-DLN-002 | A-44 |
| RULE-DLN-07 | An employee can submit an extension request for an innovation assigned to them. | PROPOSED | Derived from PDF §5.3 (check d) | FR-DLN-006 | A-45 |
| RULE-DLN-08 | When an extension is approved, the target date is updated, and the previous date and the decision are kept in the history. | PROPOSED | Derived from PDF §5.3 (check c) | FR-DLN-007 | A-46 |
| RULE-DLN-09 | After a deadline change, later reminders and escalation checks use the new target date. | PROPOSED | Derived from PDF §5.3 (check c) | FR-DLN-008 | A-47 |
| RULE-DLN-10 | An overdue innovation stays overdue and tracked until it is completed or its deadline is extended. | PROPOSED | Derived from PDF §5.3 (reminders stop only on completion) | FR-DLN-005 | A-48 |
| RULE-DLN-11 | **Decision needed:** Which role sets the target completion date. | PENDING | PDF §4 Step 5 does not name the actor | FR-DLN-001 | PD-06 |
| RULE-DLN-12 | **Decision needed:** Date rules: whether a past date is allowed, any maximum duration, the cut-off time on the target date, and the difference between "delayed" and "overdue". | PENDING | PDF §1.2 (8) uses both words without a definition | FR-DLN-002, FR-DLN-005 | PD-25 |
| RULE-DLN-13 | **Decision needed:** Whether there is a standard, default, or maximum duration, and whether Priority affects it. | PENDING | PDF §5.2 uses 15 days as an assumed example only | FR-DLN-001 | PD-52 |
| RULE-DLN-14 | **Decision needed:** The extension process: who decides, whether a reason is required, and how many extensions are allowed. | PENDING | PDF §5.3 names extensions without a process | FR-DLN-006, FR-DLN-007 | PD-11 |
| RULE-DLN-15 | **Decision needed:** How weekends and holidays are treated when counting days. | PENDING | PDF silent | FR-DLN-004 | PD-29 |
| RULE-DLN-16 | **Decision needed:** The time zone used for deadlines. | PENDING | PDF silent (proposed UTC storage in A-29) | FR-DLN-004 | PD-16 |

## 5. Progress Update Rules

**Purpose:** Rules for how assigned employees report progress and how progress is recorded.
**Actors:** Employee (assignee), System
**Source:** PDF §2, §4 Step 6, §9.1; BRD BR-018 to BR-020; FRD Section 7

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-PRG-01 | The assigned employee updates the progress of the innovation regularly. | CONFIRMED | PDF §3.1, §4 Step 6 | FR-PRG-001, FR-PRG-004 | — |
| RULE-PRG-02 | Every innovation shows its status and progress percentage. | CONFIRMED | PDF §2 (Status: In Progress, Progress: 40%) | FR-PRG-002 | — |
| RULE-PRG-03 | Every progress update is recorded. | CONFIRMED | PDF §9.1 (Innovation_Updates) | FR-PRG-003 | — |
| RULE-PRG-04 | Before sending a notification, the system checks whether the employee has updated the progress. | CONFIRMED | PDF §5.3 (check b) | FR-PRG-006, FR-NTF-014 | — |
| RULE-PRG-05 | Progress is a percentage from 0 to 100. | PROPOSED | Derived from PDF §2 (Progress: 40%) | FR-PRG-005 | A-49 |
| RULE-PRG-06 | Earlier progress updates are kept and are never overwritten. | PROPOSED | Derived from PDF §9.1 | FR-PRG-003 | A-50 |
| RULE-PRG-07 | The date and time of the latest progress update are stored. | PROPOSED | Derived from PDF §5.3 (check b) | FR-PRG-006 | A-51 |
| RULE-PRG-08 | Reaching 100% progress does not by itself complete the innovation. Completion needs the manager's verification (see RULE-CMP). | PROPOSED | Derived from PDF §4 Steps 9–10 | FR-PRG-007, FR-PRG-008 | A-52 |
| RULE-PRG-09 | Progress updates are accepted while the innovation is overdue, until it is completed. | PROPOSED | Derived from PDF §5.3 | FR-PRG-001 | A-53 |
| RULE-PRG-10 | **Decision needed:** How often an update is expected ("regularly") and what happens when updates are missed. | PENDING | PDF §4 Step 6 gives no frequency | FR-PRG-001 | PD-23 |
| RULE-PRG-11 | **Decision needed:** What a progress update contains (percentage, comment, attachment), whether progress can decrease, and whether 100% is required before review. | PENDING | PDF §2 shows percentage and status only | FR-PRG-005, FR-PRG-007 | PD-23 |
| RULE-PRG-12 | **Decision needed:** Who updates progress for a team assignment. | PENDING | PDF silent | FR-PRG-004 | PD-17 |

## 6. Reminder Rules

**Purpose:** Rules for automated WhatsApp, Email, and phone call reminders, including the checks before sending.
**Actors:** System, Super Admin, Employee, manager
**Source:** PDF §5; BRD BR-033 to BR-041; FRD Section 8

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-REM-01 | Automated reminders are sent through three channels: WhatsApp, Email, and automated phone calls. | CONFIRMED | PDF §5.1 | FR-NTF-001 | — |
| RULE-REM-02 | The notification process runs in the background. An employee does not need to be logged in. | CONFIRMED | PDF §5.4 | FR-NTF-003 | — |
| RULE-REM-03 | The administrator can configure reminder intervals and escalation rules. The 15-day schedule in the PDF is an example only. | CONFIRMED | PDF §5.2 | FR-NTF-007, FR-NTF-009 | — |
| RULE-REM-04 | Before every notification, the system verifies: (a) the innovation is already completed; (b) the employee has updated progress; (c) the deadline has been extended; (d) an extension request is pending; (e) the manager has changed the assignment; (f) the notification has already been sent. | CONFIRMED | PDF §5.3 | FR-NTF-014 | — |
| RULE-REM-05 | A notification that has already been sent is not sent again. | CONFIRMED | PDF §5.3 (check f) | FR-NTF-016 | — |
| RULE-REM-06 | Every notification is recorded in the notification history. | CONFIRMED | PDF §5.4, §7.2, §9.1 (Notification_Logs) | FR-NTF-017 | — |
| RULE-REM-07 | A failed notification is retried (retry mechanism). | CONFIRMED | PDF §5.4 | FR-NTF-018 | — |
| RULE-REM-08 | In the example schedule, reminders go to the assigned employee. The deadline notification goes to the manager as a Manager Alert, and the overdue escalation goes to the employee and the manager. | CONFIRMED | PDF §5.2 (example schedule) | FR-NTF-010, FR-ESC-003 | — |
| RULE-REM-09 | In the example schedule, "Day n" is counted from the assignment date. | PROPOSED | PDF §5.2 (Day 1 is the Assignment Confirmation) | FR-NTF-008 | A-12 |
| RULE-REM-10 | Reminders are scheduled only when an innovation has both an assignee and a target completion date. | PROPOSED | Derived from PDF §4 Steps 4–7 | FR-NTF-008 | A-54 |
| RULE-REM-11 | A message sent through an external channel contains only the Innovation ID, the title, the deadline, and the required action. | PROPOSED | Derived from PDF §21 Rule 8 | FR-NTF-011 | A-28 |
| RULE-REM-12 | A failure on one channel does not stop notifications on the other channels. | PROPOSED | Derived from PDF §5.1 | FR-NTF-001 | A-55 |
| RULE-REM-13 | All scheduled times use one time basis: stored in UTC and shown in the organisation's time zone. | PROPOSED | Derived from PDF §5.2 | FR-NTF-008 | A-29 |
| RULE-REM-14 | **Decision needed:** Action when the employee has updated progress (check b): for example send as planned, skip, or delay the reminder. | PENDING | PDF §5.3 lists the check but not the action | FR-NTF-014 | PD-12 |
| RULE-REM-15 | **Decision needed:** Action when the deadline has been extended (check c): for example recalculate the schedule or cancel remaining reminders. | PENDING | PDF §5.3 lists the check but not the action | FR-NTF-014, FR-DLN-008 | PD-12 |
| RULE-REM-16 | **Decision needed:** Action when an extension request is pending (check d): for example hold or continue reminders. | PENDING | PDF §5.3 lists the check but not the action | FR-NTF-014 | PD-12 |
| RULE-REM-17 | **Decision needed:** Action when the manager has changed the assignment (check e): for example stop reminders for the previous assignee and schedule them for the new one. | PENDING | PDF §5.3 lists the check but not the action | FR-NTF-014, FR-ASN-006 | PD-12 |
| RULE-REM-18 | **Decision needed:** Whether reminder rules are the same for all innovations or can differ by tower, priority, or innovation. | PENDING | PDF §5.2 gives one example schedule | FR-NTF-008 | PD-29 |
| RULE-REM-19 | **Decision needed:** Whether weekends and holidays are skipped. | PENDING | PDF silent | FR-NTF-008 | PD-29 |
| RULE-REM-20 | **Decision needed:** Consent for WhatsApp and phone calls, allowed contact hours, time zone, source of contact details, and what to do when contact details are missing. | PENDING | PDF §5.1 names the channels only | FR-NTF-012, FR-NTF-013 | PD-16 |
| RULE-REM-21 | **Decision needed:** Message content, templates, language, the phone call script, and the events that trigger notifications besides the example schedule. | PENDING | PDF §5.2 gives notification names only | FR-NTF-011 | PD-28 |
| RULE-REM-22 | **Decision needed:** Retry rules: number of attempts, interval, use of another channel, and the action when all channels fail. | PENDING | PDF §5.4 requires retry without rules | FR-NTF-018 | PD-13 |
| RULE-REM-23 | **Decision needed:** What happens to notifications missed while the system is down: send late, skip, or reschedule. | PENDING | PDF silent | FR-NTF-008 | PD-39 |
| RULE-REM-24 | **Decision needed:** Who receives reminders for a team assignment. | PENDING | PDF silent | FR-NTF-008 | PD-17 |
| RULE-REM-25 | **Decision needed:** Which role receives the manager alert. | PENDING | PDF §5.2 says "Manager" without naming a role | FR-NTF-010 | PD-06 |

## 7. Overdue Escalation Rules

**Purpose:** Rules for escalating innovations that are not completed within their timeline.
**Actors:** System, Super Admin, Employee, responsible manager
**Source:** PDF §4 Step 8, §5.2, §9.1; BRD BR-024 to BR-026; FRD Section 9

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-ESC-01 | If the employee does not complete the assigned activity within the defined timeline, the system escalates the issue to the responsible manager. | CONFIRMED | PDF §4 Step 8 | FR-ESC-001, FR-ESC-002 | — |
| RULE-ESC-02 | The administrator can configure escalation rules. | CONFIRMED | PDF §5.2 | FR-ESC-004 | — |
| RULE-ESC-03 | In the example schedule, the Day 15 deadline notification is a Manager Alert, and the Day 16 overdue escalation goes to the employee and the manager. | CONFIRMED | PDF §5.2 (example schedule) | FR-NTF-010, FR-ESC-003 | — |
| RULE-ESC-04 | Every escalation is recorded in the escalation log. | CONFIRMED | PDF §9.1 (Escalation_Logs) | FR-ESC-005 | — |
| RULE-ESC-05 | The checks before sending apply to escalation notifications, and escalation stops when the innovation is completed. | CONFIRMED | PDF §5.3 ("every notification", "all pending reminders") | FR-ESC-006, FR-NTF-014 | — |
| RULE-ESC-06 | Overdue innovations appear in the overdue lists, the dashboard, and the overdue reports. | CONFIRMED | PDF §7.2, §12 (Overdue Innovations) | FR-ESC-008, FR-DSH-006, FR-RPT-005 | — |
| RULE-ESC-07 | An innovation becomes Overdue when its target date has passed and it is not completed. The exact cut-off time is decided in PD-25. | PROPOSED | Derived from PDF §4 Step 8 and §12 | FR-DLN-005 | A-56 |
| RULE-ESC-08 | Each escalation record shows the innovation, the recipients, the channel, the date and time, and the outcome. | PROPOSED | Derived from PDF §9.1 | FR-ESC-005 | A-57 |
| RULE-ESC-09 | **Decision needed:** Which role is the "responsible manager". | PENDING | PDF §4 Step 8 does not name the role | FR-ESC-002 | PD-06 |
| RULE-ESC-10 | **Decision needed:** Escalation levels, whether escalation repeats, who receives later escalations, what response is expected, and whether Management is informed. | PENDING | PDF §5.2 shows one escalation step only | FR-ESC-007 | PD-27 |
| RULE-ESC-11 | **Decision needed:** Escalation when an extension request is pending, the deadline was extended, or the assignment changed. | PENDING | PDF §5.3 lists the checks but not the action | FR-ESC-010 | PD-12 |
| RULE-ESC-12 | **Decision needed:** Who can view the escalation history. | PENDING | PDF silent | FR-ESC-009 | PD-30 |

## 8. Completion Rules

**Purpose:** Rules for how an innovation is submitted for final review and marked Completed.
**Actors:** Employee (assignee), manager, System
**Source:** PDF §4 Steps 9–11, §5.3, §15; BRD BR-021 to BR-023; FRD Section 7

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-CMP-01 | The assigned employee submits the completed innovation for review. | CONFIRMED | PDF §4 Step 9 | FR-PRG-007 | — |
| RULE-CMP-02 | The manager verifies the implementation and marks the innovation as Completed. | CONFIRMED | PDF §4 Step 10 | FR-PRG-008 | — |
| RULE-CMP-03 | When an innovation is completed, all pending reminders stop automatically. | CONFIRMED | PDF §5.3 | FR-NTF-015, FR-PRG-008 | — |
| RULE-CMP-04 | Completed innovations are counted in the completed-innovation count and in completion rates. | CONFIRMED | PDF §4 Step 11, §12 | FR-DSH-004, FR-RPT-002 | — |
| RULE-CMP-05 | After the manager's review, the innovation is closed. | CONFIRMED | PDF §15 (workflow example: Manager Review, Close Innovation) | FR-PRG-008 | — |
| RULE-CMP-06 | An innovation is not Completed until the manager marks it Completed. Submitting it for review, or reaching 100% progress, does not complete it. | PROPOSED | Derived from PDF §4 Steps 9–10 | FR-PRG-007, FR-PRG-008 | A-58 |
| RULE-CMP-07 | The system records the completion date and who verified the innovation. | PROPOSED | Derived from PDF §4 Step 10 | FR-PRG-008 | A-59 |
| RULE-CMP-08 | An overdue innovation can still be submitted for review and completed. Escalation stops when it is completed. | PROPOSED | Derived from PDF §5.3 | FR-PRG-007, FR-ESC-006 | A-60 |
| RULE-CMP-09 | **Decision needed:** Which role performs the final review. | PENDING | PDF §4 Step 10 says "manager" without naming a role | FR-PRG-008 | PD-06 |
| RULE-CMP-10 | **Decision needed:** What happens when the final review is not satisfactory. | PENDING | PDF silent | FR-PRG-009 | PD-08 |
| RULE-CMP-11 | **Decision needed:** What evidence or criteria the manager needs before marking an innovation Completed. | PENDING | PDF silent | FR-PRG-008 | PD-53 |
| RULE-CMP-12 | **Decision needed:** Whether a completed, rejected, or closed innovation can be reopened, and by whom. | PENDING | PDF silent | FR-PRG-008 | PD-54 |
| RULE-CMP-13 | **Decision needed:** Whether completion after the target date is reported separately (on-time and late completion). | PENDING | PDF §4 Step 11 names "performance reports" without a definition | FR-RPT-004 | PD-14 |
| RULE-CMP-14 | **Decision needed:** Whether a completed innovation can still be edited. | PENDING | PDF silent | FR-SUB-011 | PD-22 |
| RULE-CMP-15 | **Decision needed:** Whether the employee and the submitter are notified of the final review outcome. | PENDING | PDF silent | FR-NTF-011 | PD-28 |

## 9. Notification Cancellation Rules

**Purpose:** Rules for when pending notifications must be stopped, skipped, or kept.
**Actors:** System
**Source:** PDF §5.3; BRD BR-023, BR-038, BR-039; FRD FR-NTF-014 to 016

| ID | Rule | Status | Basis | Related Requirements | Assumption / Decision |
|---|---|---|---|---|---|
| RULE-CAN-01 | If the innovation is completed, all pending reminders stop automatically. | CONFIRMED | PDF §5.3 | FR-NTF-015 | — |
| RULE-CAN-02 | A notification that has already been sent is not sent again. | CONFIRMED | PDF §5.3 (check f) | FR-NTF-016 | — |
| RULE-CAN-03 | Pending escalations and pending retries of a completed innovation are also cancelled. | PROPOSED | Derived from PDF §5.3 ("all pending reminders") | FR-ESC-006, FR-NTF-015 | A-61 |
| RULE-CAN-04 | Every cancelled notification is recorded with the reason (for example, innovation completed). | PROPOSED | Derived from PDF §5.4 (notification logs) | FR-NTF-017 | A-62 |
| RULE-CAN-05 | A cancellation applies to notifications that are not yet sent. Notifications already sent are not recalled. | PROPOSED | Derived from PDF §5.3 | FR-NTF-015 | A-63 |
| RULE-CAN-06 | No reminders are created for an innovation that is rejected or not yet assigned. | PROPOSED | Derived from PDF §4 Steps 3–7 | FR-NTF-008 | A-64 |
| RULE-CAN-07 | **Decision needed:** What happens to remaining reminders when the employee updates progress. | PENDING | PDF §5.3 (check b), action not stated | FR-NTF-014 | PD-12 |
| RULE-CAN-08 | **Decision needed:** What happens to remaining reminders when the deadline is extended. | PENDING | PDF §5.3 (check c), action not stated | FR-DLN-008 | PD-12 |
| RULE-CAN-09 | **Decision needed:** What happens to reminders while an extension request is pending. | PENDING | PDF §5.3 (check d), action not stated | FR-NTF-014 | PD-12 |
| RULE-CAN-10 | **Decision needed:** What happens to the previous assignee's remaining reminders, and to the schedule of the new assignee, when the assignment changes. | PENDING | PDF §5.3 (check e), action not stated | FR-ASN-006 | PD-12 |
| RULE-CAN-11 | **Decision needed:** Whether reminders restart when a final review is not satisfactory or a closed innovation is reopened. | PENDING | PDF silent | FR-PRG-009 | PD-08 |
| RULE-CAN-12 | **Decision needed:** Whether an assigned innovation can be put on hold or cancelled before completion, by whom, and that reminders stop in that case. | PENDING | PDF silent | FR-NTF-015 | PD-56 |
| RULE-CAN-13 | **Decision needed:** What happens to reminders when the assignee changes role or tower, leaves, or is deactivated. | PENDING | PDF silent | FR-AUTH-009 | PD-48 |
| RULE-CAN-14 | **Decision needed:** Whether an authorised user can pause or stop reminders for one innovation manually. | PENDING | PDF silent | FR-NTF-007 | PD-55 |

---

## 10. Supporting Information

### 10.1 Example Reminder and Escalation Schedule (from PDF §5.2)

> **This is an example only. It is not a fixed rule.** It assumes that an employee has been given 15 days to complete an innovation activity. The administrator must be able to configure reminder intervals and escalation rules (RULE-REM-03, RULE-ESC-02). Counting "Day n" from the assignment date is a proposal (RULE-REM-09, A-12).

| Timeline | Notification | Channel | Status |
|---|---|---|---|
| Day 1 | Assignment Confirmation | WhatsApp | Example |
| Day 3 | Progress Reminder | WhatsApp | Example |
| Day 5 | Follow-up Reminder | Email | Example |
| Day 8 | Progress Update Request | WhatsApp | Example |
| Day 10 | Formal Reminder | Email | Example |
| Day 12 | Personal Follow-up | Phone Call | Example |
| Day 14 | Final Reminder | WhatsApp + Email | Example |
| Day 15 | Deadline Notification | Manager Alert | Example |
| Day 16 | Overdue Escalation | Employee + Manager | Example |

### 10.2 The Six Checks Before Sending a Notification (PDF §5.3)

The PDF confirms that the six checks must be done before every notification. It states the **action** for only two of them: completed innovations stop all reminders, and a notification already sent is not sent again. The actions for the other four checks are **pending** (PD-12).

| Check in PDF §5.3 | Rule that confirms the check | Rule that defines the action |
|---|---|---|
| (a) Is the innovation already completed? | RULE-REM (all six checks): RULE-REM-04 | RULE-CAN-01 (**confirmed**: stop all pending reminders) |
| (b) Has the employee updated the progress? | RULE-PRG-04 | RULE-REM-14 (**pending**, PD-12) |
| (c) Has the deadline been extended? | RULE-DLN-05 | RULE-REM-15 (**pending**, PD-12) |
| (d) Is an extension request pending? | RULE-DLN-05 | RULE-REM-16 (**pending**, PD-12) |
| (e) Has the manager changed the assignment? | RULE-ASN-03 | RULE-REM-17 (**pending**, PD-12) |
| (f) Has the notification already been sent? | RULE-REM-05 | RULE-REM-05 (**confirmed**: do not send again) |

### 10.3 Indicative Innovation Status Lifecycle

This diagram shows how the statuses could change as the rules above are applied. It is **indicative**. The status names are placeholders (A-10, PD-05). The transitions follow the PDF workflow in §4, except the two marked as pending. The treatment of Overdue as a status is taken from the earlier indicative list in `functional_requirements.md`, and the final model is part of PD-05 and PD-25.

```mermaid
stateDiagram-v2
    state "Modification Requested" as ModReq
    state "In Progress" as InProgress
    state "Submitted for Review" as InReview
    [*] --> Submitted : Employee submits
    Submitted --> Approved : Tower Lead approves
    Submitted --> ModReq : Tower Lead requests modification
    Submitted --> Rejected : Tower Lead rejects
    ModReq --> Submitted : Employee resubmits
    Approved --> Assigned : Assigned with a target date
    Assigned --> InProgress : Progress updates start
    InProgress --> InReview : Employee submits completed work
    InReview --> Completed : Manager verifies
    InReview --> InProgress : Not satisfactory - pending PD-08
    Assigned --> Overdue : Target date passes
    InProgress --> Overdue : Target date passes
    Overdue --> InProgress : Deadline extended
    Overdue --> InReview : Employee submits completed work
    Completed --> [*]
    Rejected --> [*] : Next step pending PD-07
```

---

## 11. Proposed Rules Register

Proposed rules are **assumptions**. They are not stated in the PDF. Please confirm, change, or remove each one. Until confirmed, they are not treated as agreed business policy.

### 11.1 New Assumptions

| ID | Proposed Rule | Reason | Rule |
|---|---|---|---|
| A-36 | The system records the submitter and the submission date automatically. The employee cannot change them. | Derived from PDF §2 (Submitted By, Submission Date) | RULE-SUB-06 |
| A-37 | A submission with missing or invalid required information is not accepted, and the employee is shown what to correct. | Derived from PDF §7.3 | RULE-SUB-07 |
| A-38 | Each approval history entry shows the decision, the decision maker, and the date and time. | Derived from PDF §9.1 | RULE-APR-06 |
| A-39 | A submission receives one decision. A new decision is possible only after the employee resubmits. | Derived from PDF §4 Step 3 | RULE-APR-07 |
| A-40 | A rejected innovation does not go to assignment. | Derived from PDF §4 Step 4 (only approved innovations are assigned) | RULE-APR-08 |
| A-41 | The assignee must be an active user. | Derived from FR-AUTH-009 (a deactivated user cannot log in) | RULE-ASN-05 |
| A-42 | Each assignment change records the previous assignee, the new assignee, who changed it, and when. | Derived from PDF §9.1 | RULE-ASN-06 |
| A-43 | After assignment, the status becomes Assigned, the innovation is shown to the assignee, and the reminder schedule is created. | Derived from PDF §4 Steps 4–7 | RULE-ASN-07 |
| A-44 | The target completion date must be a valid calendar date. | Derived from PDF §2 | RULE-DLN-06 |
| A-45 | An employee can submit an extension request for an innovation assigned to them. | Derived from PDF §5.3 (check d) | RULE-DLN-07 |
| A-46 | When an extension is approved, the target date is updated, and the previous date and the decision are kept in the history. | Derived from PDF §5.3 (check c) | RULE-DLN-08 |
| A-47 | After a deadline change, later reminders and escalation checks use the new target date. | Derived from PDF §5.3 (check c) | RULE-DLN-09 |
| A-48 | An overdue innovation stays overdue and tracked until it is completed or its deadline is extended. | Derived from PDF §5.3 (reminders stop only on completion) | RULE-DLN-10 |
| A-49 | Progress is a percentage from 0 to 100. | Derived from PDF §2 (Progress: 40%) | RULE-PRG-05 |
| A-50 | Earlier progress updates are kept and are never overwritten. | Derived from PDF §9.1 | RULE-PRG-06 |
| A-51 | The date and time of the latest progress update are stored. | Derived from PDF §5.3 (check b) | RULE-PRG-07 |
| A-52 | Reaching 100% progress does not by itself complete the innovation. Completion needs the manager's verification (see RULE-CMP). | Derived from PDF §4 Steps 9–10 | RULE-PRG-08 |
| A-53 | Progress updates are accepted while the innovation is overdue, until it is completed. | Derived from PDF §5.3 | RULE-PRG-09 |
| A-54 | Reminders are scheduled only when an innovation has both an assignee and a target completion date. | Derived from PDF §4 Steps 4–7 | RULE-REM-10 |
| A-55 | A failure on one channel does not stop notifications on the other channels. | Derived from PDF §5.1 | RULE-REM-12 |
| A-56 | An innovation becomes Overdue when its target date has passed and it is not completed. The exact cut-off time is decided in PD-25. | Derived from PDF §4 Step 8 and §12 | RULE-ESC-07 |
| A-57 | Each escalation record shows the innovation, the recipients, the channel, the date and time, and the outcome. | Derived from PDF §9.1 | RULE-ESC-08 |
| A-58 | An innovation is not Completed until the manager marks it Completed. Submitting it for review, or reaching 100% progress, does not complete it. | Derived from PDF §4 Steps 9–10 | RULE-CMP-06 |
| A-59 | The system records the completion date and who verified the innovation. | Derived from PDF §4 Step 10 | RULE-CMP-07 |
| A-60 | An overdue innovation can still be submitted for review and completed. Escalation stops when it is completed. | Derived from PDF §5.3 | RULE-CMP-08 |
| A-61 | Pending escalations and pending retries of a completed innovation are also cancelled. | Derived from PDF §5.3 ("all pending reminders") | RULE-CAN-03 |
| A-62 | Every cancelled notification is recorded with the reason (for example, innovation completed). | Derived from PDF §5.4 (notification logs) | RULE-CAN-04 |
| A-63 | A cancellation applies to notifications that are not yet sent. Notifications already sent are not recalled. | Derived from PDF §5.3 | RULE-CAN-05 |
| A-64 | No reminders are created for an innovation that is rejected or not yet assigned. | Derived from PDF §4 Steps 3–7 | RULE-CAN-06 |

### 11.2 Existing Assumptions Used by Proposed Rules

| Existing Assumption | Used by Proposed Rule |
|---|---|
| A-09 | RULE-ASN-04 |
| A-11 | RULE-SUB-08 |
| A-12 | RULE-REM-09 |
| A-28 | RULE-REM-11 |
| A-29 | RULE-REM-13 |

---

## 12. Pending Decisions Register

This register lists every decision that a **PENDING** rule depends on (33 decisions). PD-49 to PD-56 are new in this document. The other decisions were raised in earlier documents.

The "Options for Discussion" column lists possible choices to help the decision. **No option is chosen, recommended, or applied in this document.** The organisation, with the instructor's guidance, makes each decision.

| ID | Decision Needed | Options for Discussion (no option is chosen) | Rules Affected | Status |
|---|---|---|---|---|
| PD-05 | Innovation fields, required fields, allowed values for Priority and Status, ID format, and date format. | Use the PDF sample record (ID, title, tower, submitted by, assigned to, dates, priority, status, progress) as the starting list, then confirm required fields and allowed values. | RULE-SUB-09 | Open |
| PD-06 | Which role performs each "manager" step: approval, assignment, setting the deadline, deciding extensions, final review, receiving manager alerts, and receiving escalation. | (a) Tower Lead only; (b) Tower Lead plus Innovation Manager; (c) different roles for different steps. Needed separately for each step. | RULE-APR-09, RULE-ASN-08, RULE-DLN-11, RULE-REM-25, RULE-ESC-09, RULE-CMP-09 | Open |
| PD-07 | What happens after a rejection. | (a) Rejection is final; (b) the employee may revise and resubmit the same record; (c) the employee may submit a new idea. | RULE-APR-11 | Open |
| PD-08 | What happens when the final review is not satisfactory. | (a) The innovation returns to In Progress with comments; (b) the completion is rejected and the innovation is closed; (c) another defined outcome. | RULE-CMP-10, RULE-CAN-11 | Open |
| PD-09 | Attachment rules: file types, size, number of files, and retention. | Define the rules, or decide that attachments are not needed. | RULE-SUB-11 | Open |
| PD-10 | Tower selection, employees in more than one tower, and whether administrators can add or change towers. | (a) The employee selects the tower; (b) the tower defaults to the employee's own tower; and decide on multiple towers and tower changes. | RULE-SUB-10 | Open |
| PD-11 | The extension process: who decides, whether a reason is required, and the number of extensions allowed. | Define the deciding role (for example, Tower Lead, Innovation Manager, or Project Manager), whether a reason is required, and any limit. | RULE-DLN-14 | Open |
| PD-12 | The action for each pre-send check result: progress updated, deadline extended, extension request pending, assignment changed. | For each check: send as planned; skip this reminder; delay this reminder; cancel the remaining reminders; or recalculate the schedule. | RULE-REM-14, RULE-REM-15, RULE-REM-16, RULE-REM-17, RULE-ESC-11, RULE-CAN-07, RULE-CAN-08, RULE-CAN-09, RULE-CAN-10 | Open |
| PD-13 | Retry rules for failed notifications. | Define the number of attempts, the interval, whether another channel is used after a failure, and the action when all channels fail. | RULE-REM-22 | Open |
| PD-14 | How performance, completion rate, and on-time completion are measured; report content, frequency, and export. | Define each measure and its formula, and whether late completion is reported separately. | RULE-CMP-13 | Open |
| PD-16 | Consent, contact hours, time zone, source of contact details, and missing contact details. | Define the source of contact details, consent for WhatsApp and phone calls, allowed contact hours, the time zone, and the action when details are missing. | RULE-DLN-16, RULE-REM-20 | Open |
| PD-17 | Team assignments: who is accountable, who updates progress, and who receives reminders. | (a) One named lead is accountable and receives reminders; (b) all team members receive reminders; (c) the lead and all members. | RULE-ASN-09, RULE-PRG-12, RULE-REM-24 | Open |
| PD-21 | Whether a decision comment or reason is optional or required, and who can read it. | (a) Optional; (b) required for Reject and Request Modification; (c) required for all decisions. | RULE-APR-10 | Open |
| PD-22 | Editing or withdrawing a submission, and editing a completed innovation. | Define until which status the submitter can edit or withdraw, and whether other roles can edit. | RULE-SUB-12, RULE-CMP-14 | Open |
| PD-23 | Progress update content and frequency, whether progress can decrease, and whether 100% is needed before review. | Define the update fields (percentage, comment, attachment), the expected frequency, and the other rules. | RULE-PRG-10, RULE-PRG-11 | Open |
| PD-25 | The definition of Overdue and Delayed, the cut-off time on the target date, and date limits. | Cut-off options: (a) end of the target date; (b) start of the next day; (c) a set time. Decide whether "delayed" and "overdue" differ, and any date limits. | RULE-DLN-12 | Open |
| PD-27 | Escalation levels, repetition, later recipients, expected response, and whether Management is informed. | (a) One escalation level; (b) several levels; and whether escalation repeats while the innovation stays overdue. | RULE-ESC-10 | Open |
| PD-28 | Message content, templates, language, the phone call script, and the events that trigger notifications. | Define templates and languages, and decide which extra events (for example, approval decision, submission for review, extension decision) send notifications. | RULE-REM-21, RULE-CMP-15 | Open |
| PD-29 | Reminder rule scope, the starting point of "Day n", and treatment of weekends and holidays. | Decide whether rules are global or differ by tower, priority, or innovation; confirm the assignment date as the starting point (A-12); decide on weekends and holidays. | RULE-DLN-15, RULE-REM-18, RULE-REM-19 | Open |
| PD-30 | Which roles can see approval history, notification history, escalation history, and audit logs. | Define visibility for each role (see `user_roles_and_permissions.md`). | RULE-ESC-12 | Open |
| PD-32 | A tower with no Tower Lead, more than one, or an absent Tower Lead. | Define a backup (for example, a named deputy or the Innovation Manager) and the rule for several Tower Leads. | RULE-APR-14 | Open |
| PD-39 | Notifications missed while the system is down. | (a) Send late; (b) skip; (c) reschedule. | RULE-REM-23 | Open |
| PD-42 | Whether a user can hold more than one role, and whether other roles can submit ideas. | (a) One role per user; (b) several roles with combined permissions. | RULE-SUB-13 | Open |
| PD-47 | Conflict-of-interest rules: self-approval, self-assignment, and self-verification. | Define whether each is blocked, or allowed with a different reviewer. | RULE-SUB-15, RULE-APR-12, RULE-ASN-11 | Open |
| PD-48 | Handling of open innovations, assignments, and scheduled reminders when a user changes role or tower, leaves, is deactivated, or is absent; temporary delegation. | Define a reassignment rule and whether temporary delegation exists. | RULE-ASN-12, RULE-CAN-13 | Open |
| PD-49 **(new)** | Handling of duplicate or similar ideas. | (a) No check; (b) warn about a similar title in the same tower; (c) the Tower Lead checks manually. | RULE-SUB-14 | Open |
| PD-50 **(new)** | A review time limit for the Tower Lead and reminders for pending approvals. | Decide whether a limit exists, whether the Tower Lead is reminded, and whether late reviews are escalated. | RULE-APR-13 | Open |
| PD-51 **(new)** | Whether the assignee must belong to the same tower as the innovation. | (a) Same tower only; (b) any tower; (c) another tower with approval. | RULE-ASN-10 | Open |
| PD-52 **(new)** | A standard, default, or maximum duration for an innovation, and any link to Priority. | (a) Chosen case by case; (b) standard durations by priority; (c) a maximum duration. | RULE-DLN-13 | Open |
| PD-53 **(new)** | What evidence or criteria the manager needs before marking an innovation Completed. | Define the evidence (for example, a result description, an attachment, or a demonstration). | RULE-CMP-11 | Open |
| PD-54 **(new)** | Whether completed, rejected, or closed innovations can be reopened, by whom, and the effect on reminders. | (a) Never reopened; (b) reopened by a named role with a reason. | RULE-CMP-12 | Open |
| PD-55 **(new)** | Manual pause or stop of reminders for one innovation by an authorised user. | (a) No manual control; (b) an authorised user can pause or stop reminders with a reason, and the action is logged. | RULE-CAN-14 | Open |
| PD-56 **(new)** | Putting an assigned innovation on hold or cancelling it before completion. | Define whether these states exist, who can use them, the reason required, and that reminders stop. | RULE-CAN-12 | Open |

### 12.1 Order in Which to Decide

Some decisions unlock many rules. This order is suggested to reduce rework. It is only a suggestion.

| Order | Decision | Reason |
|---|---|---|
| 1 | PD-06 (manager roles) | Affects approval, assignment, deadlines, final review, alerts, and escalation. |
| 2 | PD-12 (action for each pre-send check) | Affects reminder, escalation, and cancellation rules. |
| 3 | PD-25 (definition of Overdue) | Affects deadline, escalation, and reporting. |
| 4 | PD-05 (fields and statuses) | Affects submission, status model, and database design. |
| 5 | PD-07, PD-08, PD-54, PD-56 (rejection, unsatisfactory review, reopening, hold or cancel) | Completes the status lifecycle. |
| 6 | PD-13, PD-16, PD-28, PD-29, PD-39 (notification details) | Completes the notification engine rules. |
| 7 | PD-11, PD-17, PD-21, PD-22, PD-23, PD-27, PD-47, PD-48 and the rest | Detailed behaviour and special cases. |

---

## Appendix A: Traceability

### A.1 Rule Categories and Their Sources

| Category | PDF Sections | Business Requirements | Functional Requirements |
|---|---|---|---|
| Innovation Submission (SUB) | §2, §4 Steps 1–2, §15 | BR-001 to BR-005 | FR-SUB-001 to 011 |
| Approval (APR) | §4 Steps 2–4, §9.1, §15 | BR-008 to BR-011 | FR-APR-001 to 010 |
| Assignment (ASN) | §4 Step 4, §5.3, §12 | BR-012, BR-013 | FR-ASN-001 to 008 |
| Deadline (DLN) | §4 Steps 5, 7, 8, §5.3 | BR-014 to BR-017 | FR-DLN-001 to 008 |
| Progress Update (PRG) | §2, §4 Step 6, §9.1 | BR-018 to BR-020 | FR-PRG-001 to 006, 010, 011 |
| Reminder (REM) | §5.1 to §5.4 | BR-033 to BR-041 | FR-NTF-001 to 018 |
| Overdue Escalation (ESC) | §4 Step 8, §5.2, §9.1 | BR-024 to BR-026, BR-028 | FR-ESC-001 to 010 |
| Completion (CMP) | §4 Steps 9–11, §15 | BR-021 to BR-023 | FR-PRG-007 to 009 |
| Notification Cancellation (CAN) | §5.3 | BR-023, BR-038, BR-039 | FR-NTF-014 to 016, FR-ESC-006 |

### A.2 Link to the Role Permissions

Each rule that names an actor is consistent with `user_roles_and_permissions.md`. Where the role is pending there (PD-06), the rule is pending here as well. The rules that depend on PD-06 are: RULE-APR-09, RULE-ASN-08, RULE-DLN-11, RULE-REM-25, RULE-ESC-09, RULE-CMP-09.

---

## Appendix B: Rule Count Summary

The document contains **135** rules and decisions.

| Category | Confirmed | Proposed | Pending | Total |
|---|---|---|---|---|
| 1. Innovation Submission Rules | 5 | 3 | 7 | 15 |
| 2. Approval Rules | 5 | 3 | 6 | 14 |
| 3. Assignment Rules | 3 | 4 | 5 | 12 |
| 4. Deadline Rules | 5 | 5 | 6 | 16 |
| 5. Progress Update Rules | 4 | 5 | 3 | 12 |
| 6. Reminder Rules | 8 | 5 | 12 | 25 |
| 7. Overdue Escalation Rules | 6 | 2 | 4 | 12 |
| 8. Completion Rules | 5 | 3 | 7 | 15 |
| 9. Notification Cancellation Rules | 2 | 4 | 8 | 14 |
| **Total** | **43** | **34** | **58** | **135** |

> A **PENDING** row is a decision that is needed, not a rule that can be applied. It is counted so that nothing is hidden.

---

## Appendix C: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] Each **CONFIRMED** rule matches the project PDF.
- [ ] Each **PROPOSED** rule (A-36 to A-64 and the existing assumptions in 11.2) is confirmed, changed, or removed.
- [ ] Each **PENDING** decision has an owner and a plan. No option has been applied without a decision.
- [ ] The example schedule in Section 10.1 is treated as an example, not as a fixed rule.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md` | Stage 1 | Draft v0.3 (approval pending) |
| `functional_requirements.md` | Stage 1 | Draft v0.1 (approval pending) |
| `non_functional_requirements.md` | Stage 1 | Draft v0.1 (approval pending) |
| `user_roles_and_permissions.md` | Stage 1 | Draft v0.1 (approval pending) |
| `business_rules.md` (this document) | Stage 1 | Draft v0.1 for review |

This is the last of the five Stage 1 documents listed in PDF §7.4. After all five are reviewed and approved, the next stage is Stage 2 – Software Architecture Design.
