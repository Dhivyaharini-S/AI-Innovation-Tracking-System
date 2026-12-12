# Escalation Workflow

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `escalation_workflow.md`
**Location in repository:** `docs/04_Workflows/escalation_workflow.md`
**Stage:** Stage 4 – Workflow and Sequence Diagrams
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§1.1, §1.2 Objectives 8 and 9, §4 Step 8, §5.2 Day 15 and Day 16, §5.3, §9.1 Escalation_Logs, §12 Management Dashboard)
**Parent documents:** Stage 1 requirement documents (`business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md`), `system_architecture.md`, `database_design.md`, `innovation_workflow.md`, `approval_workflow.md`, `notification_workflow.md`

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
- [1. Purpose of Escalation](#1-purpose-of-escalation)
- [2. Definition of an Overdue Innovation](#2-definition-of-an-overdue-innovation)
- [3. Deadline Monitoring](#3-deadline-monitoring)
- [4. Overdue Identification](#4-overdue-identification)
- [5. Escalation Triggers](#5-escalation-triggers)
- [6. Responsible Roles](#6-responsible-roles)
- [7. Escalation Notification Channels](#7-escalation-notification-channels)
- [8. Escalation History](#8-escalation-history)
- [9. Resolution Process](#9-resolution-process)
- [10. Completion and Escalation Closure](#10-completion-and-escalation-closure)
- [11. Exception Handling](#11-exception-handling)
- [12. Escalation Workflow Diagrams](#12-escalation-workflow-diagrams)
- [13. Assumptions](#13-assumptions)
- [14. Pending Clarifications](#14-pending-clarifications)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Review and Approval](#appendix-b-review-and-approval)

---

## About This Document

### Purpose

This document describes the **escalation part of the innovation lifecycle**: how the system watches target dates, how it identifies an overdue innovation, when and to whom it escalates, how the escalation is recorded, and how the escalation ends. It expands steps **WF-08** (Overdue identification) and **WF-09** (Escalation) of `innovation_workflow.md`. The sending of the messages uses the same checks, channels, retry, and history as the other notifications described in `notification_workflow.md`.

### What This Document Does Not Do

- **It invents no escalation time limit.** The PDF gives no time limit for escalation. The timing of an escalation is set by the **escalation rules** that the Super Admin configures (FR-ESC-004). The "Day 15" and "Day 16" of the PDF are an **example schedule** only (PDF §5.2). The 60-minute target for identifying an overdue innovation in `non_functional_requirements.md` (NFR-PRF-006) is a **proposed performance target** for the system. It is not an escalation time limit.
- **It invents no escalation hierarchy.** The PDF names "the responsible manager" and, in the example, the employee and the manager. It names no escalation levels and no chain of roles (for example, Tower Lead, then Innovation Manager, then Management). None is assumed. Levels, repetition, and later recipients are pending (PD-27).
- It does not choose the role of the "responsible manager" (PD-06).
- It does not describe the notification mechanics in detail. These are in `notification_workflow.md`.
- It contains no source code.
- The technology stack is confirmed in `technology_stack.md`; this workflow document remains focused on business behavior.

### Labels

These labels follow `business_rules.md` and the earlier Stage 4 documents.

| Label | Meaning |
|---|---|
| **CONFIRMED** | The project PDF states it, or an approved document states it. The source is shown. |
| **PROPOSED** | The PDF does not state it. It is the minimum behaviour needed to deliver a confirmed requirement. It is an assumption that needs approval. |
| **PENDING (PD-xx)** | The PDF does not give enough information. No rule exists yet. A decision is needed (Section 14). |

### Statuses Used

The status names are **indicative** (A-10, PD-05). **Overdue** is shown as a marker. Whether it is a status is pending (PD-05, PD-25).

### Identifiers

| Identifier | Meaning |
|---|---|
| BR, FR, NFR | Business, functional, and non-functional requirements |
| PRM-xxx-nn | Permissions in `user_roles_and_permissions.md` |
| RULE-xxx-nn | Rules in `business_rules.md` |
| NE-xx, APP-xx, BG-xx | Components in `system_architecture.md` |
| WF-nn, ALT-nn | Workflow steps and alternate flows in `innovation_workflow.md` |
| ES-nn | Escalation process steps in this document |
| EX-nn | Exception scenarios in this document |
| A-01 to A-128, PD-01 to PD-90 | Existing assumptions and pending decisions |
| **A-129 onward, PD-91 onward** | **New in this document** |

---

## 1. Purpose of Escalation

### 1.1 Why Escalation Exists

*Source: PDF §1.1, §1.2 (Objectives 8 and 9), §4 Step 8; BR-024*

The PDF names, as a main problem, that "some projects may miss their target completion dates due to a lack of monitoring and communication". Escalation answers this problem at the last point of the follow-up: when an assigned innovation is **not completed within its timeline**, the system does not wait for someone to notice. It **escalates the issue to the responsible manager** (PDF §4 Step 8).

The PDF states two objectives that escalation serves:

| PDF Objective | Meaning for Escalation |
|---|---|
| Objective 8: Identify delayed and overdue innovations. | The system finds innovations that pass their target date without completion (Sections 3 and 4). |
| Objective 9: Escalate pending tasks to responsible managers. | The system informs the responsible manager (Sections 5 to 7). |

### 1.2 Confirmed Principles

| # | Principle | Rule | Source | Label |
|---|---|---|---|---|
| 1 | If the employee does not complete the assigned activity within the defined timeline, the system escalates the issue to the responsible manager. | RULE-ESC-01; RULE-DLN-04; FR-ESC-001, FR-ESC-002 | PDF §4 Step 8 | CONFIRMED |
| 2 | The administrator can configure escalation rules. | RULE-ESC-02; FR-ESC-004 | PDF §5.2 | CONFIRMED |
| 3 | In the example schedule, Day 15 is a Manager Alert and Day 16 is the Overdue Escalation to the employee and the manager. | RULE-ESC-03; FR-NTF-010; FR-ESC-003 | PDF §5.2 | CONFIRMED (example) |
| 4 | Every escalation is recorded in the escalation log. | RULE-ESC-04; FR-ESC-005 | PDF §9.1 | CONFIRMED |
| 5 | The checks before sending apply to escalation notifications, and escalation stops when the innovation is completed. | RULE-ESC-05; FR-ESC-006 | PDF §5.3 | CONFIRMED |
| 6 | Overdue innovations appear in the overdue lists, the dashboard, and the overdue reports. | RULE-ESC-06; FR-ESC-008; FR-DSH-006; FR-RPT-005 | PDF §7.2, §12 | CONFIRMED |
| 7 | Deadline monitoring runs in the background. A user does not need to be logged in. | RULE-DLN-03; FR-DLN-004 | PDF §5.4 | CONFIRMED |

### 1.3 What the PDF Does Not Define

The PDF does **not** define: the exact moment an innovation becomes overdue (PD-25), the difference between "delayed" and "overdue" (PD-25), the role of the responsible manager (PD-06), escalation levels, repetition, later recipients, or the response expected from the manager (PD-27), the channels of the escalation (PD-87), the action when an extension request is pending, the deadline is extended, or the assignment changed (PD-12), who can view the escalation history (PD-30), or any time limit. None is assumed.

---

## 2. Definition of an Overdue Innovation

### 2.1 Definitions

| Term | Meaning | Source | Label |
|---|---|---|---|
| Target completion date | The date set for every assigned innovation. | RULE-DLN-01; FR-DLN-001 | CONFIRMED |
| Defined timeline | The period up to the target completion date. | PDF §4 Step 8 | CONFIRMED |
| Not completed | The innovation has not been marked **Completed**. An innovation is Completed only when the manager marks it so after the final review. | RULE-CMP-02; FR-PRG-008 | CONFIRMED. "Only then" is PROPOSED (RULE-CMP-06) |
| **Overdue** | The **target completion date has passed** and the innovation is **not completed**. | FR-DLN-005; RULE-DLN-04; RULE-ESC-07 | CONFIRMED (principle). The exact cut-off time is PENDING (PD-25) |
| End of the overdue state | The overdue state is removed when the innovation is **completed** or its **deadline is extended**. | FR-DLN-005 | CONFIRMED |
| Overdue marker or status | Overdue is shown as a marker on the innovation. Whether it is a stored status or is worked out from the dates is not defined. | `innovation_workflow.md` WF-08 | PENDING (PD-05, PD-25) |
| Delayed | The PDF uses "delayed" together with "overdue" (§1.2, Objective 8) and does **not** define it. This document uses "overdue" as defined above and does not add a separate "delayed" state. | PDF §1.2 | PENDING (PD-25) |

### 2.2 What the PDF Example Shows

In the example schedule (an employee given 15 days):

| Day | Event | Meaning |
|---|---|---|
| Day 14 | Final Reminder | The last reminder before the deadline. |
| Day 15 | Deadline Notification (Manager Alert) | The deadline date. |
| Day 16 | Overdue Escalation | The first day after the deadline date. |

The example shows that the overdue escalation follows the day **after** the deadline date. It does not state the time of day at which an innovation becomes overdue, and it is an example only. The cut-off time is pending (PD-25).

### 2.3 Cases Where Overdue Is Not Defined

| Case | Status |
|---|---|
| An innovation that is Submitted for Review (the employee has finished, the manager has not yet verified) and passes its target date | PENDING (PD-81) |
| An innovation put on hold or cancelled before completion | PENDING (PD-56) |
| An innovation that is rejected or not yet assigned | Has no target date and no schedule, so it cannot be overdue. PROPOSED (RULE-CAN-06) |
| Counting of weekends and holidays, and the time zone of the deadline | PENDING (PD-29, PD-16; RULE-DLN-15, RULE-DLN-16) |

---

## 3. Deadline Monitoring

### 3.1 Overview

*Source: PDF §4 Step 7, §5.4; FR-DLN-004; RULE-DLN-02, RULE-DLN-03*

| Item | Details | Label |
|---|---|---|
| Purpose | Compare the target completion date of every active innovation with the current date, and find those that have passed it without completion. | CONFIRMED (FR-DLN-004) |
| Responsible role | **System** (the deadline monitoring function). The Super Admin does not take part in a single check. | CONFIRMED (PDF §5.4) |
| Runs | In the background, on a schedule. A user does not need to be logged in. | CONFIRMED (RULE-DLN-03) |
| Frequency | How often the check runs is not defined. | PENDING (PD-26; FR-DLN-004) |
| Proposed target | An innovation that passes the cut-off is marked Overdue within 60 minutes. This is a performance target for the system, not an escalation time limit. | PROPOSED (A-19; NFR-PRF-006) |

### 3.2 Monitoring Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| ES-01 | Scheduler (BG-01) | Starts the deadline check on its schedule. | CONFIRMED (PDF §5.4); frequency PENDING (PD-26) |
| ES-02 | Deadline monitor | Selects the **active innovations**: innovations that are assigned and not completed. Which statuses count as active (for example, whether Submitted for Review counts) is not defined. | CONFIRMED (FR-DLN-004: "all active innovations"); definition PENDING (PD-81, PD-05) |
| ES-03 | Deadline monitor | Reads the **current** status and the **current** target date of each innovation, not a copy made earlier. The latest target date counts, after any extension. | PROPOSED (A-129); CONFIRMED (FR-DLN-008: the new date is used) |
| ES-04 | Deadline monitor | Compares the target date with the current date and time, using the time basis of the system (stored in UTC, shown in the organisation's time zone). | PROPOSED (RULE-REM-13); time zone PENDING (PD-16) |
| ES-05 | Deadline monitor | Passes innovations whose target date has passed and that are not completed to overdue identification (Section 4). | CONFIRMED (FR-DLN-005) |

### 3.3 What Monitoring Also Supports

| Related Function | Description | Where Described |
|---|---|---|
| Manager Alert on the deadline date | A notification due on the deadline date for an innovation that is not completed (Day 15 in the example). It is defined by a reminder rule. | `notification_workflow.md` (Section 7); FR-NTF-010 |
| Deadline changes | Later reminders and escalation checks use the new target date after a change. | FR-DLN-008; RULE-DLN-09 (PROPOSED) |
| Dashboards and reports | Overdue innovations are counted and listed. | Section 4.3 |

### 3.4 Points Not Defined

| Point | Status |
|---|---|
| How often the deadline check runs | PENDING (PD-26) |
| The cut-off time on the target date | PENDING (PD-25) |
| Treatment of weekends and holidays | PENDING (PD-29; RULE-DLN-15) |
| The time zone used for deadlines | PENDING (PD-16; RULE-DLN-16) |
| Which statuses are monitored | PENDING (PD-05, PD-81) |

---

## 4. Overdue Identification

### 4.1 Overview

| Item | Details | Label |
|---|---|---|
| Purpose | Mark an innovation that passed its target date without completion as overdue, and make this visible. | CONFIRMED (FR-DLN-005; RULE-DLN-04) |
| Responsible role | **System**. The PDF defines the condition and the result but does not list identification as a separate step. | PROPOSED (A-115 of `innovation_workflow.md`) |
| Trigger | The monitoring (Section 3) finds an innovation whose target date has passed and that is not completed. | CONFIRMED |
| Event | `InnovationOverdue`, stored with the change. | CONFIRMED (`system_architecture.md` §5.5) |

### 4.2 Identification Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| ES-06 | System | Checks whether the target date has passed and the innovation is not completed (the definition in Section 2.1). | CONFIRMED (FR-DLN-005) |
| ES-07 | System | Checks whether an **extension request is pending**. The action for this result is not defined. | CONFIRMED (the check, PDF §5.3 check d); action PENDING (PD-12; RULE-ESC-11) |
| ES-08 | System | Checks whether the innovation is **already marked overdue in the same overdue period**. If it is, no new overdue marking is made and no second event is stored. | PROPOSED (A-131) |
| ES-09 | System | In **one transaction**, marks the innovation as **Overdue**, records the time the overdue state started, and stores the event `InnovationOverdue`. If any part fails, nothing is saved. | CONFIRMED (event); start time PROPOSED (A-131); transaction CONFIRMED (NFR-REL-007) |
| ES-10 | System | Creates an audit entry. | CONFIRMED (FR-AUD-001); scope PENDING (PD-31) |
| ES-11 | System | Starts escalation (Section 5). | CONFIRMED (FR-ESC-001) |

Identification is based on the **state of the data** at the time of the check: the target date, the current date, and the status. A check that runs late finds the same result as a check that runs on time (A-129).

### 4.3 Where an Overdue Innovation Becomes Visible

| Place | What Is Shown | Source | Label |
|---|---|---|---|
| Overdue list | Overdue innovations within the user's permitted scope: own tower for the Tower Lead, all towers for the Innovation Manager and Management, own for the Employee, assigned for the Project Manager. | FR-ESC-008; PRM-DLN-04 | CONFIRMED |
| Management Dashboard | The number of Overdue Innovations. | FR-DSH-006; PDF §12 | CONFIRMED |
| Overdue report | Each overdue innovation with assignee, target completion date, **days overdue**, and escalation status. | FR-RPT-005; PDF §7.2 | CONFIRMED. Columns Derived |
| Innovation record and My Innovations | The target date and the status or marker. | FR-DLN-003 | CONFIRMED |

How "days overdue" is counted (calendar days or working days, and from which cut-off) is not defined (PD-25, PD-29).

### 4.4 When the Overdue State Ends

| Situation | Result | Source | Label |
|---|---|---|---|
| The innovation is marked **Completed** | The overdue state is removed. | FR-DLN-005 | CONFIRMED |
| The **deadline is extended** | The overdue state is removed. The new target date is used. | FR-DLN-005; FR-DLN-008 | CONFIRMED |
| The employee updates progress | The innovation stays overdue. Progress does not end the overdue state. | RULE-DLN-10; RULE-PRG-08 | PROPOSED |
| The employee submits the work for review | The innovation can be submitted while overdue. Whether it is still overdue while waiting for the review is not defined. | RULE-CMP-08 (PROPOSED); PD-81 | PENDING (PD-81) |

---

## 5. Escalation Triggers

### 5.1 What Starts an Escalation

| # | Trigger | Description | Source | Label |
|---|---|---|---|---|
| T1 | **Overdue innovation** | The innovation is overdue (Section 4) and an **escalation rule step** applies. The system "starts escalation according to the escalation rules". | FR-ESC-001; RULE-ESC-01 | CONFIRMED |
| T2 | **Escalation rule timing** | The timing, the recipients, and the channels of the escalation are defined by the escalation rule that the Super Admin configures. In the PDF example, the Overdue Escalation is on Day 16. | FR-ESC-004; RULE-REM-03; PDF §5.2 | CONFIRMED (the rule); timing is a configuration, not a fixed limit |

### 5.2 How the Overdue Identification and the Rule Timing Fit Together

The PDF presents the overdue escalation in two ways: as a **step of the example schedule** (Day 16) and as the **result of not completing the activity within the timeline** (§4 Step 8). `innovation_workflow.md` shows the second as an event (`InnovationOverdue`) that starts the escalation.

| Question | Status |
|---|---|
| Does the overdue identification start the escalation at once, or does the escalation wait for the time defined in the rule step (Day 16 in the example)? | PENDING (PD-91) |
| If the overdue check runs after the rule time, which applies? | PENDING (PD-91) |
| Is the Day 15 Manager Alert part of the escalation (a first level), or only a reminder-rule notification? | The PDF lists it as a notification in the schedule. PENDING (PD-27) |

No time limit between "overdue" and "escalation" is assumed.

### 5.3 Checks Before Every Escalation

*Source: PDF §5.3; RULE-ESC-05; FR-ESC-010*

The six checks apply to an escalation as to every other notification. They are made on the **latest data** at the time of sending (A-124 of `notification_workflow.md`).

| Check | Question | Action for an Escalation | Label |
|---|---|---|---|
| (a) | Is the innovation completed? | **Stop.** The escalation is cancelled. | CONFIRMED (RULE-ESC-05, RULE-CAN-01) |
| (f) | Has this notification already been sent? | **Do not send again.** | CONFIRMED (RULE-REM-05) |
| (b) | Has the employee updated progress? | Not defined. Whether an employee who has updated progress is still escalated. | PENDING (PD-12, PD-89) |
| (c) | Has the deadline been extended? | The overdue state is removed (Section 4.4). Whether a pending escalation is cancelled is not defined. | CONFIRMED (overdue state); PENDING (PD-12; RULE-ESC-11) |
| (d) | Is an extension request pending? | Not defined: wait, or escalate. | PENDING (PD-12; RULE-ESC-11) |
| (e) | Has the manager changed the assignment? | Not defined. | PENDING (PD-12; RULE-ESC-11) |

### 5.4 Situations That Are **Not** Escalation Triggers

The PDF defines escalation only for an assigned innovation that is not completed within its timeline. The following are **not** defined as triggers and are not assumed:

| Situation | Status |
|---|---|
| A submission that waits for the Tower Lead's decision for a long time | Not defined. See `approval_workflow.md` (PD-50, PD-84). |
| A modification request that the employee does not answer | Not defined (PD-85). |
| A manual escalation by a user, or escalation of an innovation that is **not yet overdue** | Not defined (PD-94). |
| An innovation waiting for the final review (Submitted for Review) | Not defined (PD-81). |
| An innovation that is rejected or not yet assigned | No escalation (PROPOSED, RULE-CAN-06). |

---

## 6. Responsible Roles

### 6.1 Roles and Their Part in the Escalation

*Source: PDF §3.1, §3.2, §4 Step 8; `user_roles_and_permissions.md` (PRM-ESC-01 to 03, PRM-DLN-04, PRM-RPT-02, PRM-ASN-02, PRM-DLN-03)*

| Role | Part in the Escalation | Permissions | Label |
|---|---|---|---|
| **System** | Monitors target dates. Identifies overdue innovations. Escalates. Records every escalation. | – | CONFIRMED (PDF §5.4) |
| **Super Admin** | Configures the escalation rules: timing, recipients, and channels. Does not receive or act on an escalation. | PRM-ESC-01 (✔) | CONFIRMED (RULE-ESC-02) |
| **Responsible manager** | **Receives** the escalation. The role is not named in the PDF. | PRM-ESC-02 (Innovation Manager, Tower Lead, Project Manager, and Management are all "?") | **PENDING (PD-06; RULE-ESC-09)** |
| **Assigned employee** | **Receives** the escalation in the example (Day 16). Continues the work, updates progress, may request an extension, and submits the work for review. | PRM-ESC-02 (own); PRM-DLN-02 | CONFIRMED (FR-ESC-003; RULE-ESC-03) |
| **Tower Lead** | Sees overdue innovations of the own tower. Assignment authority is not confirmed. Whether the Tower Lead is the responsible manager is not defined. | PRM-DLN-04 (own tower); PRM-ASN-01 (pending) | CONFIRMED (view); PENDING (PD-06) |
| **Innovation Manager** | Sees overdue innovations of all towers. Whether the Innovation Manager is the responsible manager is not defined. | PRM-DLN-04 (✔) | CONFIRMED (view); PENDING (PD-06) |
| **Project Manager** | Monitors assigned innovations and deadlines. Sees overdue innovations that are assigned to the role. | PRM-DLN-04 (assigned) | CONFIRMED (PDF §3.1) |
| **Management** | Sees overdue innovations and reports in the consolidated view. Whether Management is informed of an escalation is not defined. | PRM-DLN-04 (✔); PRM-RPT-02 (✔) | CONFIRMED (view); PENDING (PD-27) |

### 6.2 Who Can Act After an Escalation

| Action | Role | Label |
|---|---|---|
| Update progress and submit the completed work | Assigned employee | CONFIRMED (FR-PRG-001, FR-PRG-007) |
| Request a deadline extension | Assigned employee | CONFIRMED (FR-DLN-006; PRM-DLN-02); employee request PROPOSED (RULE-DLN-07) |
| Decide on an extension request or extend a deadline | Not defined. | PENDING (PD-11; PRM-DLN-03) |
| Change the assignment | "Manager". Not defined. | PENDING (PD-06; PRM-ASN-02) |
| Mark the innovation Completed after the final review | The authorised manager. Not defined. | PENDING (PD-06; FR-PRG-008) |

### 6.3 Escalation Hierarchy

| Question | Answer in the Project Documents | Label |
|---|---|---|
| Is there more than one escalation level? | **Not defined.** The PDF shows one escalation step. | PENDING (PD-27; RULE-ESC-10) |
| Who receives a later escalation if the innovation stays overdue? | **Not defined.** | PENDING (PD-27) |
| Is there a chain of roles (for example, from the Tower Lead upward)? | **Not defined.** None is assumed. | PENDING (PD-27, PD-06) |
| Is Management informed? | **Not defined.** | PENDING (PD-27) |
| What happens when no responsible manager can be found, or the manager is absent? | **Not defined.** | PENDING (PD-06, PD-48) |

As in `innovation_workflow.md` (A-118), a step that the PDF gives to "the manager" is shown with the role "not named" and is not given to any role until PD-06 is decided.

---

## 7. Escalation Notification Channels

### 7.1 Overview

| Item | Details | Source | Label |
|---|---|---|---|
| Available channels | WhatsApp, Email, and automated phone call. | PDF §5.1; FR-NTF-001 | CONFIRMED |
| Channels used for the escalation | Defined by the **escalation rule** (timing, recipients, and channels). | FR-ESC-004 | CONFIRMED |
| Channel of the Day 16 Overdue Escalation in the example | **Not stated.** The PDF lists "Employee + Manager" in the Channel column. This names the recipients. | PDF §5.2 | PENDING (PD-87) |
| Channel of the Day 15 Manager Alert in the example | **Not stated.** The PDF lists "Manager Alert" in the Channel column. | PDF §5.2 | PENDING (PD-87) |
| Recipients in the example | Day 16: the employee and the manager. | RULE-ESC-03; FR-ESC-003 | CONFIRMED (example) |

No channel is assumed for the escalation. Escalation messages by WhatsApp, Email, or phone call are possible, but which are used is decided by the rule.

### 7.2 How the Escalation Is Sent

*Source: `system_architecture.md` (Escalation Manager NE-09, which "uses the same checks, adapters, retry, and log as other notifications")*

| Step | Actor | Action | Label |
|---|---|---|---|
| ES-12 | Escalation Manager (NE-09) | Receives the event `InnovationOverdue`. Ignores a repeat of the same event. | CONFIRMED (event); repeat handling PROPOSED (A-131) |
| ES-13 | Escalation Manager | Reads the active **escalation rule**: timing, recipients, channels. | CONFIRMED (FR-ESC-004) |
| ES-14 | Pre-Send Checker (NE-03) | Runs the six checks on the latest data (Section 5.3). | CONFIRMED (RULE-ESC-05) |
| ES-15 | Escalation Manager | Identifies the **responsible manager** and the assigned employee. The role of the manager is not defined. | CONFIRMED (FR-ESC-002); role PENDING (PD-06) |
| ES-16 | Recipient and Template Resolver (NE-04) | Finds each recipient's contact for the channel, checks consent and contact hours, and builds the message. | PENDING (PD-16, PD-28) |
| ES-17 | Channel adapter (NE-05, NE-06, or NE-07) | Sends the message through the external service. | CONFIRMED |
| ES-18 | Retry Manager (NE-08) | Retries a failed send under the retry rules. | CONFIRMED (concept); rules PENDING (PD-13) |
| ES-19 | Logger (NE-10) | Records the result (Section 8). | CONFIRMED (FR-NTF-017, FR-ESC-005) |

### 7.3 Points That Apply to Escalation Messages

| Point | Status |
|---|---|
| The message contains only the minimum necessary information: Innovation ID, title, deadline, and required action. | PROPOSED (RULE-REM-11; NFR-PRV-005) |
| Content, language, templates, and the phone call script for an escalation | PENDING (PD-28) |
| Consent and contact hours for escalation by WhatsApp or phone call (a late-night call to a manager, for example) | PENDING (PD-16) |
| Whether the manager and the employee receive the same message or different ones | PENDING (PD-28) |
| Delivery status and bounce handling | PENDING (PD-62) |
| Provider for each channel | PENDING (PD-15) |

---

## 8. Escalation History

### 8.1 What Is Recorded

*Source: PDF §9.1 (Escalation_Logs); FR-ESC-005, FR-ESC-009; RULE-ESC-04, RULE-ESC-08*

| Item | Description | Label |
|---|---|---|
| Innovation | The innovation that was escalated | CONFIRMED (FR-ESC-005) |
| Recipients | Who the escalation was sent to (for example, the employee and the manager) | CONFIRMED |
| Channel | The channel used | CONFIRMED |
| Date and time | When the escalation was made | CONFIRMED |
| Outcome | The result, for example sent, delivered, or failed | CONFIRMED |
| Cancelled escalation | A pending escalation that was cancelled, with the reason (for example, innovation completed) | PROPOSED (RULE-CAN-04) |

### 8.2 Where the Records Are Kept

| Record | Content | Purpose | Label |
|---|---|---|---|
| Escalation history (Escalation_Logs) | The escalation itself: innovation, recipients, channel, date and time, outcome | Shows what escalations occurred for an innovation | CONFIRMED (PDF §9.1) |
| Notification history (Notification_Logs) | Each attempt to send, each retry, each skip, each cancellation | Shows the delivery | CONFIRMED (FR-NTF-017); skips PROPOSED (A-128 of `notification_workflow.md`) |
| Overdue report | Escalation status for each overdue innovation | Management view | CONFIRMED (FR-RPT-005) |
| Audit log | The overdue marking and the configuration changes to escalation rules | Accountability | CONFIRMED (FR-AUD-001); scope PENDING (PD-31) |

### 8.3 Viewing the History

| Item | Details | Label |
|---|---|---|
| Where | On the innovation, as the escalation history. | CONFIRMED (FR-ESC-009) |
| Employee | Sees own escalations. | CONFIRMED (PRM-ESC-03: own, with conditions) |
| Other roles | Who can see the escalation history is not defined. | PENDING (PD-30; RULE-ESC-12) |
| Retention | The history stays after the innovation is completed. The retention period is not defined. | CONFIRMED (FR-RPT-011 for notifications); PENDING (PD-19) |
| Masking | Contact details are shown masked in lists and logs. | CONFIRMED (NFR-PRV-003) |

---

## 9. Resolution Process

### 9.1 What the PDF Defines

The PDF defines the escalation and its notification. It does **not** define a **resolution process**: it does not say what the manager must do, within what time, or how an escalation is resolved. The functions the PDF names are available to resolve an overdue innovation: the employee can complete the work, the deadline can be extended, and the manager can change the assignment. This section shows how each route affects the overdue state and the escalation. No new rule is added.

### 9.2 Ways an Overdue Situation Is Resolved

| Route | What Happens | Overdue State | Escalation | Label |
|---|---|---|---|---|
| **A. The work is completed** | The employee submits the work for review (WF-10). The authorised manager verifies and marks it Completed (WF-11). | Removed | Pending escalations stop (Section 10). | CONFIRMED (FR-DLN-005, FR-ESC-006); submission while overdue PROPOSED (RULE-CMP-08) |
| **B. The deadline is extended** | An extension is approved. The target date changes. The previous date and the decision are kept. The new date is used for later checks. | Removed | Whether a pending escalation is cancelled is not defined. | CONFIRMED (FR-DLN-005, FR-DLN-007, FR-DLN-008); process PENDING (PD-11); action PENDING (PD-12) |
| **C. The assignment is changed** | A manager assigns the innovation to another employee or team. | Not defined: whether the innovation stays overdue for the new assignee. | Not defined. | CONFIRMED (FR-ASN-006); PENDING (PD-06, PD-12; RULE-CAN-10) |
| **D. The employee updates progress** | A new progress update is recorded. | **Stays overdue.** | Continues. Whether an employee who has updated progress is still escalated is not defined. | PROPOSED (RULE-DLN-10); PENDING (PD-12, PD-89) |
| **E. Nothing changes** | The innovation stays overdue. | Stays overdue | Whether the escalation is repeated, goes to a higher level, or stops after the first one is not defined. | PENDING (PD-27) |

### 9.3 Resolution Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| ES-20 | Responsible manager | Receives the escalation. What the manager must or can do is not defined. | CONFIRMED (receipt); action PENDING (PD-27) |
| ES-21 | Assigned employee | Continues the work and may request an extension. | CONFIRMED (FR-PRG-001, FR-DLN-006) |
| ES-22 | Authorised user | Decides on an extension request, if one exists. | PENDING (PD-11) |
| ES-23 | System | Applies the change (new date, new assignee, or completion) and updates the overdue state and the schedule. | CONFIRMED (FR-DLN-005, FR-DLN-008) |
| ES-24 | System | Records the change in the history and the audit log. | CONFIRMED (FR-AUD-001) |

### 9.4 Points Not Defined

| Point | Status |
|---|---|
| The response expected from the manager and the time allowed for it | PENDING (PD-27) |
| Whether the manager can **acknowledge** an escalation, record a comment or action, or close it without completion (for example, by accepting a delay), and whether the system records this | PENDING (PD-92) |
| The extension process: who decides, whether a reason is required, and how many extensions are allowed | PENDING (PD-11) |
| Putting an innovation on hold or cancelling it | PENDING (PD-56) |

---

## 10. Completion and Escalation Closure

### 10.1 Meaning of Closure

The PDF has an **escalation log** (Escalation_Logs). It does not describe an escalation as a case with its own status. In this document, an escalation is **closed** when **no further escalation notification will be sent** for the innovation and all pending escalation notifications are cancelled (A-130).

### 10.2 Closure on Completion

*Source: PDF §5.3; FR-ESC-006; FR-NTF-015; RULE-ESC-05; RULE-CAN-01, RULE-CAN-03 to 05*

| Step | Actor | Action | Label |
|---|---|---|---|
| ES-25 | Authorised manager | Marks the innovation **Completed** after the final review (WF-11). The status, completion date, and the verifier are saved with the event `InnovationCompleted` in one transaction. | CONFIRMED (FR-PRG-008); details PROPOSED (RULE-CMP-07) |
| ES-26 | System | The **overdue state is removed**. The innovation leaves the overdue list. | CONFIRMED (FR-DLN-005) |
| ES-27 | Escalation Manager (NE-09) and Cancellation Handler (NE-01) | Receive `InnovationCompleted`. Find all escalations, retries, and reminders of the innovation that are **not yet sent**. | CONFIRMED (FR-ESC-006); retries PROPOSED (RULE-CAN-03) |
| ES-28 | System | Sets each to **Cancelled** with the reason (for example, "innovation completed") and records it in the history. | PROPOSED (RULE-CAN-04) |
| ES-29 | System | Notifications and escalations **already sent** are not recalled. | PROPOSED (RULE-CAN-05) |
| ES-30 | System | The escalation history and the notification history **remain** for review. | CONFIRMED (FR-RPT-011); retention PENDING (PD-19) |

**Second safeguard.** A notification that falls due between the completion and the handling of the event is stopped by the send-time check (a), because the checks read the latest status (`notification_workflow.md`, A-124). After completion, **0** reminders or escalations are sent (NFR-REL-004).

### 10.3 Other Ways an Escalation Can End

| Situation | Result | Label |
|---|---|---|
| The deadline is extended | The overdue state is removed. Whether pending escalations are cancelled, and how the schedule is replanned, is not defined. | CONFIRMED (overdue state); PENDING (PD-12; RULE-CAN-08) |
| The innovation is put on hold or cancelled | Not defined. | PENDING (PD-56; RULE-CAN-12) |
| The assignee is deactivated or changes role or tower | Not defined. | PENDING (PD-48; RULE-CAN-13) |
| An authorised user stops the escalation manually | Not defined. | PENDING (PD-55; RULE-CAN-14) |
| The innovation is waiting for the final review | Not defined: continue, pause, or stop. | PENDING (PD-81) |
| The final review is not satisfactory, or a completed innovation is reopened | Not defined: whether escalation restarts. | PENDING (PD-08, PD-54; RULE-CAN-11) |

### 10.4 Recording the Closure

Whether the closure is recorded on the escalation history with its **date and reason** (for example, completed, or extended), and which situations close an escalation, are not defined (PD-93).

---

## 11. Exception Handling

| ID | Scenario | Handling | Label |
|---|---|---|---|
| EX-01 | An **extension request is pending** when the innovation becomes overdue. | The check finds the request. Whether the system waits, escalates, or marks the innovation overdue and escalates later is not defined. | PENDING (PD-12, PD-11; RULE-ESC-11) |
| EX-02 | The **deadline is extended** after the innovation is marked overdue or after an escalation. | The overdue state is removed. The new date is used. Pending escalations: not defined. | CONFIRMED (FR-DLN-005, FR-DLN-008); PENDING (PD-12) |
| EX-03 | The **assignment is changed** after an escalation. | Not defined: the effect on the overdue state and on later escalations. | PENDING (PD-12, PD-06) |
| EX-04 | The **responsible manager cannot be identified**, is absent, or is deactivated. | Not defined. No substitute is assumed. | PENDING (PD-06, PD-48) |
| EX-05 | The recipient has **no valid contact** for the channel, has **not consented**, or the time is **outside permitted contact hours**. | Not defined: skip, use another channel, or alert an administrator. | PENDING (PD-16; FR-NTF-013; NFR-PRV-004) |
| EX-06 | A send **fails**. | The failure is recorded and the send is retried. Number of attempts, interval, and use of another channel are not defined. | CONFIRMED (RULE-REM-07); PENDING (PD-13) |
| EX-07 | **All channels fail** for a recipient. | Not defined. | PENDING (PD-13) |
| EX-08 | One channel is unavailable. | The other channels keep working. | CONFIRMED (NFR-REL-005); PROPOSED (RULE-REM-12) |
| EX-09 | The **same escalation** could be sent twice (a repeated event, a repeated job, a restart). | The escalation is not sent again. Check (f) and the unique identity of each notification prevent it. A retry of a failed send is an attempt of the same notification. | CONFIRMED (RULE-REM-05, NFR-REL-003) |
| EX-10 | The innovation **stays overdue** for a long time. | Not defined: whether the escalation repeats, goes to another level, or stops. **No repetition and no later level is assumed.** | PENDING (PD-27; A-132) |
| EX-11 | The system was **down** when the innovation became overdue or when the escalation was due. | Identification uses the state of the data, so a later check finds the same overdue innovation (A-129). Whether a missed escalation is sent late, skipped, or rescheduled is not defined. | PROPOSED (A-129); PENDING (PD-39) |
| EX-12 | The innovation is **completed at the same time** as the escalation is due. | The send-time check (a) stops the escalation. | PROPOSED (A-124 of `notification_workflow.md`); CONFIRMED (RULE-CAN-01) |
| EX-13 | The innovation is **Submitted for Review** and passes its target date. | Not defined. | PENDING (PD-81) |
| EX-14 | The innovation is **put on hold**, **cancelled**, or **paused**. | Not defined. | PENDING (PD-55, PD-56) |
| EX-15 | The innovation is **reopened**, or the final review is **not satisfactory**. | Not defined. | PENDING (PD-08, PD-54) |
| EX-16 | The innovation is a **team assignment**. | Who is the employee recipient is not defined. | PENDING (PD-17) |
| EX-17 | The target date is at the **boundary** (cut-off time, weekend, holiday, or time zone). | Not defined. | PENDING (PD-25, PD-29, PD-16) |
| EX-18 | The **overdue marking or the escalation record cannot be saved**. | The transaction is rolled back. The data stays unchanged. The next check repeats the work. An alert goes to the responsible person, who is not defined. | CONFIRMED (NFR-REL-007, NFR-AVL-006); PENDING (PD-40) |
| EX-19 | The innovation was **rejected or never assigned**. | No schedule and no escalation exist. | PROPOSED (RULE-CAN-06) |
| EX-20 | The innovation becomes overdue **more than once** (overdue, then extended, then overdue again). | Each overdue period is handled on its own, with its own start. | PROPOSED (A-131) |

---

## 12. Escalation Workflow Diagrams

### 12.1 Escalation Workflow

The diagram shows the escalation from deadline monitoring to closure. Dashed boxes show points that are **pending clarification**. The diagram contains no time limit.

```mermaid
flowchart TD
    M1["Deadline monitoring runs in the background - frequency pending PD-26"]
    M2["Read the latest status and target date of each active innovation"]
    D1{"Target date passed and not completed?"}
    N1["No action - checked again at the next run"]
    D2{"Already marked overdue in this overdue period?"}
    N2["Already identified - repetition and later levels pending PD-27"]
    O1["Mark Overdue and record the start - store event InnovationOverdue once"]
    O2["Overdue list, dashboard count, and overdue report updated"]
    E1["Escalation Manager reads the escalation rule - timing, recipients, channels"]
    T{"Is the rule step due? Relation to overdue marking pending PD-91"}
    W["Wait until the rule step is due"]
    C1{"Pre-send checks on the latest data"}
    X1["Completed - escalation cancelled - confirmed"]
    X2["Already sent - do not send again - confirmed"]
    P1["Progress, extension, pending request, or assignment change found - action pending PD-12"]
    R1["Identify the responsible manager - role pending PD-06 - and the assigned employee"]
    R2["Resolve contacts, consent, contact hours, and message - pending PD-16 and PD-28"]
    S1["Send the escalation through the channels set in the rule - channels pending PD-87"]
    F{"Send accepted?"}
    F1["Record the failed attempt and retry - rules pending PD-13"]
    H1["Record the escalation in the escalation history and the notification history"]
    RES{"What happens next?"}
    A["Work completed and the manager marks Completed"]
    B["Deadline extended"]
    C["Assignment changed"]
    D["Innovation stays overdue"]
    CL["Overdue state removed - pending escalations cancelled - escalation closed"]
    EXT["Overdue state removed - new target date used - pending escalations pending PD-12"]
    AS["Effect pending PD-06 and PD-12"]
    ST["Repetition, later levels, and expected response pending PD-27"]

    M1 --> M2
    M2 --> D1
    D1 -->|No| N1
    D1 -->|Yes| D2
    D2 -->|Yes| N2
    D2 -->|No| O1
    O1 --> O2
    O1 --> E1
    E1 --> T
    T -->|No| W
    W --> T
    T -->|Yes| C1
    C1 -->|"Completed"| X1
    C1 -->|"Already sent"| X2
    C1 -->|"Other change found"| P1
    C1 -->|"No change"| R1
    R1 --> R2
    R2 --> S1
    S1 --> F
    F -->|No| F1
    F1 --> S1
    F -->|Yes| H1
    X1 --> H1
    X2 --> H1
    P1 -.-> H1
    H1 --> RES
    RES --> A
    RES --> B
    RES --> C
    RES --> D
    A --> CL
    B --> EXT
    C --> AS
    D --> ST

    classDef pending stroke-dasharray: 5 5
    class N2,T,P1,R1,R2,S1,F1,EXT,AS,ST pending
```

### 12.2 Sequence Diagram: Overdue Identification and Escalation

```mermaid
sequenceDiagram
    autonumber
    participant SCH as Scheduler
    participant MON as Deadline Monitor
    participant INN as Innovation records
    participant EVT as Event Store
    participant ESC as Escalation Manager
    participant RUL as Escalation Rules
    participant CHK as Pre-Send Checker
    participant RES as Recipient and Template Resolver
    participant AD as Channel Adapters
    participant PRV as External Providers
    participant LOG as Escalation and Notification History
    SCH->>MON: Start the deadline check
    MON->>INN: Read the latest status and target date of active innovations
    INN-->>MON: Innovations past the target date and not completed
    MON->>INN: Mark Overdue and record the start
    MON->>EVT: Store InnovationOverdue in the same transaction
    EVT-->>ESC: Event delivered
    ESC->>RUL: Read timing, recipients, and channels
    ESC->>CHK: Run the six checks
    CHK->>INN: Read the latest status, progress, target date, requests, and assignment
    INN-->>CHK: Latest data
    alt Completed or already sent
        CHK-->>ESC: Stop
        ESC->>LOG: Record cancellation or skip with reason
    else Other change found
        CHK-->>ESC: Policy point - action pending PD-12
        ESC->>LOG: Record result and reason
    else No change
        ESC->>RES: Find the responsible manager and the employee - manager role pending PD-06
        RES-->>ESC: Recipients, contacts, and message
        ESC->>AD: Send through the channels of the rule - channels pending PD-87
        AD->>PRV: Provider requests
        PRV-->>AD: Accepted, failed, or unknown
        AD-->>ESC: Results
        ESC->>LOG: Record the escalation and the results
    end
```

### 12.3 State Diagram: The Overdue State

*The status names are indicative. The transitions marked pending have no decision yet.*

```mermaid
stateDiagram-v2
    state "Not overdue - assigned or in progress" as Active
    state "Submitted for Review" as InReview
    [*] --> Active : Assigned with a target date
    Active --> Overdue : Target date passes and not completed
    Overdue --> Active : Deadline extended
    Overdue --> Overdue : Progress updated - stays overdue
    Overdue --> InReview : Employee submits the work - overdue state in review pending PD-81
    Active --> InReview : Employee submits the work
    InReview --> Completed : Manager verifies - overdue state removed
    InReview --> Active : Not satisfactory - pending PD-08
    Completed --> [*] : Pending escalations cancelled
```

---

## 13. Assumptions

These assumptions extend A-01 to A-128. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-129 | Overdue identification is based on the **current state of the data**: the latest target date, the current date and time, and the current status. A check that runs late or twice gives the same result. | FR-DLN-005 defines overdue by a condition, not by an event. FR-DLN-008 says the new date is used after a change. `notification_workflow.md` A-124 applies the same principle to the pre-send checks. | Sections 3.2, 4.2; PD-39 |
| A-130 | An escalation is a **record** in the escalation history plus the notifications sent for it, not a separate case with its own status. An escalation is **closed** when no further escalation notification will be sent and pending ones are cancelled. | The PDF names an escalation log (Escalation_Logs) and no escalation status. | Section 10; PD-93 |
| A-131 | Each period in which an innovation is overdue is handled **once**: the overdue start is recorded once, the event `InnovationOverdue` is stored once, and a repeated check or event creates no second marking. An innovation that is extended and later overdue again starts a **new** overdue period. | FR-DLN-005 removes the overdue state when the deadline is extended. NFR-REL-003 requires that no notification is sent twice. | Sections 4.2, 7.2; EX-20 |
| A-132 | Until PD-27 is decided, an escalation takes place **only** as defined by the active escalation rule steps. **No repetition and no later escalation level is assumed.** | The PDF shows one escalation step and defines no levels. | Sections 5.2, 6.3; EX-10 |

---

## 14. Pending Clarifications

### 14.1 New Pending Decisions

| ID | Question | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-91 | Is the overdue escalation started by the **overdue identification** (the event `InnovationOverdue`), or by its **own time in the escalation rule** (Day 16 in the example)? If the two differ, which one applies? | The PDF shows the escalation both as a schedule step (Day 16) and as the result of not completing within the timeline (§4 Step 8). The answer decides when the first escalation is sent. No time limit is assumed. | `database_schema.sql`, `test_cases.md` | Open |
| PD-92 | Can the responsible manager **acknowledge** an escalation, record a **comment or action**, or **close** it without completion (for example, by accepting a delay)? Does the system record this? | The PDF defines no manager action. PD-27 asks what response is expected, but does not decide whether the system records a response. | `screen_design.md`, `api_specification.md` | Open |
| PD-93 | How is an escalation **closed and recorded**: only by completion, or also by extension, reassignment, hold, or cancellation? Are the **date and reason of the closure** recorded in the escalation history? | The PDF has an escalation log but no closure. RULE-CAN-04 (proposed) records cancelled notifications with the reason. | `database_schema.sql` | Open |
| PD-94 | Can an authorised user trigger an escalation **manually**, or escalate an innovation that is **not yet overdue**? | The PDF defines only the automatic escalation of an overdue innovation. | `user_roles_and_permissions.md` revision | Open |

### 14.2 Pending Clarifications by Section

| Section | Pending Decisions |
|---|---|
| 2 Definition of overdue | PD-05, PD-16, PD-25, PD-29, PD-56, PD-81 |
| 3 Deadline monitoring | PD-05, PD-16, PD-25, PD-26, PD-29, PD-81 |
| 4 Overdue identification | PD-12, PD-25, PD-29, PD-31, PD-81 |
| 5 Escalation triggers | PD-12, PD-27, PD-50, PD-81, PD-84, PD-85, PD-89, PD-91, PD-94 |
| 6 Responsible roles | PD-06, PD-11, PD-27, PD-48 |
| 7 Channels | PD-13, PD-15, PD-16, PD-28, PD-62, PD-87 |
| 8 Escalation history | PD-19, PD-30, PD-31 |
| 9 Resolution process | PD-06, PD-11, PD-12, PD-27, PD-56, PD-81, PD-89, PD-92 |
| 10 Closure | PD-08, PD-12, PD-19, PD-48, PD-54, PD-55, PD-56, PD-81, PD-93 |
| 11 Exceptions | PD-06, PD-08, PD-11, PD-12, PD-13, PD-16, PD-17, PD-25, PD-27, PD-29, PD-39, PD-40, PD-48, PD-54, PD-55, PD-56, PD-81 |

### 14.3 Meaning of the Decisions Used

| ID | Topic |
|---|---|
| PD-05 | Innovation statuses and whether Overdue is a status |
| PD-06 | Which role performs each "manager" step, including the responsible manager |
| PD-08 | What happens after an unsatisfactory final review |
| PD-11 | Extension process |
| PD-12 | Action for each pre-send check result (b) to (e) |
| PD-13 | Retry rules and what happens when all channels fail |
| PD-15 | Providers for WhatsApp, Email, and telephony |
| PD-16 | Consent, contact hours, time zone, and missing contact details |
| PD-17 | Team assignments |
| PD-19 | Retention periods |
| PD-25 | Definition of overdue and delayed, and the cut-off time |
| PD-26 | Job frequency |
| PD-27 | Escalation levels, repetition, later recipients, expected response, and whether Management is informed |
| PD-28 | Message content, templates, language, and call script |
| PD-29 | Weekends, holidays, and the start of "Day n" |
| PD-30 | Who can see histories and personal data |
| PD-31 | Audit scope |
| PD-39 | Notifications missed after downtime |
| PD-40 | Who receives alerts about failures |
| PD-48 | Handling of open work when a user changes role, leaves, or is absent |
| PD-50 | Review time limit and reminders for the Tower Lead |
| PD-54 | Reopening completed or closed innovations |
| PD-55 | Manual pause or stop of reminders |
| PD-56 | Putting an innovation on hold or cancelling it |
| PD-62 | Delivery tracking and bounce handling |
| PD-81 | Reminders and overdue marking while the innovation is Submitted for Review |
| PD-84 | Approval hierarchy and limits |
| PD-85 | Limits and timing for modification cycles |
| PD-87 | Channels for the Day 15 Manager Alert and the Day 16 Overdue Escalation |
| PD-89 | What counts as "the employee has updated progress" |

---

## Appendix A: Traceability

### A.1 Sections to the PDF and the Requirements

| Section | PDF Reference | Functional Requirements | Business Rules |
|---|---|---|---|
| 1 Purpose | §1.1, §1.2 (8, 9), §4 Step 8 | FR-ESC-001, FR-ESC-002 | RULE-ESC-01, RULE-DLN-04 |
| 2 Definition of overdue | §1.2 (8), §4 Step 8, §5.2 | FR-DLN-005 | RULE-DLN-04, RULE-ESC-07, RULE-DLN-10, RULE-DLN-12 |
| 3 Deadline monitoring | §4 Step 7, §5.4 | FR-DLN-003, FR-DLN-004, FR-DLN-008 | RULE-DLN-02, RULE-DLN-03, RULE-DLN-09, RULE-DLN-15, RULE-DLN-16 |
| 4 Overdue identification | §4 Step 8, §7.2, §12 | FR-DLN-005, FR-ESC-001, FR-ESC-008; FR-DSH-006; FR-RPT-005 | RULE-ESC-06, RULE-ESC-07 |
| 5 Triggers | §4 Step 8, §5.2, §5.3 | FR-ESC-001, FR-ESC-004, FR-ESC-007, FR-ESC-010 | RULE-ESC-01, RULE-ESC-05, RULE-ESC-10, RULE-ESC-11 |
| 6 Roles | §3.1, §3.2, §4 Step 8 | FR-ESC-002, FR-ESC-003, FR-ESC-004 | RULE-ESC-02, RULE-ESC-03, RULE-ESC-09 |
| 7 Channels | §5.1, §5.2 | FR-NTF-001, FR-ESC-003, FR-ESC-004 | RULE-REM-01, RULE-REM-08, RULE-REM-11 |
| 8 Escalation history | §9.1 | FR-ESC-005, FR-ESC-009 | RULE-ESC-04, RULE-ESC-08, RULE-ESC-12 |
| 9 Resolution | §4 Steps 8–10, §5.3 | FR-DLN-006 to 008, FR-ASN-006, FR-PRG-007, FR-PRG-008 | RULE-DLN-14, RULE-CMP-08 |
| 10 Closure | §5.3 | FR-ESC-006, FR-NTF-015 | RULE-CAN-01, RULE-CAN-03 to 05, RULE-ESC-05 |
| 11 Exceptions | §5.3, §5.4 | FR-ESC-010, FR-NTF-013, FR-NTF-018 | RULE-CAN-06 to 14; NFR-REL-003 to 007 |
| 12 Diagrams | §10.3, §15 | – | – |

### A.2 Match with the User Request

| Requested Item | Section |
|---|---|
| 1 Purpose of escalation | 1 |
| 2 Definition of overdue innovation | 2 |
| 3 Deadline monitoring | 3 |
| 4 Overdue identification | 4 |
| 5 Escalation triggers | 5 |
| 6 Responsible roles | 6 |
| 7 Escalation notification channels | 7 |
| 8 Escalation history | 8 |
| 9 Resolution process | 9 |
| 10 Completion and escalation closure | 10 |
| 11 Exception handling | 11 |
| 12 Mermaid escalation workflow diagram | 12 |

### A.3 Link to the Other Stage 4 Documents

| This Document | Other Document |
|---|---|
| Sections 3 and 4 (monitoring, identification) | `innovation_workflow.md` WF-08 |
| Sections 5 to 8 (escalation) | `innovation_workflow.md` WF-09 |
| Sections 5.3, 7, 10 (checks, channels, stop) | `notification_workflow.md` Sections 8 to 16 |
| Section 9 (extension, reassignment) | `innovation_workflow.md` ALT-03, ALT-04 |
| Section 10 (completion) | `innovation_workflow.md` WF-11, ALT-05, ALT-07 |
| Section 5.4 (not an escalation trigger) | `approval_workflow.md` Section 11 (EX-09, EX-10) |

---

## Appendix B: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The escalation matches PDF §4 Step 8 and §5.2 (Day 15 and Day 16, shown as an example only).
- [ ] **No escalation time limit has been invented.** The 60-minute target is shown only as a proposed performance target for overdue identification.
- [ ] **No escalation hierarchy, level, or chain of roles has been assumed.**
- [ ] The definition of overdue follows FR-DLN-005. "Delayed" is not defined (PD-25).
- [ ] Every unconfirmed detail is marked PENDING with a decision number.
- [ ] Each **Proposed** element (A-129 to A-132) is confirmed, changed, or removed.
- [ ] Each new **Pending** decision (PD-91 to PD-94) has an owner and a plan.
- [ ] Table and field names are checked against `database_design.md`.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| Stage 1 requirement documents | Stage 1 | Drafts (approval pending) |
| `system_architecture.md`, `database_design.md` | Stage 2 and 3 | As referenced by `innovation_workflow.md` |
| `innovation_workflow.md`, `approval_workflow.md`, `notification_workflow.md` | Stage 4 | Drafts for review |
| `escalation_workflow.md` (this document) | Stage 4 | Draft v0.1 for review |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
