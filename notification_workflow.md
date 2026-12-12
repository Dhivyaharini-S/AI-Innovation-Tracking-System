# Notification Workflow

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `notification_workflow.md`
**Location in repository:** `docs/04_Workflows/notification_workflow.md`
**Stage:** Stage 4 – Workflow and Sequence Diagrams
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§5 Automated Follow-up and Notification Engine, §5.1 Channels, §5.2 Sample Reminder Schedule, §5.3 Business Logic, §5.4 Technical Concepts, §8.2, §9.1, §10.3)
**Parent documents:** Stage 1 requirement documents (`business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md`), `system_architecture.md`, `database_design.md`, `innovation_workflow.md`, `approval_workflow.md`

---

## Document Control

| Item | Details |
|---|---|
| Project Title | AI Innovation Tracking & Automated Follow-up Management System |
| Document Format | Markdown (`.md`); diagrams in Mermaid |
| Author | To be completed by the student |
| Reviewer | To be completed |
| Approval Status | Pending |

### Revision History

| Version | Date | Description |
|---|---|---|
| 0.1 | 09-12-2026 | First draft prepared for review |

### Table of Contents

- [About This Document](#about-this-document)
- [1. Notification System Overview](#1-notification-system-overview)
- [2. Notification Triggers](#2-notification-triggers)
- [3. WhatsApp Notifications](#3-whatsapp-notifications)
- [4. Email Notifications](#4-email-notifications)
- [5. Phone Call Notifications](#5-phone-call-notifications)
- [6. Reminder Schedule](#6-reminder-schedule)
- [7. Reminder Sequence: Days 1, 3, 5, 8, 10, 12, 14, 15 and 16](#7-reminder-sequence-days-1-3-5-8-10-12-14-15-and-16)
- [8. Progress Verification Before Sending Reminders](#8-progress-verification-before-sending-reminders)
- [9. Completion Verification](#9-completion-verification)
- [10. Deadline Extension Verification](#10-deadline-extension-verification)
- [11. Pending Extension Verification](#11-pending-extension-verification)
- [12. Assignment Change Verification](#12-assignment-change-verification)
- [13. Duplicate Notification Prevention](#13-duplicate-notification-prevention)
- [14. Stop Reminders When an Innovation Is Completed](#14-stop-reminders-when-an-innovation-is-completed)
- [15. Notification History](#15-notification-history)
- [16. Failure Handling](#16-failure-handling)
- [17. Notification Workflow Diagrams](#17-notification-workflow-diagrams)
- [18. Assumptions](#18-assumptions)
- [19. Pending Clarifications](#19-pending-clarifications)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Review and Approval](#appendix-b-review-and-approval)

---

## About This Document

### Purpose

This document describes **how the Automated Follow-up Engine works from the business point of view**: when a notification is planned, when it is sent, which checks come first, how the latest status of the innovation is read, what is sent by each channel, how failures are handled, and what is recorded. It expands step **WF-07** of `innovation_workflow.md` and shares the checks with the escalation step (**WF-09**).

### What This Document Does Not Do

- **It adds no reminder schedule.** The only schedule in the PDF is the **15-day example** in PDF §5.2. This document shows that example and explains how a configurable schedule works. It does **not** create other schedules, other intervals, or other reminder types. The administrator sets the real schedule (RULE-REM-03).
- **It invents no notification rule.** Where the PDF is silent, the point is marked **PENDING** with its decision number. The PDF lists six checks before each notification but defines the action only for two of them (Completed and Already sent). The actions for the other four are not chosen here (PD-12).
- It does not describe escalation in detail. That is in `escalation_workflow.md`.
- It contains no source code.
- The technology stack is confirmed in `technology_stack.md`; this workflow document remains focused on business behavior.

### Labels

These labels follow `business_rules.md`, `innovation_workflow.md`, and `approval_workflow.md`.

| Label | Meaning |
|---|---|
| **CONFIRMED** | The project PDF states it, or an approved document states it. The source is shown. |
| **PROPOSED** | The PDF does not state it. It is the minimum behaviour needed to deliver a confirmed requirement. It is an assumption that needs approval. |
| **PENDING (PD-xx)** | The PDF does not give enough information. No rule exists yet. A decision is needed (Section 19). |

### Identifiers

| Identifier | Meaning |
|---|---|
| BR, FR, NFR | Business, functional, and non-functional requirements |
| PRM-xxx-nn | Permissions in `user_roles_and_permissions.md` |
| RULE-xxx-nn | Rules in `business_rules.md` |
| NE-xx, APP-xx, BG-xx, EXT-xx | Components in `system_architecture.md` |
| WF-nn, ALT-nn | Workflow steps and alternate flows in `innovation_workflow.md` |
| A-01 to A-123, PD-01 to PD-86 | Existing assumptions and pending decisions |
| **A-124 onward, PD-87 onward** | **New in this document** |

---

## 1. Notification System Overview

### 1.1 Purpose of the Notification System

*Source: PDF §1.1, §5; BR-033 to BR-041*

The PDF names ideas and projects that "miss their target completion dates due to a lack of monitoring and communication" as a main problem. The notification system answers it. After an innovation is assigned, the system **automatically reminds the assignee** by WhatsApp, Email, and automated phone call, **alerts the manager** on the deadline date, and **escalates** when the innovation becomes overdue. It does this **without a logged-in user** (PDF §5.4).

### 1.2 Confirmed Principles

| # | Principle | Rule | Source | Label |
|---|---|---|---|---|
| 1 | Three channels: WhatsApp, Email, automated phone call. | RULE-REM-01; FR-NTF-001 | PDF §5.1 | CONFIRMED |
| 2 | The engine works in the background. An employee does not need to be logged in. | RULE-REM-02; FR-NTF-003 | PDF §5.4 | CONFIRMED |
| 3 | The administrator can configure reminder intervals and escalation rules. The 15-day schedule is an example only. | RULE-REM-03; FR-NTF-007 | PDF §5.2 | CONFIRMED |
| 4 | Six checks are made before every notification. | RULE-REM-04; FR-NTF-014 | PDF §5.3 | CONFIRMED |
| 5 | A notification already sent is not sent again. | RULE-REM-05; FR-NTF-016 | PDF §5.3 (check f) | CONFIRMED |
| 6 | If the innovation is completed, all pending reminders stop. | RULE-CAN-01; FR-NTF-015 | PDF §5.3 | CONFIRMED |
| 7 | Every notification is recorded in the notification history. | RULE-REM-06; FR-NTF-017 | PDF §5.4, §9.1 | CONFIRMED |
| 8 | A failed notification is retried. | RULE-REM-07; FR-NTF-018 | PDF §5.4 | CONFIRMED |
| 9 | In the example, reminders go to the assigned employee, the deadline notification goes to the manager, and the overdue escalation goes to the employee and the manager. | RULE-REM-08 | PDF §5.2 | CONFIRMED |

### 1.3 Notification Types

*Source: FR-NTF-009; PDF §5.2. The administrator can configure these types.*

| # | Notification Type | Used in the Example On | Channel in the Example |
|---|---|---|---|
| 1 | Assignment Confirmation | Day 1 | WhatsApp |
| 2 | Progress Reminder | Day 3 | WhatsApp |
| 3 | Follow-up Reminder | Day 5 | Email |
| 4 | Progress Update Request | Day 8 | WhatsApp |
| 5 | Formal Reminder | Day 10 | Email |
| 6 | Personal Follow-up | Day 12 | Phone call |
| 7 | Final Reminder | Day 14 | WhatsApp and Email |
| 8 | Deadline Notification (Manager Alert) | Day 15 | Not stated (PD-87) |
| 9 | Overdue Escalation | Day 16 | Not stated (PD-87) |

### 1.4 Parts of the Notification System

*Source: `system_architecture.md` (notification architecture); PDF §5.4, §8.2*

| Part | Component | Purpose in This Workflow |
|---|---|---|
| Schedule Planner and Cancellation Handler | NE-01 | Creates the planned notifications when an innovation has an assignee and a target date. Updates or cancels them when events occur. |
| Reminder and Escalation Rule Manager | NE-02 | Holds the rules set by the Super Admin (timing, type, channel, recipient). |
| Pre-Send Checker | NE-03 | Runs the six checks before every send. |
| Recipient and Template Resolver | NE-04 | Finds the recipient, the contact, and builds the message. |
| WhatsApp, Email, and Voice adapters | NE-05, NE-06, NE-07 | Send through the external services. |
| Retry Manager | NE-08 | Applies the retry rules. |
| Escalation Manager | NE-09 | Creates the escalation for an overdue innovation. |
| Notification Logger | NE-10 | Records every attempt, skip, cancellation, and outcome. |
| Provider Callback Endpoint | APP-14 | Receives delivery status from providers. |
| Scheduler, Task Queue, Background Workers | BG-01, BG-02, BG-03 | Start due work, hold it, and run it outside the user-facing application. |
| WhatsApp, Email, and Telephony services | EXT-01, EXT-02, EXT-03 | External providers. Not yet chosen (PD-15). |

### 1.5 Data Used by the Notification System

*The table names are used as in `innovation_workflow.md` (WF-07). They should be checked against `database_design.md`.*

| Data | Content | Use |
|---|---|---|
| Reminder_Rules, Reminder_Rule_Steps, Reminder_Rule_Step_Channels | The configured schedule: steps, timing, type, channels, recipient | Planning |
| Notification_Templates | Message content (pending, PD-28) | Message preparation |
| Planned_Notifications | One planned notification per rule step and channel, with its due time | Pickup and duplicate protection |
| Notification_Logs | Every attempt, skip, cancellation, and outcome | History; duplicate check |
| Employee_Contact_Channels | Contact details and consent (source and rules pending, PD-16) | Recipient resolution |
| Innovations, Innovation_Assignments, Innovation_Updates, Innovation_Deadline_History | Current status, assignee, progress updates, target dates | The pre-send checks (read only) |
| Escalation_Logs | Escalation records | Escalation (see `escalation_workflow.md`) |

---

## 2. Notification Triggers

A notification can start in two ways. A **time trigger** makes a planned notification due. An **event trigger** creates, changes, or cancels the plan.

### 2.1 Time Triggers

| Trigger | Meaning | Source | Label |
|---|---|---|---|
| A planned notification reaches its due time | The Scheduler finds it, and a worker handles it (Section 7). | PDF §5.2, §5.4; FR-NTF-003 | CONFIRMED |
| Deadline date reached (Day 15 in the example) | The Manager Alert is due for an innovation that is not completed. | FR-NTF-010 | CONFIRMED |
| Target date has passed and the innovation is not completed | The innovation is marked Overdue. The escalation follows (Day 16 in the example). | FR-DLN-005; WF-08, WF-09 | CONFIRMED |

How often the Scheduler looks for due notifications is pending (PD-26). The proposed target is that sending starts within 5 minutes of the due time for at least 99% of notifications (NFR-PRF-005).

### 2.2 Event Triggers

*Source: `innovation_workflow.md` WF-07; `system_architecture.md` §5.5. Events are stored in the same transaction as the data change.*

| Event | Raised By | Effect on Notifications | Label |
|---|---|---|---|
| `InnovationAssigned` | Assignment | Plans the notifications from the reminder rules, when the innovation has an assignee **and** a target date. | CONFIRMED (FR-NTF-008); condition PROPOSED (RULE-REM-10) |
| `DeadlineSet` | Deadline Management | Plans or updates the notifications for the target date. | CONFIRMED (FR-NTF-008) |
| `AssignmentChanged` | Assignment | The schedule is updated (FR-NTF-008). The action for remaining reminders is not defined. | CONFIRMED (schedule update); action PENDING (PD-12) |
| `DeadlineExtended` | Deadline Management | The schedule is updated. The action for remaining reminders is not defined. | CONFIRMED (schedule update); action PENDING (PD-12) |
| `ExtensionRequested` | Deadline Management | Makes the pending extension visible to check (d). The action is not defined. | PENDING (PD-12) |
| `ProgressUpdated` | Progress Tracking | Makes the latest update visible to check (b). The action is not defined. | PENDING (PD-12) |
| `InnovationCompleted` | Final Review | Cancels all pending reminders, escalations, and retries (Section 14). | CONFIRMED (RULE-CAN-01); extent PROPOSED (RULE-CAN-03) |
| `InnovationOverdue` | Deadline Management | Starts the escalation (see `escalation_workflow.md`). | CONFIRMED (WF-08, WF-09) |

### 2.3 Triggers That Are Not Defined

The PDF defines notifications only for **assigned innovations** (FR-NTF-002). It does **not** define notifications for other events. Notifications for the following are **PENDING (PD-28)**: a new submission waiting for the Tower Lead, an approval decision, a submission for review, a final review result, an extension decision, and an assignment change that informs the previous assignee. The approval stage has no automatic notification until PD-28 is decided (`approval_workflow.md`, A-122).

---

## 3. WhatsApp Notifications

### 3.1 Overview

| Item | Details | Label |
|---|---|---|
| Purpose | Send a reminder message to the recipient's WhatsApp number. | CONFIRMED (FR-NTF-004; PDF §5.1) |
| Used in the example | Day 1 Assignment Confirmation, Day 3 Progress Reminder, Day 8 Progress Update Request, and Day 14 Final Reminder (together with Email). | CONFIRMED (PDF §5.2) |
| Component | WhatsApp adapter (NE-05) to the WhatsApp service (EXT-01). The PDF proposes the WhatsApp Business Cloud API as the technology. | CONFIRMED (PDF §8.2, §17); provider PENDING (PD-15) |
| Recipient | The assigned employee. For Day 14, the same employee. | CONFIRMED (RULE-REM-08) |
| Contact used | The recipient's WhatsApp number from the contact data. Where the numbers come from is pending. | PENDING (PD-16, PD-64) |
| Outcome recorded | The delivery outcome returned by the service. | CONFIRMED (FR-NTF-004) |

### 3.2 Sending Process

| Step | Actor | Action | Label |
|---|---|---|---|
| 1 | Worker | Takes the due notification (Section 7). | CONFIRMED |
| 2 | Pre-Send Checker | Runs the six checks (Sections 8 to 13). If sending is not allowed, the notification is not sent. | CONFIRMED |
| 3 | Recipient Resolver | Finds the recipient's WhatsApp number and checks consent and contact hours. The rules are not defined. | PENDING (PD-16) |
| 4 | Template Builder | Builds the message. Only the Innovation ID, title, deadline, and required action are used. | PROPOSED (RULE-REM-11; NFR-PRV-005). Content and language PENDING (PD-28) |
| 5 | WhatsApp adapter | Sends the message through the WhatsApp service. | CONFIRMED (FR-NTF-004) |
| 6 | Logger | Records the result. | CONFIRMED (FR-NTF-017) |
| 7 | Provider callback | Updates the delivery status where the service reports it. | PENDING (PD-62) |

### 3.3 Points Not Defined

| Point | Status |
|---|---|
| Provider, business account, and message templates required by the provider | PENDING (PD-15, PD-28) |
| Consent of the recipient and permitted contact hours | PENDING (PD-16) |
| Level of delivery tracking: accepted, delivered, or read | PENDING (PD-62) |
| Message content, language, and whether the recipient can reply | PENDING (PD-28) |
| Missing or invalid WhatsApp number | PENDING (PD-16; FR-NTF-013) |

---

## 4. Email Notifications

### 4.1 Overview

| Item | Details | Label |
|---|---|---|
| Purpose | Send a reminder message to the recipient's email address. | CONFIRMED (FR-NTF-005; PDF §5.1) |
| Used in the example | Day 5 Follow-up Reminder, Day 10 Formal Reminder, and Day 14 Final Reminder (together with WhatsApp). | CONFIRMED (PDF §5.2) |
| Component | Email adapter (NE-06) to the email service (EXT-02). The PDF proposes SMTP or an email service. | CONFIRMED (PDF §17); provider PENDING (PD-15) |
| Recipient | The assigned employee. | CONFIRMED (RULE-REM-08) |
| Contact used | The recipient's email address from the contact data. | PENDING (PD-16, PD-64) |
| Outcome recorded | The outcome returned by the email service. | CONFIRMED (FR-NTF-005) |

### 4.2 Sending Process

The steps are the same as in Section 3.2, with the email adapter and the recipient's email address. The message is built from the same minimum data (PROPOSED, RULE-REM-11).

### 4.3 Points Not Defined

| Point | Status |
|---|---|
| Email service and sender address | PENDING (PD-15) |
| Subject and body templates, and language | PENDING (PD-28) |
| Handling of bounced or rejected email | PENDING (PD-62) |
| Missing or invalid email address | PENDING (PD-16; FR-NTF-013) |

---

## 5. Phone Call Notifications

### 5.1 Overview

| Item | Details | Label |
|---|---|---|
| Purpose | Place an automated call to the recipient and deliver the reminder message. | CONFIRMED (FR-NTF-006; PDF §5.1) |
| Used in the example | Day 12 Personal Follow-up. | CONFIRMED (PDF §5.2) |
| Component | Voice adapter (NE-07) to the telephony or voice service (EXT-03). The PDF proposes a telephony API. | CONFIRMED (PDF §17); provider PENDING (PD-15) |
| Recipient | The assigned employee. | CONFIRMED (RULE-REM-08) |
| Contact used | The recipient's phone number from the contact data. | PENDING (PD-16, PD-64) |
| Outcome recorded | The result of the call, for example answered or not answered. | CONFIRMED (FR-NTF-006) |

### 5.2 Sending Process

The steps are the same as in Section 3.2, with the voice adapter. The message is delivered as an automated call. The call is placed only within the permitted contact hours and only for recipients with the required consent (NFR-PRV-004). Both rules are not yet defined (PD-16).

### 5.3 Points Not Defined

| Point | Status |
|---|---|
| The call message content, script, and language | PENDING (PD-28; FR-NTF-006) |
| What happens when the call is not answered: retry, another channel, or no further action | PENDING (PD-13, PD-28; FR-NTF-006) |
| Permitted calling hours and time zone | PENDING (PD-16) |
| Consent for automated calls | PENDING (PD-16) |
| Provider and call result codes | PENDING (PD-15) |

---

## 6. Reminder Schedule

### 6.1 How a Schedule Is Defined

*Source: PDF §5.2; FR-NTF-007, FR-NTF-008, FR-NTF-009; RULE-REM-03*

A reminder schedule is a list of **rule steps**. Each step defines at least:

| Item | Description | Label |
|---|---|---|
| Timing | When the notification is due (for example, "Day 5"). | CONFIRMED (FR-NTF-007) |
| Notification type | One of the types in Section 1.3. | CONFIRMED (FR-NTF-009) |
| Channel or channels | One channel, or several (for example, WhatsApp and Email). | CONFIRMED (FR-NTF-001, FR-NTF-007) |
| Recipient | The assignee, the manager, or both. | CONFIRMED (FR-NTF-007; RULE-REM-08) |

The **Super Admin** creates, views, changes, and deactivates the rules on the Reminder Configuration screen (PRM-NTF-01; FR-NTF-007). The PDF sample schedule is not fixed and can be changed (FR-NTF-007).

### 6.2 When the Schedule Is Planned

| Step | Description | Label |
|---|---|---|
| 1 | The innovation is assigned (event `InnovationAssigned`) and a target date is set (`DeadlineSet`). | CONFIRMED (FR-NTF-008) |
| 2 | The engine plans the notifications from the reminder rules **only when the innovation has both an assignee and a target date**. No notifications are planned for an innovation that is rejected or not yet assigned. | PROPOSED (RULE-REM-10, RULE-CAN-06) |
| 3 | "Day n" is counted from the **assignment date**. Day 1 is the Assignment Confirmation. | PROPOSED (RULE-REM-09) |
| 4 | All times are stored in UTC and shown in the organisation's time zone. | PROPOSED (RULE-REM-13) |
| 5 | When the assignee or the target date changes, the schedule is updated. | CONFIRMED (FR-NTF-008). The action for remaining reminders is PENDING (PD-12) |

### 6.3 Schedule Example in the PDF

*PDF §5.2: "Assume an employee has been given 15 days to complete an innovation activity." This is **only an example schedule**. The system administrator must be able to configure reminder intervals and escalation rules.*

| Timeline | Notification | Channel |
|---|---|---|
| Day 1 | Assignment Confirmation | WhatsApp |
| Day 3 | Progress Reminder | WhatsApp |
| Day 5 | Follow-up Reminder | Email |
| Day 8 | Progress Update Request | WhatsApp |
| Day 10 | Formal Reminder | Email |
| Day 12 | Personal Follow-up | Phone Call |
| Day 14 | Final Reminder | WhatsApp + Email |
| Day 15 | Deadline Notification | Manager Alert |
| Day 16 | Overdue Escalation | Employee + Manager |

The last two rows list "Manager Alert" and "Employee + Manager" in the **Channel** column. These describe the recipient, not a channel. The channel for Day 15 and Day 16 is therefore **not stated** (PD-87).

### 6.4 What Is Not Defined About the Schedule

| Point | Status |
|---|---|
| Whether the rules are the same for all innovations or differ by tower, priority, or innovation | PENDING (PD-29; RULE-REM-18) |
| Whether weekends and holidays are skipped | PENDING (PD-29; RULE-REM-19) |
| The time of day at which a Day-n notification is sent, and what happens if the due time is outside the permitted contact hours | PENDING (PD-16, PD-29) |
| How the Day numbers apply to an innovation whose time from assignment to target date is **not** 15 days, and whether Day numbers count from the assignment date or from the target date | PENDING (PD-90) |
| What happens to a step whose due time has already passed when the notifications are planned | PENDING (PD-90) |
| Who receives the reminders for a team assignment | PENDING (PD-17; RULE-REM-24) |
| Which role is the "manager" of the manager alert | PENDING (PD-06; RULE-REM-25) |

No other schedule is defined or assumed.

---

## 7. Reminder Sequence: Days 1, 3, 5, 8, 10, 12, 14, 15 and 16

### 7.1 Sequence Table

The sequence is the **PDF example** for an employee given 15 days. For **every** row, the six checks are made first, using the latest data (Section 8.1). A notification is sent only if the checks allow it. The purpose is taken only from the name of the notification in the PDF.

| Day | Notification | Channel | Recipient | Purpose (from the PDF name) | Label |
|---|---|---|---|---|---|
| 1 | Assignment Confirmation | WhatsApp | Assigned employee | Confirms the assignment. | CONFIRMED (example) |
| 3 | Progress Reminder | WhatsApp | Assigned employee | Reminds the employee about progress. | CONFIRMED (example) |
| 5 | Follow-up Reminder | Email | Assigned employee | A follow-up reminder. | CONFIRMED (example) |
| 8 | Progress Update Request | WhatsApp | Assigned employee | Asks the employee to update progress. | CONFIRMED (example) |
| 10 | Formal Reminder | Email | Assigned employee | A formal reminder. | CONFIRMED (example) |
| 12 | Personal Follow-up | Phone call | Assigned employee | A personal follow-up by call. | CONFIRMED (example) |
| 14 | Final Reminder | WhatsApp and Email | Assigned employee | A final reminder before the deadline. | CONFIRMED (example) |
| 15 | Deadline Notification | Channel not stated (PD-87) | **Manager** (Manager Alert) | Informs the manager on the deadline date that the innovation is not completed. | CONFIRMED (example, FR-NTF-010); channel and role PENDING (PD-87, PD-06) |
| 16 | Overdue Escalation | Channel not stated (PD-87) | **Employee and manager** | Escalates the overdue innovation. | CONFIRMED (example, FR-ESC-003); channel and role PENDING (PD-87, PD-06) |

### 7.2 Points That Apply to a Specific Day

| Day | Specific Points |
|---|---|
| 1 | Sent on the assignment date. It follows the assignment and target date (Section 6.2). The six checks apply to it as to all other notifications (RULE-REM-04). |
| 3 | Check (b) can find a progress update already made by the employee. The action is not defined (PD-12, PD-89). |
| 5 | Same as Day 3. |
| 8 | Same as Day 3. The name "Progress Update Request" shows that progress updates are expected by then. How often updates are required is pending (PD-23). |
| 10 | Same as Day 3. |
| 12 | A phone call. Consent, contact hours, script, and unanswered calls are pending (PD-16, PD-28, PD-13). |
| 14 | One rule step with **two channels**. WhatsApp and Email are each sent, recorded, and retried on their own. A failure on one does not stop the other (PROPOSED, RULE-REM-12, A-125). |
| 15 | Sent only for an innovation that is **not completed** (FR-NTF-010). The manager is not defined (PD-06). The channel is not stated (PD-87). |
| 16 | Follows the overdue identification (WF-08). It is shown in the PDF schedule as a step and is the result of the overdue check in `innovation_workflow.md` (WF-08, WF-09). How the two are combined, and the escalation levels, are in `escalation_workflow.md` (PD-25, PD-27). |

### 7.3 Processing of One Due Notification

| Step | Actor | Action | Label |
|---|---|---|---|
| 1 | Scheduler (BG-01) | Finds planned notifications whose due time has come, and queues one task for each. | CONFIRMED (PDF §5.4); frequency PENDING (PD-26) |
| 2 | Worker (BG-03) | Takes one task. Only one worker handles a given notification. | PROPOSED (`system_architecture.md` §10) |
| 3 | Pre-Send Checker | Reads the latest data and runs the six checks (Sections 8 to 13). | CONFIRMED (RULE-REM-04) |
| 4 | Recipient Resolver and Template Builder | Find the recipient, check consent and contact hours, build the message. | Rules PENDING (PD-16, PD-28) |
| 5 | Channel adapter | Sends the message. | CONFIRMED |
| 6 | Logger | Records the result. | CONFIRMED (FR-NTF-017) |
| 7 | Retry Manager | Handles a failed send. | CONFIRMED (concept); rules PENDING (PD-13) |

---

## 8. Progress Verification Before Sending Reminders

### 8.1 How the System Checks the Latest Innovation Status Before Sending

*Source: PDF §5.3 ("Before sending every notification, the system must verify"); RULE-REM-04; FR-NTF-014; NFR-REL-004*

The PDF requires the checks to be made **before every notification**. The checks must therefore use the **latest** information at the time of sending. A notification is planned days earlier, and the innovation can change in the meantime. For this reason, the checks do **not** rely on the situation at planning time.

| Step | Action | Label |
|---|---|---|
| 1 | A worker takes a due planned notification. It identifies the innovation, the rule step, the recipient, and the channel. | CONFIRMED |
| 2 | The Pre-Send Checker **reads the current data directly from the records that own it** at that moment. It does not use a copy saved when the notification was planned (A-124). | PROPOSED (A-124) |
| 3 | It evaluates the six checks in the order shown in Section 8.3. A definite stop result ends the processing of that notification. | CONFIRMED (checks); order PENDING (PD-88) |
| 4 | It records the result of the checks in the notification history, including the reason for any skip or cancellation. | CONFIRMED (cancellations, RULE-CAN-04); skips PROPOSED (A-128) |
| 5 | If sending is allowed, the notification continues to the recipient and message steps. | CONFIRMED |

**What the Pre-Send Checker reads**

| Check | Latest Data Read | Owning Records (as in `innovation_workflow.md`) |
|---|---|---|
| (a) Completed? | The current status of the innovation | Innovations |
| (b) Progress updated? | The latest progress update: its date and value | Innovation_Updates |
| (c) Deadline extended? | The current target date and the history of target dates | Innovations; Innovation_Deadline_History |
| (d) Extension request pending? | The open extension requests of the innovation | Extension request records (table to be confirmed against `database_design.md`) |
| (e) Assignment changed? | The current assignment, compared with the assignee the notification was planned for | Innovation_Assignments (A-126) |
| (f) Already sent? | The status of the planned notification and the notification history | Planned_Notifications; Notification_Logs |

**Rules for the read**

- The check **only reads**. It never changes innovation data.
- It reads **committed** data, so that a completion, a progress update, or a deadline change made just before the due time is visible.
- **Events do not replace the read.** An event such as `InnovationCompleted` cancels notifications when it is handled. The event can be handled a short time after the change. The read at sending time closes this gap: a notification that falls due between the completion and the handling of the event is stopped by check (a) (A-124; NFR-REL-004).
- Whether the status is read **again immediately before** the call to the provider, and what happens if the latest data **cannot be read** (for example, the database is unavailable), are not defined (PD-88).

### 8.2 The Six Checks and the Defined Actions

| Check | Question | Defined Action | Label |
|---|---|---|---|
| (a) | Is the innovation already completed? | **Stop** all pending reminders. | CONFIRMED (RULE-CAN-01) |
| (b) | Has the employee updated the progress? | Not defined. | PENDING (PD-12; RULE-REM-14, RULE-CAN-07) |
| (c) | Has the deadline been extended? | Not defined. | PENDING (PD-12; RULE-REM-15, RULE-CAN-08) |
| (d) | Is an extension request pending? | Not defined. | PENDING (PD-12; RULE-REM-16, RULE-CAN-09) |
| (e) | Has the manager changed the assignment? | Not defined. | PENDING (PD-12; RULE-REM-17, RULE-CAN-10) |
| (f) | Has the notification already been sent? | **Do not send again.** | CONFIRMED (RULE-REM-05, RULE-CAN-02) |

### 8.3 Order of Evaluation Used in the Diagrams

The PDF does not define the order of the checks (PD-88). The diagrams in this document follow `innovation_workflow.md` Section 2.3: completion first, then "already sent", then checks (b) to (e). This order is for reading only.

### 8.4 Check (b): Progress Verification

| Item | Details | Label |
|---|---|---|
| Purpose | Find out whether the assignee has updated progress. | CONFIRMED (PDF §5.3) |
| Data read | The latest record of progress updates for the innovation: the date and time and the value. Each update is a separate record, and the last update date is kept. | CONFIRMED (FR-PRG-003, FR-PRG-006; RULE-PRG-04) |
| What counts as "updated progress" | Not defined: any update since the previous reminder, since the assignment, or within a number of days. | PENDING (PD-89) |
| Action if progress was updated | Not defined. Possible options named in `business_rules.md`: send as planned, skip, or delay. No option is chosen here. | PENDING (PD-12; RULE-REM-14) |
| Action if progress was not updated | The notification continues to the next step, subject to the other checks. | Derived |
| Effect of reaching 100% | Reaching 100% does not complete the innovation. Check (a) uses the status Completed, not the progress value. | PROPOSED (RULE-PRG-08) |
| Related notification | Day 3, Day 5, Day 8, and Day 10 are the types most related to progress (Progress Reminder, Follow-up Reminder, Progress Update Request, Formal Reminder). | CONFIRMED (example) |

---

## 9. Completion Verification

### 9.1 Check (a)

| Item | Details | Label |
|---|---|---|
| Purpose | Find out whether the innovation is already completed. | CONFIRMED (PDF §5.3) |
| Data read | The current status of the innovation. An innovation is Completed only when the manager marks it so. | CONFIRMED (RULE-CMP-02); PROPOSED (RULE-CMP-06) |
| If Completed | **Stop.** The notification is not sent and all pending reminders of the innovation are cancelled (Section 14). The result and the reason are recorded. | CONFIRMED (RULE-CAN-01); recording PROPOSED (RULE-CAN-04) |
| If not Completed | The notification continues to the next check. | Derived |

### 9.2 Status Values and the Check

| Status of the Innovation (Indicative) | Check (a) Result | Label |
|---|---|---|
| Assigned, In Progress, Overdue | Not completed. The notification continues. | CONFIRMED (RULE-REM-04) |
| Completed | Stop. | CONFIRMED (RULE-CAN-01) |
| Submitted for Review (the employee has finished, the manager has not yet verified) | Not defined: reminders, overdue marking, and escalation may continue, pause, or stop. | PENDING (PD-81) |
| Rejected, or not yet assigned | No reminders are planned for the innovation. | PROPOSED (RULE-CAN-06) |
| Reopened after completion, or restarted after an unsatisfactory final review | Not defined. | PENDING (PD-08, PD-54; RULE-CAN-11) |
| On hold or cancelled | Not defined. | PENDING (PD-56; RULE-CAN-12) |

The status names are indicative (PD-05). Whether "Closed" is a separate status after "Completed" is pending (PD-82).

---

## 10. Deadline Extension Verification

### 10.1 Check (c)

| Item | Details | Label |
|---|---|---|
| Purpose | Find out whether the target date has been extended. | CONFIRMED (PDF §5.3) |
| Data read | The current target date and the history of target dates. The previous date is kept when the date changes. | PROPOSED (RULE-DLN-08); history table as in `innovation_workflow.md` |
| How a change is detected | The current target date is compared with the target date used when the notification was planned (A-126). The events `DeadlineExtended` and `DeadlineSet` also update the schedule. | CONFIRMED (FR-NTF-008: the schedule is updated); comparison PROPOSED (A-126) |
| What the notification uses | Later reminders use the new target date. | PROPOSED (RULE-DLN-09) |
| Action when the deadline has been extended | Not defined. Options named in `business_rules.md`: recalculate the schedule, or cancel the remaining reminders. No option is chosen here. | PENDING (PD-12; RULE-REM-15, RULE-CAN-08) |
| Effect on a Day-15 or Day-16 notification | Not defined. If the target date moves, the Manager Alert and the escalation depend on the new date. | PENDING (PD-12, PD-25) |

### 10.2 Related Points Not Defined

| Point | Status |
|---|---|
| The extension process: who requests, who decides, whether a reason is required, and how many extensions are allowed | PENDING (PD-11) |
| How Day numbers behave after an extension (counting from the assignment date or the new target date) | PENDING (PD-90) |

---

## 11. Pending Extension Verification

### 11.1 Check (d)

| Item | Details | Label |
|---|---|---|
| Purpose | Find out whether an extension request is waiting for a decision. | CONFIRMED (PDF §5.3) |
| Data read | The open extension requests of the innovation: a request made by the assignee that has no decision yet. | CONFIRMED (the check exists); employee request PROPOSED (RULE-DLN-07) |
| Action when a request is pending | Not defined. Options named in `business_rules.md`: hold the reminders or continue them. No option is chosen here. | PENDING (PD-12; RULE-REM-16, RULE-CAN-09) |
| Effect on the escalation | Not defined. Whether the escalation waits for the decision on the request. | PENDING (PD-12; FR-ESC-010; RULE-ESC-11) |
| After the request is decided | If extended, check (c) applies (Section 10). If refused, what happens next is not defined. | PENDING (PD-11, PD-12) |

---

## 12. Assignment Change Verification

### 12.1 Check (e)

| Item | Details | Label |
|---|---|---|
| Purpose | Find out whether the manager has changed the assignment. | CONFIRMED (PDF §5.3) |
| Data read | The current assignment of the innovation, compared with the assignee for whom the notification was planned. The previous assignee stays in the assignment history. | CONFIRMED (FR-ASN-006, RULE-ASN-03); comparison PROPOSED (A-126) |
| Action when the assignment changed | Not defined. Option named in `business_rules.md`: stop the reminders for the previous assignee and schedule them for the new one. No option is chosen here. | PENDING (PD-12; RULE-REM-17, RULE-CAN-10) |
| Who receives the reminder | A notification is sent to the **current** assignee. A reminder is never sent to a previous assignee by mistake while the rule is pending: the decision is open, and the engine keeps a policy point. | Policy point PENDING (PD-12) |
| New assignee's schedule | The schedule is updated when the assignee changes. Which Day numbers apply to the new assignee is not defined. | CONFIRMED (FR-NTF-008); PENDING (PD-12, PD-90) |

### 12.2 Related Points Not Defined

| Point | Status |
|---|---|
| Reminders for a team assignment | PENDING (PD-17; RULE-REM-24) |
| Reminders when the assignee changes role or tower, leaves, or is deactivated | PENDING (PD-48; RULE-CAN-13) |
| The role that may change an assignment | PENDING (PD-06) |

---

## 13. Duplicate Notification Prevention

### 13.1 Rule

*Source: PDF §5.3 (check f); RULE-REM-05, RULE-CAN-02; FR-NTF-016; NFR-REL-003*

A notification that has already been sent is **not sent again**. The only exception is an approved **retry** of a failed send (FR-NTF-016, FR-NTF-018). The target is **0 duplicates** for the same innovation, rule step, and recipient, also after repeated scheduler runs and restarts (NFR-REL-003).

### 13.2 How Duplicates Are Prevented

*Source: `system_architecture.md` (notification architecture)*

| Measure | Description | Label |
|---|---|---|
| Unique identity | Each planned notification has a unique key made from the innovation and the rule step (and the channel). The same step cannot be planned twice for one innovation. | Derived (`system_architecture.md`); channel part PROPOSED (A-125) |
| Check (f) before every send | The system reads the status of the planned notification and the notification history. If the notification is already sent, it is not sent again. | CONFIRMED (RULE-REM-05) |
| One worker for one notification | When a worker takes a notification, no other worker handles it at the same time. If the worker stops, the notification is taken again later. The unique key and the history prevent a second message when the first was sent. | PROPOSED (`system_architecture.md` §10) |
| Safe repeat of work | Running the same task twice does not send twice. | CONFIRMED (NFR-REL-003; PDF §5.4) |
| Events handled once | An event delivered twice has no second effect. | PROPOSED (`system_architecture.md` §5.5) |
| Restart safety | The schedule is stored in the database. A restart loses no notification and sends none twice. | CONFIRMED (NFR-REL-006) |
| Retry exception | A retry of a failed send is recorded as an attempt of the same notification, not as a new notification. | CONFIRMED (FR-NTF-016, FR-NTF-018) |

### 13.3 Duplicate Cases

| Case | Result | Label |
|---|---|---|
| The Scheduler runs twice for the same due time | The second run finds the notification already handled. Nothing is sent. | CONFIRMED (NFR-REL-003) |
| The system restarts during a batch | Notifications already sent are not sent again. Notifications not yet sent stay planned. How those missed during downtime are handled is not defined. | CONFIRMED (NFR-REL-006); PENDING (PD-39) |
| The same rule step is configured twice by the administrator | Not defined. Whether two rule steps with the same timing, type, and channel are allowed or refused. | PENDING (PD-29) |
| The schedule is replanned after an assignment or deadline change | Whether notifications already sent are counted, and whether replanned steps repeat an already sent Day-n notification, is not defined. | PENDING (PD-12, PD-90) |
| Two channels in one rule step (Day 14) | Not a duplicate. Each channel is a separate notification. | PROPOSED (A-125) |

---

## 14. Stop Reminders When an Innovation Is Completed

### 14.1 Rule

*Source: PDF §5.3 ("If the innovation is completed, all pending reminders must automatically stop"); RULE-CAN-01; FR-NTF-015; NFR-REL-004*

When the innovation is marked **Completed**, all pending reminders stop **automatically**. After completion, **0** reminders or escalations are sent (NFR-REL-004).

### 14.2 Two Safeguards

| Safeguard | Description | Label |
|---|---|---|
| 1. Cancellation on the completion event | The event `InnovationCompleted` is stored with the completion. The Cancellation Handler cancels the notifications. | CONFIRMED (RULE-CAN-01) |
| 2. Check (a) at sending time | A notification due between the completion and the handling of the event is stopped by the read of the current status (Section 9). | PROPOSED (A-124) |

### 14.3 Cancellation Process

| Step | Actor | Action | Label |
|---|---|---|---|
| 1 | Final Review (WF-11) | The manager marks the innovation Completed. The status, the completion date, and the verifier are saved with the event `InnovationCompleted` in one transaction. | CONFIRMED (event); details PROPOSED (RULE-CMP-07) |
| 2 | Cancellation Handler (NE-01) | Receives the event. Ignores a repeated event. | PROPOSED |
| 3 | Cancellation Handler | Finds all notifications of the innovation that are **not yet sent**: planned notifications, pending escalations, and pending retries. | CONFIRMED (reminders); PROPOSED (escalations and retries, RULE-CAN-03) |
| 4 | Cancellation Handler | Sets each to **Cancelled** with the reason (for example, "innovation completed"). | PROPOSED (RULE-CAN-04) |
| 5 | Notification Logger | Records each cancellation. | PROPOSED (RULE-CAN-04) |
| 6 | System | Notifications already sent are **not recalled**. | PROPOSED (RULE-CAN-05) |

### 14.4 Other Situations That Could Stop Reminders

The PDF stops reminders only on completion. The following are **not defined** and are not assumed:

| Situation | Status |
|---|---|
| Waiting for the final review (Submitted for Review) | PENDING (PD-81) |
| Final review not satisfactory, or a completed innovation reopened: do reminders restart? | PENDING (PD-08, PD-54; RULE-CAN-11) |
| Innovation put on hold or cancelled | PENDING (PD-56; RULE-CAN-12) |
| Assignee changes role or tower, leaves, or is deactivated | PENDING (PD-48; RULE-CAN-13) |
| An authorised user pauses or stops reminders for one innovation manually | PENDING (PD-55; RULE-CAN-14) |

---

## 15. Notification History

### 15.1 What Is Recorded

*Source: PDF §5.4, §7.2, §9.1 (Notification_Logs); FR-NTF-017; RULE-REM-06, RULE-CAN-04*

For **every notification attempt**, the system records:

| Item | Description | Label |
|---|---|---|
| Innovation | The innovation the notification concerns | CONFIRMED (FR-NTF-017) |
| Recipient | Who the notification was for | CONFIRMED |
| Channel | WhatsApp, Email, or phone call | CONFIRMED |
| Notification type | For example, Progress Reminder | CONFIRMED |
| Date and time | When the attempt was made | CONFIRMED |
| Outcome | For example, sent, delivered, or failed | CONFIRMED (FR-NTF-017) |
| Attempt | Each retry is recorded as an attempt | CONFIRMED (FR-NTF-018) |
| Reason | For a cancelled notification, the reason (for example, innovation completed) | PROPOSED (RULE-CAN-04) |
| Skipped notifications | A notification that was not sent because the checks did not allow it, with the reason | PROPOSED (A-128) |

Every due notification ends with **one final result**: sent, failed after retries, or cancelled with a reason (NFR-REL-002). Contact details are shown masked in history lists and logs (NFR-PRV-003).

### 15.2 Viewing the History

| Item | Details | Label |
|---|---|---|
| Screen | **Notification History** in the Employee Portal. It lists notifications newest first with the innovation, type, channel, date and time, and outcome. | CONFIRMED (FR-RPT-008; PDF §12) |
| Filters | For example by innovation, channel, or date. The list of filters is pending. | PENDING (PD-26; FR-RPT-009) |
| Employee | Sees their own notifications. | CONFIRMED (PRM-NTF-05; FR-RPT-010) |
| Other roles | What managers, the Tower Lead, the Super Admin, and others can see is not defined. | PENDING (PD-30; PRM-NTF-06) |
| After completion | The history remains available after an innovation is completed. | CONFIRMED (FR-RPT-011) |
| Retention period | Not defined. | PENDING (PD-19) |

### 15.3 Notification History and Other Records

| Record | Purpose |
|---|---|
| Planned notifications | What is planned and its state until the final result |
| Notification history | Every attempt, skip, cancellation, and outcome |
| Escalation records | Every escalation (see `escalation_workflow.md`) |
| Audit log | Configuration changes to rules and templates, and other activity (scope pending, PD-31) |

---

## 16. Failure Handling

### 16.1 Failure Scenarios

| Scenario | Handling | Label |
|---|---|---|
| A send fails | The failure is recorded. The Retry Manager tries again under the retry rules. Each attempt is recorded. | CONFIRMED (RULE-REM-07, FR-NTF-018). Number of attempts, interval, and use of another channel: PENDING (PD-13; RULE-REM-22) |
| All retries are used up | The notification ends as **failed**, with a log entry. | PROPOSED (NFR-REL-002: one final result for each notification) |
| All channels fail for a recipient | Not defined. | PENDING (PD-13) |
| One channel is unavailable | The other channels keep sending on time. | CONFIRMED (NFR-REL-005); PROPOSED (RULE-REM-12) |
| An external service (WhatsApp, Email, or telephony) is down | The rest of the system keeps working. The affected notifications are retried. | CONFIRMED (NFR-AVL-007) |
| The recipient has no valid number or address for the channel | Not defined: skip, use another channel, or alert an administrator. | PENDING (PD-16; FR-NTF-013) |
| The recipient has not consented, or the time is outside permitted contact hours | Not defined. WhatsApp and phone calls must respect consent and contact hours. | PENDING (PD-16; NFR-PRV-004) |
| A phone call is not answered | Not defined. | PENDING (PD-13, PD-28) |
| The latest innovation data cannot be read for the checks | Not defined. | PENDING (PD-88) |
| A worker stops during processing | The notification is taken again after a limited time. The unique key and the history prevent a second message. | PROPOSED (`system_architecture.md` §10) |
| The queue is unavailable | Planned notifications stay in the database and are picked up again. | PROPOSED (`system_architecture.md` §10) |
| The system restarts | No scheduled notification is lost or sent twice. | CONFIRMED (NFR-REL-006) |
| The system was down at the due time | Not defined: send late, skip, or reschedule. | PENDING (PD-39; RULE-REM-23) |
| The delivery status never arrives, or arrives for an unknown notification | The status stays as reported by the provider. The level of tracking is not defined. | PENDING (PD-62) |
| Repeated failures of a channel or a provider | An alert goes to the responsible person. Who receives it is not defined. | CONFIRMED (NFR-AVL-006); PENDING (PD-40) |

### 16.2 Principles of Failure Handling

| Principle | Description | Source |
|---|---|---|
| Nothing is lost silently | Every due notification ends with one recorded result. | NFR-REL-002 |
| A failure on one channel does not affect another | Each channel is handled on its own. | NFR-REL-005 |
| Problems can be traced from the logs | Time, component, innovation, and error are logged. | NFR-MNT-007 |
| Credentials are protected | Provider credentials are kept in the secret configuration, never in the code, documents, or logs. | NFR-SEC-009 |
| A failure never stops the rest of the application | Submission, approval, assignment, and progress continue. | NFR-AVL-007 |

---

## 17. Notification Workflow Diagrams

### 17.1 Notification Workflow: Planning, Checking, Sending, and Recording

Dashed boxes mark actions that are **pending clarification**. The order of the checks follows Section 8.3.

```mermaid
flowchart TD
    P1["Assignee and target date exist"] --> P2["Plan notifications from the reminder rules"]
    P2 --> P3["Planned notification with unique key and due time"]
    P3 --> S1{"Due time reached?"}
    S1 -->|No| P3
    S1 -->|Yes| S2["Worker takes the notification"]
    S2 --> R["Read the latest innovation data from the owning records"]
    R --> C1{"a Is the innovation completed?"}
    C1 -->|Yes| X1["Stop and cancel all pending reminders - confirmed"]
    C1 -->|No| C2{"f Was this notification already sent?"}
    C2 -->|Yes| X2["Do not send again - confirmed"]
    C2 -->|No| C3{"b Progress updated? c Deadline extended? d Extension request pending? e Assignment changed?"}
    C3 -->|"Yes to any"| Z["Action pending PD-12"]
    C3 -->|"No to all"| T1["Resolve recipient, consent, contact hours, and message - pending PD-16 and PD-28"]
    T1 --> T2{"Contact valid and allowed?"}
    T2 -->|No| Z2["Action pending PD-16"]
    T2 -->|Yes| T3{"Channel"}
    T3 -->|WhatsApp| W["WhatsApp adapter"]
    T3 -->|Email| E["Email adapter"]
    T3 -->|"Phone call"| V["Voice adapter"]
    W --> O{"Send accepted?"}
    E --> O
    V --> O
    O -->|Yes| L1["Record result in notification history"]
    O -->|No| F1["Record failed attempt"]
    F1 --> F2{"Retry allowed? rules pending PD-13"}
    F2 -->|Yes| T3
    F2 -->|No| F3["Mark failed and report - alert recipient pending PD-40"]
    F3 --> L1
    X1 --> L1
    X2 --> L1
    Z -.-> L1
    Z2 -.-> L1

    classDef pending stroke-dasharray: 5 5
    class Z,Z2,T1,F2 pending
```

### 17.2 Sequence Diagram: Checking the Latest Status Before a Reminder

```mermaid
sequenceDiagram
    autonumber
    participant SCH as Scheduler
    participant Q as Task Queue
    participant W as Worker
    participant CHK as Pre-Send Checker
    participant INN as Innovation records
    participant NOT as Planned notifications and history
    participant RES as Recipient and Template Resolver
    participant AD as Channel Adapter
    participant PRV as External Provider
    participant LOG as Notification Logger
    SCH->>NOT: Find planned notifications that are due
    SCH->>Q: Queue each due notification
    Q->>W: One notification
    W->>CHK: Run the checks for this notification
    CHK->>INN: Read current status
    INN-->>CHK: Status
    alt Completed
        CHK-->>W: Stop - innovation completed
        W->>NOT: Mark Cancelled with reason
        W->>LOG: Record cancellation
    else Not completed
        CHK->>NOT: Was it already sent
        alt Already sent
            CHK-->>W: Do not send again
            W->>LOG: Record result
        else Not sent
            CHK->>INN: Read latest progress, target date, extension requests, assignment
            INN-->>CHK: Latest data
            alt A change was found - action pending PD-12
                CHK-->>W: Policy point
                W->>LOG: Record result and reason
            else No change
                W->>RES: Resolve recipient, consent, and message
                RES-->>W: Recipient and message
                W->>AD: Send
                AD->>PRV: Provider request
                PRV-->>AD: Accepted, failed, or unknown
                AD-->>W: Result
                W->>LOG: Record result
            end
        end
    end
```

### 17.3 Sequence Diagram: Completion Stops the Reminders

```mermaid
sequenceDiagram
    autonumber
    actor M as Manager
    participant FR as Final Review
    participant EVT as Event Store
    participant CH as Cancellation Handler
    participant NOT as Planned notifications
    participant LOG as Notification Logger
    participant W as Worker
    participant CHK as Pre-Send Checker
    M->>FR: Mark the innovation Completed
    FR->>EVT: Save status Completed and the event InnovationCompleted in one transaction
    EVT-->>CH: Event delivered
    CH->>NOT: Find notifications not yet sent
    CH->>NOT: Mark each Cancelled with reason
    CH->>LOG: Record each cancellation
    Note over W,CHK: A notification due before the event is handled
    W->>CHK: Run the checks
    CHK-->>W: Status is Completed - stop
    W->>LOG: Record result
```

### 17.4 State Diagram: Life of a Planned Notification

*The states follow the lifecycle in `system_architecture.md` (notification architecture). The actions marked pending have no decision yet.*

```mermaid
stateDiagram-v2
    [*] --> Planned : Assignee and target date exist
    Planned --> Due : Due time reached
    Planned --> Cancelled : Innovation completed
    Due --> Checking : Worker takes it
    Checking --> Sending : Checks allow sending
    Checking --> Skipped : Checks do not allow - action pending PD-12
    Checking --> Cancelled : Innovation completed
    Sending --> Sent : Provider accepts
    Sending --> Retrying : Send fails
    Retrying --> Sending : Retry attempt
    Retrying --> Failed : Retries used up - rules pending PD-13
    Sent --> Delivered : Delivery status received where supported
    Sent --> [*]
    Delivered --> [*]
    Failed --> [*]
    Skipped --> [*]
    Cancelled --> [*]
```

---

## 18. Assumptions

These assumptions extend A-01 to A-123. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-124 | The six checks read the **latest data from the owning records at the moment of sending**. They do not use a copy made when the notification was planned. The read only reads and never changes innovation data. | PDF §5.3 requires the checks "before sending every notification". A notification is planned days before it is sent, and events can be handled with a delay. NFR-REL-004 allows no reminder after completion. | Sections 8.1, 9, 14; PD-88 |
| A-125 | A rule step with several channels (for example, Day 14: WhatsApp and Email) is sent as **one notification for each channel**. Each has its own planned record, unique key, history entry, and retry. | The PDF shows two channels for Day 14. RULE-REM-12 (proposed) says one failed channel does not stop the others. | Sections 7.2, 13; RULE-REM-12 |
| A-126 | A planned notification keeps the **assignee** and the **target date** for which it was planned, so that checks (c) and (e) can see that either has changed. | The PDF lists the checks but not how a change is found. FR-NTF-008 says the schedule is updated when the assignee or date changes. To be checked against `database_design.md`. | Sections 8.1, 10, 12 |
| A-127 | This document covers notifications to the assignee, the Manager Alert, and the delivery side of the escalation. Notifications for other events are not defined until PD-28 is decided. | The PDF defines notifications for assigned innovations only. | Section 2.3; `approval_workflow.md` A-122 |
| A-128 | A notification that is not sent because the checks do not allow it is **recorded as skipped**, with the reason, like a cancelled notification. | RULE-CAN-04 (proposed) records cancellations with the reason. NFR-REL-002 requires one final result for each due notification. | Section 15.1; PD-12 |

---

## 19. Pending Clarifications

### 19.1 New Pending Decisions

| ID | Question | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-87 | Which **channel or channels** are used for the Day 15 Deadline Notification (Manager Alert) and the Day 16 Overdue Escalation? | The PDF lists "Manager Alert" and "Employee + Manager" in the **Channel** column. These describe the recipient. The channel is not stated. | `escalation_workflow.md`, `database_schema.sql` (rule step channels) | Open |
| PD-88 | In which **order** are the six checks made? Is the latest status **read again immediately before** the call to the provider? What happens if the latest data **cannot be read**? | A change can occur between the check and the send. The order decides which stop result applies first. | `low_level_design.md`, `test_cases.md` | Open |
| PD-89 | What counts as "**the employee has updated progress**" for check (b): any update since the previous reminder, since the assignment, or within a number of days? | Without a definition, check (b) cannot be tested. It is separate from PD-12, which decides the action. | `business_rules.md` revision | Open |
| PD-90 | How do the example **Day numbers** apply to an innovation whose period from assignment to target date is **not 15 days**? Do Day numbers count from the assignment date or from the target date? What happens to a step whose due time has already passed when the notifications are planned, or that falls after a changed target date? | The PDF example is for 15 days only. No other schedule is defined or invented here. | `business_rules.md` revision, `database_design.md` | Open |

### 19.2 Pending Clarifications by Section

| Section | Pending Decisions |
|---|---|
| 2 Triggers | PD-12, PD-26, PD-28 |
| 3 WhatsApp | PD-15, PD-16, PD-28, PD-62, PD-64 |
| 4 Email | PD-15, PD-16, PD-28, PD-62, PD-64 |
| 5 Phone call | PD-13, PD-15, PD-16, PD-28, PD-64 |
| 6 Schedule | PD-06, PD-16, PD-17, PD-29, PD-87, PD-90 |
| 7 Sequence | PD-06, PD-12, PD-13, PD-16, PD-23, PD-25, PD-27, PD-28, PD-87, PD-89 |
| 8 Progress verification | PD-12, PD-23, PD-88, PD-89 |
| 9 Completion verification | PD-05, PD-08, PD-54, PD-56, PD-81, PD-82 |
| 10 Deadline extension | PD-11, PD-12, PD-25, PD-90 |
| 11 Pending extension | PD-11, PD-12 |
| 12 Assignment change | PD-06, PD-12, PD-17, PD-48, PD-90 |
| 13 Duplicates | PD-12, PD-29, PD-39, PD-90 |
| 14 Stop on completion | PD-08, PD-48, PD-54, PD-55, PD-56, PD-81 |
| 15 History | PD-19, PD-26, PD-30, PD-31 |
| 16 Failure handling | PD-13, PD-16, PD-28, PD-39, PD-40, PD-62, PD-88 |

### 19.3 Meaning of the Decisions Used

| ID | Topic |
|---|---|
| PD-05 | Innovation statuses and whether Overdue is a status |
| PD-06 | Which role is the "manager" of the manager alert and the escalation |
| PD-08 | What happens after an unsatisfactory final review |
| PD-11 | Extension process |
| PD-12 | Action for each pre-send check result (b) to (e) |
| PD-13 | Retry rules and what happens when all channels fail |
| PD-15 | Providers for WhatsApp, Email, and telephony |
| PD-16 | Consent, contact hours, time zone, contact data, and missing contact details |
| PD-17 | Team assignments |
| PD-19 | Retention periods |
| PD-23 | Progress update content and frequency |
| PD-25 | Overdue definition and cut-off time |
| PD-26 | Job frequency and history filters |
| PD-27 | Escalation levels, repetition, recipients |
| PD-28 | Message content, templates, language, call script, and events that trigger notifications |
| PD-29 | Reminder rule scope, start of "Day n", weekends and holidays |
| PD-30 | Who can see histories and personal data |
| PD-31 | Audit scope |
| PD-39 | Notifications missed after downtime |
| PD-40 | Who receives alerts about failures |
| PD-48 | Handling of open work when a user changes role, leaves, or is absent |
| PD-54 | Reopening completed or closed innovations |
| PD-55 | Manual pause or stop of reminders |
| PD-56 | Putting an innovation on hold or cancelling it |
| PD-62 | Delivery tracking and bounce handling |
| PD-64 | Source of employee data |
| PD-81 | Reminders while the innovation is Submitted for Review |
| PD-82 | Whether "Closed" is a separate status |

---

## Appendix A: Traceability

### A.1 Sections to the PDF and the Requirements

| Section | PDF Reference | Functional Requirements | Business Rules |
|---|---|---|---|
| 1 Overview | §1.1, §5, §8.2 | FR-NTF-001 to 003 | RULE-REM-01 to 03 |
| 2 Triggers | §5.2, §5.4 | FR-NTF-008, FR-NTF-010, FR-NTF-011 | RULE-REM-10, RULE-REM-21 |
| 3 WhatsApp | §5.1, §5.2, §8.2 | FR-NTF-004 | RULE-REM-01, RULE-REM-11, RULE-REM-20 |
| 4 Email | §5.1, §5.2, §8.2 | FR-NTF-005 | RULE-REM-01, RULE-REM-11, RULE-REM-20 |
| 5 Phone call | §5.1, §5.2, §8.2 | FR-NTF-006 | RULE-REM-01, RULE-REM-20, RULE-REM-22 |
| 6 Schedule | §5.2 | FR-NTF-007 to 010 | RULE-REM-03, RULE-REM-09, RULE-REM-13, RULE-REM-18, RULE-REM-19 |
| 7 Sequence | §5.2 | FR-NTF-009, FR-NTF-010, FR-ESC-003 | RULE-REM-08 |
| 8 Progress verification | §5.3 | FR-NTF-014; FR-PRG-006 | RULE-REM-04, RULE-REM-14, RULE-CAN-07 |
| 9 Completion verification | §5.3 | FR-NTF-014, FR-NTF-015 | RULE-REM-04, RULE-CAN-01, RULE-CAN-06 |
| 10 Deadline extension | §5.3 | FR-NTF-014; FR-DLN-008 | RULE-REM-15, RULE-CAN-08, RULE-DLN-08, RULE-DLN-09 |
| 11 Pending extension | §5.3 | FR-NTF-014; FR-ESC-010 | RULE-REM-16, RULE-CAN-09 |
| 12 Assignment change | §5.3 | FR-NTF-014; FR-ASN-006 | RULE-REM-17, RULE-CAN-10 |
| 13 Duplicate prevention | §5.3 | FR-NTF-016 | RULE-REM-05, RULE-CAN-02; NFR-REL-003 |
| 14 Stop on completion | §5.3 | FR-NTF-015; FR-ESC-006 | RULE-CAN-01, RULE-CAN-03 to 05; NFR-REL-004 |
| 15 History | §5.4, §7.2, §9.1 | FR-NTF-017; FR-RPT-008 to 011 | RULE-REM-06, RULE-CAN-04; NFR-PRV-003 |
| 16 Failure handling | §5.4 | FR-NTF-013, FR-NTF-018 | RULE-REM-07, RULE-REM-12, RULE-REM-22, RULE-REM-23; NFR-REL-001 to 006, NFR-AVL-006, NFR-AVL-007 |
| 17 Diagrams | §10.3, §15 | – | – |

### A.2 Match with the User Request

| Requested Item | Section |
|---|---|
| 1 Notification system overview | 1 |
| 2 Notification triggers | 2 |
| 3 WhatsApp notifications | 3 |
| 4 Email notifications | 4 |
| 5 Phone call notifications | 5 |
| 6 Reminder schedule | 6 |
| 7 Reminder sequence (Days 1, 3, 5, 8, 10, 12, 14, 15, 16) | 7 |
| 8 Progress verification | 8 |
| 9 Completion verification | 9 |
| 10 Deadline extension verification | 10 |
| 11 Pending extension verification | 11 |
| 12 Assignment change verification | 12 |
| 13 Duplicate notification prevention | 13 |
| 14 Stop reminders when completed | 14 |
| 15 Notification history | 15 |
| 16 Failure handling | 16 |
| 17 Mermaid workflow and sequence diagrams | 17 |

---

## Appendix B: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The sequence of Days 1, 3, 5, 8, 10, 12, 14, 15, and 16 matches PDF §5.2 and is shown as an **example only**.
- [ ] **No additional reminder schedule or interval has been added.**
- [ ] The six checks match PDF §5.3. The action is defined only for completion and for "already sent".
- [ ] Every missing notification rule is marked PENDING with a decision number.
- [ ] Each **Proposed** element (A-124 to A-128) is confirmed, changed, or removed.
- [ ] Each new **Pending** decision (PD-87 to PD-90) has an owner and a plan.
- [ ] Table and field names in Sections 1.5 and 8.1 are checked against `database_design.md`.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| Stage 1 requirement documents | Stage 1 | Drafts (approval pending) |
| `system_architecture.md`, `database_design.md` | Stage 2 and 3 | As referenced by `innovation_workflow.md` |
| `innovation_workflow.md`, `approval_workflow.md` | Stage 4 | Drafts for review |
| `notification_workflow.md` (this document) | Stage 4 | Draft v0.1 for review |
| `escalation_workflow.md` | Stage 4 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
