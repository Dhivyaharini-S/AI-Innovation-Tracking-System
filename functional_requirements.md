# Functional Requirements Document (FRD)

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `functional_requirements.md`
**Location in repository:** `docs/01_Requirements/functional_requirements.md`
**Stage:** Stage 1 – Requirement Analysis
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project"
**Parent document:** `business_requirements.md` (v0.3)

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
- [Common Definitions](#common-definitions)
- [1. User Authentication](#1-user-authentication)
- [2. Innovation Submission](#2-innovation-submission)
- [3. Tower Management](#3-tower-management)
- [4. Approval and Rejection](#4-approval-and-rejection)
- [5. Innovation Assignment](#5-innovation-assignment)
- [6. Deadline Management](#6-deadline-management)
- [7. Progress Tracking](#7-progress-tracking)
- [8. Automated Notifications](#8-automated-notifications)
- [9. Overdue Escalation](#9-overdue-escalation)
- [10. Management Dashboard](#10-management-dashboard)
- [11. Reports and Notification History](#11-reports-and-notification-history)
- [12. Audit Logging and System Configuration](#12-audit-logging-and-system-configuration)
- [13. Assumptions](#13-assumptions)
- [14. Pending Decisions and Open Questions](#14-pending-decisions-and-open-questions)
- [Appendix A: Traceability from Business Requirements to Functional Requirements](#appendix-a-traceability-from-business-requirements-to-functional-requirements)
- [Appendix B: Requirement Count Summary](#appendix-b-requirement-count-summary)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

This document describes **what the system must do**. Each functional requirement has a unique ID, a description, and the expected system behaviour. It turns the business requirements in `business_requirements.md` into testable system functions.

This document does **not** describe how the system is built. It contains no source code and does not select a backend technology. The technology stack is confirmed and recorded in `technology_stack.md`.

### How Requirements Are Written

Each requirement table has these columns:

| Column | Meaning |
|---|---|
| **ID** | Unique requirement ID, in the format `FR-<MODULE>-<NUMBER>`. |
| **Requirement** | What the system must provide. |
| **Expected System Behaviour** | What the system does when the requirement is used. |
| **Basis** | The business requirement (BR) and the project PDF section that support it. |
| **Type** | How firmly the PDF supports the requirement (see below). |

### Requirement Types

| Type | Meaning |
|---|---|
| **Stated** | The requirement is stated directly in the project PDF or the project scope. |
| **Derived** | The requirement is the minimum system behaviour needed to deliver a stated requirement. It is not worded this way in the PDF. Please confirm it. |
| **Pending** | The PDF does not give enough detail. The behaviour shown is partial, and a decision is needed. The decision is listed as PD-xx in [Section 14](#14-pending-decisions-and-open-questions). |

### Module Codes

| Section | Module | Code |
|---|---|---|
| 1 | User Authentication | `AUTH` |
| 2 | Innovation Submission | `SUB` |
| 3 | Tower Management | `TWR` |
| 4 | Approval and Rejection | `APR` |
| 5 | Innovation Assignment | `ASN` |
| 6 | Deadline Management | `DLN` |
| 7 | Progress Tracking | `PRG` |
| 8 | Automated Notifications | `NTF` |
| 9 | Overdue Escalation | `ESC` |
| 10 | Management Dashboard | `DSH` |
| 11 | Reports and Notification History | `RPT` |
| 12 | Audit Logging and System Configuration | `AUD` |

### Identifiers Used from Other Documents

| Identifier | Defined In | Meaning |
|---|---|---|
| BR-xxx | `business_requirements.md` | Business requirement |
| OBJ-xx | `business_requirements.md` | Project objective |
| A-01 to A-08, PD-01 to PD-19 | `business_requirements.md` | Assumptions and pending decisions from the BRD |
| A-09 onward, PD-20 onward | This document | New assumptions and pending decisions |

---

## Common Definitions

### Actors

*Source: PDF §3.1*

| Actor | Responsibilities |
|---|---|
| Super Admin | Manages the complete application. |
| Innovation Manager | Monitors all innovation activities. |
| Tower Lead | Reviews and approves innovations within a tower. |
| Employee | Submits innovation ideas and updates progress. |
| Project Manager | Monitors assigned innovations and deadlines. |
| Management | Views overall innovation performance. |
| System (Automated Follow-up Engine) | Monitors deadlines, sends notifications, and escalates in the background without a user being logged in. |
| External Services | WhatsApp, Email, and Telephony/Voice services used to deliver notifications. |

The terms **"manager"** and **"responsible manager"** are used in the PDF without naming one role. This document keeps the term "manager" or "responsible manager" where the PDF does. The mapping to a role is pending (PD-06).

### Indicative Innovation Statuses

The PDF shows only one status value in its sample record ("In Progress") and uses the terms Approved, Completed, Pending, and Overdue in the dashboard measures. The other names below are **indicative** names taken from the workflow steps so that the requirements can be written clearly. The final status list and allowed transitions are pending (PD-05, A-10).

| Indicative Status | Meaning | Source |
|---|---|---|
| Submitted | Employee has submitted the idea. Waiting for Tower Lead review. | PDF §4 Step 1–2 (derived name) |
| Modification Requested | Tower Lead has asked the employee to change the submission. | PDF §4 Step 3 (derived name) |
| Rejected | Tower Lead has rejected the submission. | PDF §4 Step 3 |
| Approved | Tower Lead has approved the submission. | PDF §4 Step 3; §12 |
| Assigned | Approved innovation has been assigned to an employee or team. | PDF §4 Step 4 (derived name) |
| In Progress | Assigned employee is working on the innovation. | PDF §2 (sample record) |
| Submitted for Review | Employee has submitted the completed work for final review. | PDF §4 Step 9 (derived name) |
| Completed | Manager has verified the implementation. | PDF §4 Step 10; §12 |
| Overdue | Target completion date has passed and the innovation is not completed. | PDF §12; §5.2 (see PD-25) |

---

## 1. User Authentication

**Purpose:** Control who can use the system and what each user can do.
**Actors:** All users, Super Admin.
**Source:** PDF §3, §4 Step 1, §12 (Login, User Management); BRD BR-030, BR-007.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-AUTH-001 | The system must allow registered users to log in. | The system shows a login screen. When the user gives valid credentials, the system grants access. When the credentials are not valid, the system denies access and shows an error message that does not reveal which part was wrong. | BR-001; PDF §4 Step 1, §12 (Login) | Stated (login); Derived (error handling) |
| FR-AUTH-002 | The system must identify the role of each logged-in user. | After login, the system reads the user's assigned role (Super Admin, Innovation Manager, Tower Lead, Employee, Project Manager, or Management) and applies the permissions of that role for the whole session. | BR-030; PDF §3.1–3.2 | Derived |
| FR-AUTH-003 | Each user must be able to use only the functions permitted by their role. | The system checks the user's role before showing a screen, menu, or action, and before processing any request. When the role does not permit the action, the system denies it and shows a message. Menus show only the functions the user is allowed to use. | BR-030; PDF §3.2 | Stated |
| FR-AUTH-004 | Tower Leads must see and review submissions of their own tower only. | When a Tower Lead opens a list of innovations or pending approvals, the system shows only the innovations that belong to the tower of that Tower Lead. | BR-007; PDF §3.2 | Stated |
| FR-AUTH-005 | Employees must be able to submit and view only their permitted innovation records. | The system shows an Employee the innovations the Employee has submitted and the innovations assigned to the Employee. Records outside the permitted set are not shown. The exact permitted set for each role is defined in `user_roles_and_permissions.md`. | BR-030; PDF §3.2 | Stated (rule); Pending (exact set, see PD-30) |
| FR-AUTH-006 | Innovation Managers must be able to monitor all towers. | When an Innovation Manager views innovations, the system shows innovations of all towers. | BR-030; PDF §3.1–3.2 | Stated |
| FR-AUTH-007 | Super Admins must be able to configure the complete system. | The system gives Super Admin users access to user management, tower management, reminder configuration, notification configuration, and system settings. | BR-030; PDF §3.2, §12 (Admin Portal) | Stated |
| FR-AUTH-008 | Management users must be able to access consolidated reports and dashboards. | The system gives Management users access to the management dashboard and reports. | BR-027, BR-029; PDF §3.2 | Stated |
| FR-AUTH-009 | Super Admins must be able to manage users and their roles. | The system allows an authorised Super Admin to create users, assign each user a role and a tower where needed, and change or deactivate users. A deactivated user cannot log in. | BR-030; PDF §3.1, §12 (User Management) | Derived |
| FR-AUTH-010 | The system must apply authentication security rules. | Rules for the sign-in method (own credentials or company login), password rules, password reset, account lockout, session timeout, and logout are not defined in the PDF. The system behaviour will be specified once the rules are decided. | PDF §7.3 (Security); §21 Rule 8 | Pending (PD-20) |

---

## 2. Innovation Submission

**Purpose:** Let employees submit innovation ideas and keep a record of each submission.
**Actors:** Employee, System.
**Source:** PDF §2, §4 Step 1, §12 (Employee Portal); BRD BR-001 to BR-005.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-SUB-001 | The system must allow a logged-in employee to submit an innovation idea. | The system provides a **Submit Innovation** screen. When the employee completes and confirms the form, the system creates a new innovation record and confirms the submission to the employee on screen. | BR-001; PDF §4 Step 1, §7.2, §12 | Stated |
| FR-SUB-002 | The system must capture the innovation details entered by the employee. | The form collects at least the innovation title and the tower. The complete list of fields, which fields are required, and which are entered by the employee (for example, description and priority) is not defined in the PDF. The system captures the fields once they are decided. | BR-003; PDF §2 (sample record) | Pending (PD-05) |
| FR-SUB-003 | The system must give every innovation a unique Innovation ID. | When a record is created, the system generates an ID that is unique and never reused (sample format: INV-1001). The ID is shown on all screens, reports, and notifications that refer to the innovation. The final ID format is pending. | BR-002; PDF §2 | Stated (unique ID); Pending (format, PD-05) |
| FR-SUB-004 | The system must automatically record who submitted the innovation and when. | The system fills **Submitted By** with the logged-in employee and **Submission Date** with the current date. The employee cannot change these values. | BR-003; PDF §2 (sample record) | Derived |
| FR-SUB-005 | The system must link every innovation to a tower. | The system stores the tower on the innovation record. A submission without a tower is not accepted. Whether the employee selects the tower or the system uses the employee's own tower is pending. | BR-005; PDF §1.2, §7.2 | Stated (link); Pending (selection, PD-10) |
| FR-SUB-006 | The system must validate the submission before saving it. | When a required field is empty or invalid, the system does not save the record, shows a clear message for each problem, and keeps the data the employee has entered. Required fields are pending. | BR-003; PDF §7.3 | Derived; Pending (PD-05) |
| FR-SUB-007 | The system must set an initial status and send the submission for review. | After a successful submission, the system sets the status to the initial status (indicative: Submitted) and makes the innovation visible in the **Pending Approvals** list of the Tower Lead of the selected tower. | BR-008; PDF §4 Steps 1–2 | Derived |
| FR-SUB-008 | The system must allow supporting documents to be attached to an innovation. | The employee can attach one or more documents to the submission. The system stores them with the innovation and shows them to authorised users. File types, size limits, and retention are pending. | BR-004; PDF §9.1 (Attachments) | Pending (PD-09) |
| FR-SUB-009 | The system must allow an employee to view their own innovations. | The **My Innovations** screen lists the innovations submitted by or assigned to the employee, with Innovation ID, title, tower, status, progress, and target completion date. The employee can open a record to see its details. | BR-030; PDF §3.2, §12 (My Innovations) | Stated |
| FR-SUB-010 | The system must allow an employee to change and resubmit a submission after a modification request. | When the Tower Lead requests modification, the system returns the innovation to the employee, lets the employee change it, and sends it back to the same Tower Lead for review when the employee resubmits. The previous version and decision remain in the history. | BR-009; PDF §4 Step 3, §15 (workflow example) | Derived |
| FR-SUB-011 | The system must define whether and when an innovation can be edited or withdrawn after submission. | Rules on who can update an innovation and until which status are not defined in the PDF. The system behaviour will be specified once the rules are decided. | PDF §11.1 (preliminary "Update innovation" endpoint) | Pending (PD-22) |

---

## 3. Tower Management

**Purpose:** Keep the list of towers and use it to organise innovations and route reviews.
**Actors:** Super Admin, Tower Lead, Innovation Manager, System.
**Source:** PDF §1.1, §1.2, §4 Step 2, §9.1 (Towers), §12; BRD BR-005 to BR-007.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-TWR-001 | The system must maintain a list of IT towers. | The system holds the list of towers. The initial towers are Application Development, Quality Assurance, DevOps, Data Engineering, Infrastructure Management, Cyber Security, and AI and Automation. | BR-006; PDF §1.1; A-02 | Stated |
| FR-TWR-002 | Super Admins must be able to manage towers. | The **Tower Management** screen allows an authorised Super Admin to view towers. Whether Super Admins can add, rename, or deactivate towers, and what happens to existing innovations when a tower changes, is pending. | BR-006; PDF §12 (Tower Management) | Stated (screen); Pending (changes, PD-10) |
| FR-TWR-003 | The system must organise every innovation by tower. | Each innovation belongs to a tower. Lists, filters, dashboards, and reports can group or filter innovations by tower. | BR-005; PDF §1.2 (2), §7.2 | Stated |
| FR-TWR-004 | The system must record the tower of each employee. | The system stores the tower linked to each employee. Whether an employee can belong to more than one tower is pending. | PDF §9.1 (Employees, Towers); A-03 | Derived; Pending (PD-10) |
| FR-TWR-005 | The system must identify the Tower Lead of each tower. | The system stores which user is the Tower Lead of each tower and uses this to route submissions for review. How the system behaves when a tower has no Tower Lead, has more than one, or when the Tower Lead is the submitter is pending. | BR-008; PDF §4 Step 2 | Derived; Pending (PD-32) |
| FR-TWR-006 | Tower Leads must have a tower-level view. | The **Tower Dashboard** shows the innovations of the Tower Lead's tower, with counts by status and a list of pending approvals. The exact content of the dashboard is pending. | BR-007; PDF §12 (Tower Dashboard) | Stated (screen); Pending (content, PD-26) |
| FR-TWR-007 | Innovation Managers must have a cross-tower view. | The system lets an Innovation Manager view and filter innovations of all towers, one tower at a time or together. | BR-030; PDF §3.1–3.2 | Stated |

---

## 4. Approval and Rejection

**Purpose:** Let the Tower Lead review each submission and decide.
**Actors:** Tower Lead, Employee, System.
**Source:** PDF §4 Steps 2–3, §12 (Tower Lead Portal), §9.1 (Approval_History); BRD BR-008 to BR-011.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-APR-001 | The system must show a Tower Lead the submissions waiting for review. | The **Pending Approvals** screen lists submitted innovations of the Tower Lead's tower that have no decision yet, with Innovation ID, title, submitter, and submission date. | BR-008; PDF §4 Step 2, §12 (Pending Approvals) | Stated |
| FR-APR-002 | The system must allow a Tower Lead to open and review a submission. | The **Innovation Review** screen shows all details and attachments of the submission and the decision options. | BR-008; PDF §12 (Innovation Review) | Stated |
| FR-APR-003 | The Tower Lead must be able to approve, reject, or request modification. | The review screen offers three decisions: **Approve**, **Reject**, and **Request Modification**. The system processes one decision per review. | BR-009; PDF §4 Step 3 | Stated |
| FR-APR-004 | Only authorised users must be able to decide on a submission. | The system allows the decision only for the Tower Lead of the submission's tower. When any other user tries to decide, the system denies the action. Whether other manager roles can also decide (the PDF says "managers" in §7.2) is pending. | BR-008, BR-011; PDF §3.2, §7.2 | Stated; Pending (PD-06) |
| FR-APR-005 | On approval, the system must make the innovation available for assignment. | The system sets the status to Approved, records the decision (see FR-APR-009), and makes the innovation available on the assignment screen. | BR-009; PDF §4 Steps 3–4 | Stated |
| FR-APR-006 | On rejection, the system must close the review of the submission. | The system sets the status to Rejected, records the decision, and shows the decision to the submitting employee. What the employee can do next (for example, resubmit) is pending. | BR-009; PDF §4 Step 3 | Stated; Pending (PD-07) |
| FR-APR-007 | On a modification request, the system must return the innovation to the employee. | The system sets the status to Modification Requested, records the decision, and shows the request on the employee's **My Innovations** screen so that the employee can change and resubmit (see FR-SUB-010). | BR-009; PDF §4 Step 3, §15 | Stated |
| FR-APR-008 | The system must support comments with decisions. | Whether the Tower Lead can or must enter a comment or reason, especially for Reject and Request Modification, and who can read it, is not defined in the PDF. | PDF §4 Step 3 | Pending (PD-21) |
| FR-APR-009 | The system must keep a history of all approval decisions. | For each decision the system records the innovation, the decision, the decision maker, and the date and time. The record cannot be changed by users and is shown in the innovation's history to authorised users. | BR-010; PDF §9.1 (Approval_History), §7.2 | Stated; Derived (details) |
| FR-APR-010 | The system must prevent conflicting decisions. | After a decision, the system does not allow another decision on the same submission version. A new decision is possible only when the employee resubmits after a modification request. | BR-009; PDF §4 Step 3 | Derived |

---

## 5. Innovation Assignment

**Purpose:** Assign approved innovations to the people or teams who will deliver them.
**Actors:** Tower Lead (see note), authorised manager, Employee, Project Manager, System.
**Source:** PDF §4 Step 4, §5.3, §12 (Assign Innovation), §9.1 (Innovation_Assignments); BRD BR-012, BR-013.

> **Note:** The PDF does not name the role that assigns an innovation (BRD PD-06). The Tower Lead Portal in PDF §12 includes an **Assign Innovation** screen, so this document writes the requirements for the Tower Lead and treats other roles as pending (A-09).

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-ASN-001 | The system must allow an approved innovation to be assigned. | On the **Assign Innovation** screen, an authorised user can assign an innovation that has the status Approved. The system does not allow assignment of innovations that are not approved. | BR-012; PDF §4 Step 4, §12 | Stated; Derived (approved only) |
| FR-ASN-002 | The system must control who can assign. | The system allows assignment by the Tower Lead of the innovation's tower. Other roles that may assign (for example, Innovation Manager) are pending. | BR-012; PDF §12 | Pending (PD-06) |
| FR-ASN-003 | The assignee must be an employee or a team. | The user selects an employee, or a team, as the assignee. The system stores the selection on the innovation. The definition of a team and how a team is held in the system are pending. | BR-012; PDF §4 Step 4 | Stated; Pending (PD-17) |
| FR-ASN-004 | The system must record each assignment. | The system records the innovation, the assignee, who assigned, and the date and time of the assignment. | BR-012; PDF §9.1 (Innovation_Assignments) | Derived |
| FR-ASN-005 | The system must update the innovation after assignment. | After assignment, the system sets the status to Assigned, shows the innovation to the assignee on **My Innovations**, and starts the steps in FR-DLN-001 (target date) and FR-NTF-008 (reminder scheduling). | BR-012, BR-014; PDF §4 Steps 4–5 | Derived |
| FR-ASN-006 | An authorised manager must be able to change an assignment. | The system lets an authorised manager reassign an innovation to another employee or team. The system records the change with the previous assignee, the new assignee, who changed it, and when. The change is made available to the notification engine for its pre-send check (see FR-NTF-014). The resulting notification behaviour is pending. | BR-013; PDF §5.3 (check e) | Stated; Pending (PD-12) |
| FR-ASN-007 | The system must show assigned innovations to those who monitor them. | The assignee sees the innovation on **My Innovations**. The Project Manager can view assigned innovations and their deadlines. The Tower Lead can view assigned innovations of the tower on **Team Progress**. | BR-016; PDF §3.1, §12 | Stated |
| FR-ASN-008 | The system must define how team assignments work. | Who is accountable for a team assignment, who updates progress, and who receives reminders are not defined in the PDF. | PDF §4 Step 4 | Pending (PD-17) |

---

## 6. Deadline Management

**Purpose:** Set, track, and monitor target completion dates, and handle extensions.
**Actors:** Authorised manager, Employee, System.
**Source:** PDF §4 Steps 5 and 7, §5.3, §7.2; BRD BR-014 to BR-017.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-DLN-001 | A target completion date must be set for every assigned innovation. | The system requires a target completion date before an innovation can be treated as in progress. The date is stored on the innovation record. Who sets the date (for example, at the time of assignment) is pending. | BR-014; PDF §4 Step 5 | Stated; Pending (PD-06) |
| FR-DLN-002 | The system must validate target completion dates. | The system accepts only valid calendar dates. Other date rules (for example, whether a past date is allowed or a maximum duration applies) are not defined in the PDF. | BR-014; PDF §2 (date format sample) | Derived; Pending (PD-25) |
| FR-DLN-003 | The system must track and show target completion dates. | The target completion date is shown on the innovation record, on **My Innovations**, and in lists and reports. | BR-015; PDF §7.2 | Stated |
| FR-DLN-004 | The system must monitor deadlines automatically. | The system regularly checks all active innovations against their target completion dates in the background. The check does not need a user to be logged in. How often the check runs is pending. | BR-016, BR-035; PDF §4 Step 7, §5.4 | Stated; Pending (PD-26) |
| FR-DLN-005 | The system must identify delayed and overdue innovations. | When the target completion date has passed and the innovation is not completed, the system marks it as Overdue and includes it in overdue counts and reports. The status is removed when the innovation is completed or the deadline is extended. The meaning of "delayed" compared with "overdue", and the exact cut-off time on the target date, are pending. | OBJ-08; BR-016, BR-028; PDF §1.2 (8), §12 | Stated; Pending (PD-25) |
| FR-DLN-006 | The system must support deadline extension requests. | An assigned employee can submit an extension request for an innovation. The system records the request with a status of pending, and the notification engine can check for a pending request (see FR-NTF-014). Who decides, the reasons required, and the number of allowed extensions are pending. | BR-017; PDF §5.3 (check d) | Stated; Pending (PD-11) |
| FR-DLN-007 | The system must allow an authorised user to extend a deadline. | When an extension is approved, the system updates the target completion date and keeps the previous date and the extension decision in the history. | BR-017; PDF §5.3 (check c) | Stated; Derived (history) |
| FR-DLN-008 | Reminders and escalation must follow the current target completion date. | When the target date changes, the system uses the new date for all later reminders and escalation checks. The handling of reminders that were already sent or scheduled is pending. | BR-017, BR-038; PDF §5.3 (check c) | Stated; Pending (PD-12) |

---

## 7. Progress Tracking

**Purpose:** Let assigned employees report progress and let managers verify completion.
**Actors:** Employee (assignee), Tower Lead, Project Manager, Innovation Manager, authorised manager, System.
**Source:** PDF §4 Steps 6, 9, 10, §2, §9.1 (Innovation_Updates), §12; BRD BR-018 to BR-023.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-PRG-001 | The assigned employee must be able to update progress regularly. | On the **Update Progress** screen, the assignee can submit a progress update for an assigned innovation. The system saves the update and shows the new progress on the record. How often updates are expected is not defined. | BR-018; PDF §4 Step 6, §12 | Stated; Pending (PD-23) |
| FR-PRG-002 | The system must show the status and progress percentage of each innovation. | Every innovation record, list, and **My Innovations** screen shows the current status and progress percentage (for example, In Progress, 40%). | BR-020; PDF §2 (sample record) | Stated |
| FR-PRG-003 | The system must keep a record of every progress update. | Each update is stored as a separate record with the innovation, the progress value, the person who made the update, and the date and time. Earlier updates are not overwritten. | BR-019; PDF §9.1 (Innovation_Updates) | Stated; Derived (details) |
| FR-PRG-004 | Only authorised users must be able to update progress. | The system allows updates by the assignee. Other users can view progress but cannot change it. For team assignments, who can update is pending. | BR-018, BR-030; PDF §3.1 | Stated; Pending (PD-17) |
| FR-PRG-005 | The system must validate progress updates. | The progress percentage must be a number from 0 to 100. Other rules (for example, whether progress can decrease, whether a comment or attachment is required, and what an update contains) are not defined. | BR-018; PDF §2 | Derived; Pending (PD-23) |
| FR-PRG-006 | The system must record the date of the last progress update. | The system stores the date and time of the latest update so that the notification engine can check whether the employee has updated progress (see FR-NTF-014). | BR-038; PDF §5.3 (check b) | Stated |
| FR-PRG-007 | The assigned employee must be able to submit the completed innovation for review. | The employee uses a **Submit for Review** action. The system sets the status to Submitted for Review and makes the innovation visible to the manager who performs the final review. Whether progress must be 100% before this action is pending. | BR-021; PDF §4 Step 9 | Stated; Pending (PD-23) |
| FR-PRG-008 | The manager must be able to verify the implementation and mark the innovation as Completed. | The system lets the authorised manager review the submitted work and mark the innovation as Completed. On completion, the system records the completion date, stops all pending reminders and escalations (see FR-NTF-015), and includes the innovation in completed counts and reports. Which role performs the final review is pending. | BR-022, BR-023; PDF §4 Step 10, §5.3 | Stated; Pending (PD-06) |
| FR-PRG-009 | The system must define what happens when the final review is not satisfactory. | The PDF does not say whether the manager can return the innovation to the employee, and with which status. | PDF §4 Step 10 | Pending (PD-08) |
| FR-PRG-010 | Tower Leads must be able to view team progress. | The **Team Progress** screen shows the status, progress, and target dates of assigned innovations in the Tower Lead's tower. | BR-007; PDF §12 (Team Progress) | Stated |
| FR-PRG-011 | Project Managers and Innovation Managers must be able to monitor progress. | The system lets a Project Manager view assigned innovations and their deadlines, and lets an Innovation Manager view all innovation activities. | BR-016; PDF §3.1 | Stated |

---

## 8. Automated Notifications

**Purpose:** Remind employees and managers automatically through WhatsApp, Email, and Phone Calls so that innovations are completed on time.
**Actors:** System, External Services, Employee, manager, Super Admin.
**Source:** PDF §5, §8.2, §9.1 (Reminder_Rules, Notification_Logs), §12 (Reminder Configuration, Notification Configuration); BRD BR-033 to BR-041.

> The PDF calls this "one of the most important modules." The reminder schedule in PDF §5.2 is **an example only**. Reminder intervals and escalation rules must be configurable.

### 8.1 Channels and Operation

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-NTF-001 | The system must support three notification channels. | The system can send a notification by WhatsApp, by Email, and by automated phone call. A rule can use one channel or a combination, for example WhatsApp and Email together. | BR-033; PDF §5.1, §5.2 (Day 14) | Stated |
| FR-NTF-002 | The system must communicate automatically about assigned innovations. | The system sends notifications to employees about their assigned innovations without any manual action, according to the reminder rules. | BR-034; PDF §5 | Stated |
| FR-NTF-003 | The notification process must run in the background. | The system schedules and sends notifications on its own. An employee does not need to be logged in to receive them. | BR-035; PDF §5.4 | Stated |
| FR-NTF-004 | The system must send WhatsApp notifications. | The system sends the notification message to the WhatsApp number of the recipient through the organisation's WhatsApp service and records the delivery outcome returned by the service. | BR-033; PDF §5.1, §8.2 | Stated |
| FR-NTF-005 | The system must send Email notifications. | The system sends the notification message to the email address of the recipient through the organisation's email service and records the outcome. | BR-033; PDF §5.1, §8.2 | Stated |
| FR-NTF-006 | The system must make automated phone call notifications. | The system places an automated call to the phone number of the recipient through the telephony/voice service, delivers the reminder message, and records the outcome (for example, answered or not answered). The message content, the language, and the handling of unanswered calls are pending. | BR-033; PDF §5.1, §5.2 (Day 12), §8.2 | Stated; Pending (PD-28) |

### 8.2 Reminder Rules and Scheduling

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-NTF-007 | Administrators must be able to configure reminder rules. | On the **Reminder Configuration** screen, an authorised Super Admin can create, view, change, and deactivate reminder rules. A rule defines at least the timing, the notification type, the channel or channels, and the recipient. The PDF sample schedule is not fixed and can be changed. | BR-036; PDF §5.2, §9.1 (Reminder_Rules), §12 | Stated |
| FR-NTF-008 | The system must schedule reminders for each assigned innovation. | When an innovation has an assignee and a target completion date, the system schedules the reminders defined by the applicable reminder rules. When the assignee or date changes, the schedule is updated. The starting point for "Day n" (for example, the assignment date) and whether rules apply to all innovations or only to some (for example, by tower or priority) are pending. | BR-037; PDF §5.2 | Stated; Pending (PD-29) |
| FR-NTF-009 | The system must support the notification types in the PDF sample schedule. | The administrator can configure these types: Assignment Confirmation, Progress Reminder, Follow-up Reminder, Progress Update Request, Formal Reminder, Personal Follow-up (phone call), Final Reminder, Deadline Notification (manager alert), and Overdue Escalation. | BR-036; PDF §5.2 | Stated |
| FR-NTF-010 | The system must send a deadline notification to the manager. | On the deadline date defined by the rule (Day 15 in the sample), the system sends a **Manager Alert** for innovations that are not completed. Who the manager is for this alert is pending. | BR-037; PDF §5.2 (Day 15) | Stated; Pending (PD-06) |
| FR-NTF-011 | The system must define the content and events of notifications. | Message content (templates), language, and the events that trigger notifications beyond the sample schedule (for example, an approval decision, a submission for review, an extension decision) are not defined in the PDF. Each notification should at least identify the innovation (ID and title) once the content is defined. | PDF §5.2 | Pending (PD-28) |
| FR-NTF-012 | The system must define consent, contact details, and contact hours. | Where employee contact details come from, how consent for WhatsApp and phone calls is handled, allowed contact hours, and the time zone are not defined. | PDF §5.1, §21 Rule 8 | Pending (PD-16) |
| FR-NTF-013 | The system must handle missing or invalid contact details. | The behaviour when a recipient has no valid number or address for a channel (for example, skip, use another channel, or alert an administrator) is not defined in the PDF. | PDF §5.1 | Pending (PD-16) |

### 8.3 Checks Before Sending

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-NTF-014 | The system must run checks before sending every notification. | Before each notification is sent, the system verifies: (a) whether the innovation is already completed; (b) whether the employee has updated progress; (c) whether the deadline has been extended; (d) whether an extension request is pending; (e) whether the manager has changed the assignment; (f) whether the notification has already been sent. The system sends the notification only when the result of the checks allows it. The action for each check result, other than completion and duplicates, is pending. | BR-038; PDF §5.3 | Stated; Pending (PD-12) |
| FR-NTF-015 | The system must stop reminders when an innovation is completed. | When an innovation is marked Completed, the system cancels all pending reminders and escalations for that innovation automatically. No further notifications are sent for it. | BR-023, BR-039; PDF §5.3 | Stated |
| FR-NTF-016 | The system must not send the same notification twice. | The system keeps track of notifications already sent for each innovation and rule, and does not send a notification again unless a retry is required (see FR-NTF-018). | BR-038; PDF §5.3 (check f) | Stated |

### 8.4 Logging and Retry

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-NTF-017 | The system must log every notification. | For every notification attempt the system records the innovation, the recipient, the channel, the notification type, the date and time, and the outcome (for example, sent, delivered, or failed). Records are kept as notification history (see FR-RPT-008). | BR-040; PDF §5.4, §7.2, §9.1 (Notification_Logs) | Stated; Derived (fields) |
| FR-NTF-018 | The system must retry failed notifications. | When sending fails, the system tries again according to the retry rules and records each attempt. The number of attempts, the interval, and the action when all attempts or all channels fail are pending. | BR-041; PDF §5.4 | Stated; Pending (PD-13) |

---

## 9. Overdue Escalation

**Purpose:** Inform the responsible manager when an innovation is not completed within its timeline.
**Actors:** System, Employee, responsible manager, Super Admin.
**Source:** PDF §4 Step 8, §5.2 (Day 15–16), §9.1 (Escalation_Logs); BRD BR-024 to BR-026, BR-028.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-ESC-001 | The system must detect when an assigned activity is not completed within its timeline. | When the target completion date has passed and the innovation is not completed, the system treats the innovation as overdue (see FR-DLN-005) and starts escalation according to the escalation rules. | BR-024; PDF §4 Step 8 | Stated |
| FR-ESC-002 | The system must escalate overdue innovations to the responsible manager. | The system sends an escalation notification to the responsible manager of the innovation. Which role is the responsible manager is pending. | BR-024; PDF §4 Step 8 | Stated; Pending (PD-06) |
| FR-ESC-003 | The system must notify the employee and the manager on overdue escalation. | In the PDF sample, the overdue escalation (Day 16) goes to both the employee and the manager. The system sends the escalation to the recipients defined in the escalation rule. | BR-024, BR-036; PDF §5.2 (Day 16) | Stated |
| FR-ESC-004 | Administrators must be able to configure escalation rules. | The Super Admin can create, view, change, and deactivate escalation rules, including timing, recipients, and channels. | BR-026; PDF §5.2, §12 | Stated |
| FR-ESC-005 | The system must keep a record of every escalation. | For each escalation the system records the innovation, the recipients, the channel, the date and time, and the outcome. | BR-025; PDF §9.1 (Escalation_Logs) | Stated; Derived (fields) |
| FR-ESC-006 | Escalation must stop when the innovation is completed. | When the innovation is marked Completed, the system cancels all pending escalations (see FR-NTF-015). | BR-023; PDF §5.3 | Stated |
| FR-ESC-007 | The system must define escalation levels and repetition. | Whether there is one escalation level or several, whether the escalation repeats if the innovation stays overdue, and who receives later escalations are not defined in the PDF. | PDF §4 Step 8, §5.2 | Pending (PD-27) |
| FR-ESC-008 | Authorised users must be able to see overdue innovations. | The system provides a list of overdue innovations, filtered by the user's permitted scope (for example, own tower for a Tower Lead, all towers for an Innovation Manager or Management). | BR-028; PDF §12 (Overdue Innovations), §7.2 | Stated |
| FR-ESC-009 | The system must show escalation history on the innovation. | Authorised users can see the escalations that have occurred for an innovation. Who can see them is pending. | BR-025; PDF §9.1 | Derived; Pending (PD-30) |
| FR-ESC-010 | The system must handle escalation when an extension request is pending or the deadline is extended. | The system checks for a pending extension request and for a changed deadline before escalating (see FR-NTF-014). The resulting action is pending. | BR-017, BR-038; PDF §5.3 | Pending (PD-12) |

---

## 10. Management Dashboard

**Purpose:** Give management a clear view of innovation activity and performance.
**Actors:** Management, Innovation Manager, Tower Lead, Employee.
**Source:** PDF §12 (Management Dashboard), §4 Step 11; BRD BR-027, BR-029.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-DSH-001 | The system must provide a management dashboard. | Management users see a dashboard that combines the measures in FR-DSH-002 to FR-DSH-008 for all towers. | BR-029; PDF §12 | Stated |
| FR-DSH-002 | The dashboard must show Total Innovations. | The dashboard shows the total number of innovations in the system. | BR-029; PDF §12 | Stated |
| FR-DSH-003 | The dashboard must show Approved Innovations. | The dashboard shows the number of innovations that have been approved. Whether this counts all approved innovations or only those not yet completed is pending. | BR-029; PDF §12 | Stated; Pending (PD-24) |
| FR-DSH-004 | The dashboard must show Completed Innovations. | The dashboard shows the number of innovations with the status Completed. | BR-029; PDF §12 | Stated |
| FR-DSH-005 | The dashboard must show Pending Innovations. | The dashboard shows the number of pending innovations. The meaning of "pending" (for example, waiting for review, or not yet completed) is pending. | BR-029; PDF §12 | Stated; Pending (PD-24) |
| FR-DSH-006 | The dashboard must show Overdue Innovations. | The dashboard shows the number of innovations that are overdue, based on FR-DLN-005. | BR-029; PDF §12 | Stated |
| FR-DSH-007 | The dashboard must show Tower-Wise Performance. | The dashboard shows performance for each tower. How "performance" is measured (for example, counts or completion rate) is pending. | BR-029; PDF §12 | Stated; Pending (PD-14) |
| FR-DSH-008 | The dashboard must show Employee-Wise Performance. | The dashboard shows performance for each employee. How "performance" is measured is pending. | BR-029; PDF §12 | Stated; Pending (PD-14) |
| FR-DSH-009 | The dashboard must show current data. | The dashboard reads the current records of the system. How often it refreshes is pending. | BR-029 | Derived; Pending (PD-26) |
| FR-DSH-010 | The system must show each role a dashboard suited to its role. | Management sees consolidated data. The PDF also lists an **Employee Dashboard** and a **Tower Dashboard**, and the Super Admin has an admin portal. The content of these dashboards, and any filters (for example, by tower or date range), are not defined. | BR-030; PDF §3.2, §12 | Stated (screens); Pending (PD-26) |

---

### 10.1 Management Role Functions

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-MGT-001 | View overall innovation performance | Users with the Management role must be able to view consolidated innovation performance across the organisation. | PDF §3.1, §10 | Stated |
| FR-MGT-002 | View management dashboards and reports | The system must present the overall innovation status and management reports to Management users. | PDF §3.1, §10 | Stated |

The exact dashboard measures, filters, export formats and access to individual innovation records are not fully specified in the PDF and remain **PENDING**.

## 11. Reports and Notification History

**Purpose:** Provide reports on innovation performance and a history of notifications.
**Actors:** Management, Innovation Manager, Tower Lead, Employee, Super Admin.
**Source:** PDF §4 Step 11, §7.2, §12 (Notification History), §11.1 (preliminary notifications endpoint); BRD BR-027, BR-028, BR-031.

### 11.1 Reports

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-RPT-001 | The system must provide an innovation statistics report. | The report shows innovation statistics, for example counts by tower and by status. The exact content is pending. | BR-027; PDF §4 Step 11 | Stated; Pending (PD-14) |
| FR-RPT-002 | The system must provide a completion rate report. | The report shows completion rates. How the completion rate is calculated is pending. | BR-027; PDF §4 Step 11 | Stated; Pending (PD-14) |
| FR-RPT-003 | The system must provide a pending activities report. | The report lists activities that are not yet completed, with assignee, target completion date, and status. | BR-027; PDF §4 Step 11 | Stated |
| FR-RPT-004 | The system must provide performance reports. | The reports show tower-wise and employee-wise performance. | BR-027; PDF §4 Step 11, §12 | Stated; Pending (PD-14) |
| FR-RPT-005 | The system must provide an overdue report. | The report lists overdue innovations, with assignee, target completion date, days overdue, and escalation status. | BR-028; PDF §7.2 | Stated; Derived (columns) |
| FR-RPT-006 | The system must limit reports to the user's permitted scope. | A user sees report data only for the towers and records their role allows. Management sees consolidated data. | BR-030; PDF §3.2 | Stated |
| FR-RPT-007 | The system must support report parameters and output formats. | Filters (for example, tower, period, or status), how often reports are needed, and whether reports can be exported are not defined in the PDF. | PDF §4 Step 11 | Pending (PD-14) |

### 11.2 Notification History

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-RPT-008 | The system must maintain and show notification history. | The **Notification History** screen lists the notifications recorded under FR-NTF-017, newest first, with innovation, notification type, channel, date and time, and outcome. | BR-031; PDF §7.2, §12 (Notification History) | Stated |
| FR-RPT-009 | The system must allow notification history to be filtered. | Users can narrow the history, for example by innovation, channel, or date. The list of filters is pending. | BR-031 | Derived; Pending (PD-26) |
| FR-RPT-010 | The system must limit notification history to the user's permitted scope. | An employee sees their own notifications. What managers, the Tower Lead, and the Super Admin can see is pending. | BR-031, BR-030; PDF §3.2 | Derived; Pending (PD-30) |
| FR-RPT-011 | The system must keep notification history after an innovation is completed. | Notification records remain available after completion for review. The retention period is pending. | BR-031, BR-040; PDF §7.3 (Auditability) | Derived; Pending (PD-19) |

---

## 12. Audit Logging and System Configuration

**Purpose:** Keep a trustworthy record of system activity and provide the administrator functions that the other modules depend on.
**Actors:** System, Super Admin.
**Source:** PDF §7.3 (Auditability), §9.1 (Audit_Logs), §12 (Admin Portal), §18; BRD BR-032.

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-AUD-001 | The system must maintain audit logs of system activity. | The system records activity in an audit log, with the user or system actor, the action, the affected record, and the date and time. Which activities are logged (for example, logins, submissions, decisions, assignments, deadline changes, progress updates, escalations, and configuration changes) is pending. | BR-032; PDF §9.1 (Audit_Logs), §18 | Stated; Pending (PD-31) |
| FR-AUD-002 | Audit logs must be protected from change. | Users cannot edit or delete audit log entries through the system. | BR-032; PDF §7.3 (Auditability) | Derived |
| FR-AUD-003 | Authorised users must be able to view audit logs. | The system lets authorised users view the audit log. Which roles can view it, and the retention period, are pending. | BR-032; PDF §7.3 | Derived; Pending (PD-30, PD-31) |
| FR-AUD-004 | Administrators must have access to system configuration screens. | The Admin Portal provides **User Management**, **Tower Management**, **Reminder Configuration**, **Notification Configuration**, and **System Settings**. This document defines the behaviour of user, tower, reminder, and escalation configuration. The content of **Notification Configuration** (for example, channel provider settings and message templates) and **System Settings** is not defined in the PDF. | BR-030, BR-036; PDF §12 (Admin Portal) | Stated (screens); Pending (PD-28) |

---


### System Settings Screen

| ID | Requirement | Expected System Behaviour | Basis | Type |
|---|---|---|---|---|
| FR-CFG-001 | Access system settings | The Admin Portal must provide a System Settings area for system-level configuration by the authorised Super Admin. The exact settings and their effects must be defined before implementation. | PDF §8 (Admin Portal screen list); PDF §3.2 | Derived; details **PENDING** |


## 13. Assumptions

These assumptions extend A-01 to A-08 in the BRD. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-09 | The Tower Lead assigns approved innovations, using the **Assign Innovation** screen in the Tower Lead Portal. Other roles may also assign. | PDF §12 lists the screen under the Tower Lead Portal. The PDF does not state the assigning role in the workflow (§4 Step 4). | PD-06 |
| A-10 | The indicative status names in "Common Definitions" are placeholders until the final status list is approved. | The PDF names only some statuses. | PD-05, PD-24 |
| A-11 | Each innovation belongs to one tower. | The PDF describes tower-based management and does not describe shared innovations. | PD-10 |
| A-12 | In the PDF sample schedule, "Day n" is counted from the assignment date. | Day 1 is the Assignment Confirmation and Day 15 is the deadline for a 15-day activity. | PD-29 |
| A-13 | The Notification History screen shows the same records as the notification log. | The PDF has both a Notification Logs table and a Notification History screen. | — |
| A-14 | Channel delivery outcomes (for example, delivered or failed) are available from the external services and can be recorded. | Needed to log outcomes and retry failures. | PD-15 |

---

## 14. Pending Decisions and Open Questions

PD-01 to PD-19 are defined in `business_requirements.md` (v0.3). The table below lists the decisions that this document uses most, followed by the **new** decisions PD-20 to PD-32.

### 14.1 Decisions from the BRD Used in This Document

| ID | Topic | Used In |
|---|---|---|
| PD-05 | Innovation fields, required fields, allowed values, ID and date format | FR-SUB-002, 003, 006 |
| PD-06 | Mapping of "manager" roles; who assigns, sets deadlines, performs final review, and receives escalation | FR-APR-004, FR-ASN-002, FR-DLN-001, FR-PRG-008, FR-NTF-010, FR-ESC-002 |
| PD-07 | Action after rejection | FR-APR-006 |
| PD-08 | Action after unsatisfactory final review | FR-PRG-009 |
| PD-09 | Attachment rules | FR-SUB-008 |
| PD-10 | Tower changes; employee in more than one tower; tower selection | FR-SUB-005, FR-TWR-002, 004 |
| PD-11 | Deadline extension process | FR-DLN-006 |
| PD-12 | Action for each pre-send check result | FR-ASN-006, FR-DLN-008, FR-NTF-014, FR-ESC-010 |
| PD-13 | Retry rules | FR-NTF-018 |
| PD-14 | Meaning of performance; report content, frequency, and export | FR-DSH-007, 008, FR-RPT-001 to 004, 007 |
| PD-16 | Contact details, consent, contact hours, time zone | FR-NTF-012, 013 |
| PD-17 | Team assignments | FR-ASN-003, 008, FR-PRG-004 |
| PD-19 | Data retention and compliance | FR-RPT-011, FR-AUD-003 |

### 14.2 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-20 | What are the authentication rules: sign-in method (own credentials or company login), password rules, password reset, account lockout, session timeout? | Defines login and security behaviour (FR-AUTH-010). | `non_functional_requirements.md` | Open |
| PD-21 | Can or must the Tower Lead enter a reason or comment with Approve, Reject, and Request Modification? Who can read it? | Defines decision screens and history (FR-APR-008). | `business_rules.md` | Open |
| PD-22 | Can an employee edit or withdraw a submission after it is submitted, and until which status? Can other roles edit? | Defines edit rules (FR-SUB-011). | `business_rules.md` | Open |
| PD-23 | What does a progress update contain (percentage, comment, attachment)? How often is it expected? Can progress decrease? Must progress be 100% before submitting for review? | Defines progress screens and validation (FR-PRG-001, 005, 007). | `business_rules.md` | Open |
| PD-24 | How is each dashboard count defined (for example, Pending, Approved)? Are counts cumulative or for the current state? | Avoids different meanings across the dashboard and reports (FR-DSH-003, 005). | `business_rules.md` | Open |
| PD-25 | What is the exact definition of Overdue and Delayed (cut-off time on the target date)? Which date rules apply (past dates, maximum duration)? | Defines deadline monitoring and escalation (FR-DLN-002, 005). | `business_rules.md` | Open |
| PD-26 | How often are deadlines checked and dashboards refreshed? What content and filters do the dashboards and notification history have? | Defines monitoring frequency and dashboard design (FR-DLN-004, FR-DSH-009, 010, FR-TWR-006, FR-RPT-009). | `non_functional_requirements.md` | Open |
| PD-27 | Is there one escalation level or several? Does escalation repeat? Who receives later escalations? | Defines escalation rules (FR-ESC-007). | `business_rules.md` | Open |
| PD-28 | What are the notification contents, templates, and language (including the phone call message)? Which events besides the sample schedule trigger notifications? | Defines the notification module (FR-NTF-006, 011, FR-AUD-004). | `business_rules.md` | Open |
| PD-29 | From which date is "Day n" counted? Do reminder rules apply to all innovations or can they differ by tower or priority? Are weekends and holidays treated differently? | Defines reminder scheduling (FR-NTF-008). | `business_rules.md` | Open |
| PD-30 | Which roles can see notification history, escalation history, approval history, and audit logs? | Defines visibility and privacy (FR-AUTH-005, FR-ESC-009, FR-RPT-010, FR-AUD-003). | `user_roles_and_permissions.md` | Open |
| PD-31 | Which activities must be written to the audit log, and for how long? | Defines audit scope (FR-AUD-001, 003). | `non_functional_requirements.md` | Open |
| PD-32 | What happens when a tower has no Tower Lead, has more than one, the Tower Lead is on leave, or the Tower Lead is the submitter? | Defines review routing (FR-TWR-005). | `business_rules.md` | Open |

---

## Appendix A: Traceability from Business Requirements to Functional Requirements

Every business requirement in `business_requirements.md` is covered by at least one functional requirement.

| BR | Business Requirement (short) | Functional Requirements |
|---|---|---|
| BR-001 | Employees submit innovation ideas after login | FR-AUTH-001, FR-SUB-001 |
| BR-002 | Unique Innovation ID | FR-SUB-003 |
| BR-003 | Record innovation fields | FR-SUB-002, 004, 006 |
| BR-004 | Supporting documents | FR-SUB-008 |
| BR-005 | Organise by tower | FR-SUB-005, FR-TWR-003 |
| BR-006 | Supported towers | FR-TWR-001, 002 |
| BR-007 | Tower Lead sees own tower | FR-AUTH-004, FR-TWR-006, FR-PRG-010 |
| BR-008 | Tower Lead reviews | FR-SUB-007, FR-TWR-005, FR-APR-001, 002, 004 |
| BR-009 | Approve, reject, request modification | FR-SUB-010, FR-APR-003, 005, 006, 007, 010 |
| BR-010 | Approval history | FR-APR-009 |
| BR-011 | Managers approve or reject | FR-APR-004 |
| BR-012 | Assign to employee or team | FR-ASN-001, 002, 003, 004, 005 |
| BR-013 | Handle change of assignment | FR-ASN-006 |
| BR-014 | Target completion date for each assigned innovation | FR-DLN-001, 002, FR-ASN-005 |
| BR-015 | Track target completion dates | FR-DLN-003 |
| BR-016 | Monitor against deadlines | FR-DLN-004, 005, FR-ASN-007, FR-PRG-011 |
| BR-017 | Deadline extensions | FR-DLN-006, 007, 008, FR-ESC-010 |
| BR-018 | Employee updates progress | FR-PRG-001, 004, 005 |
| BR-019 | Record progress updates | FR-PRG-003 |
| BR-020 | Show status and progress | FR-PRG-002 |
| BR-021 | Submit completed innovation | FR-PRG-007 |
| BR-022 | Verify and mark Completed | FR-PRG-008, 009 |
| BR-023 | Stop reminders on completion | FR-PRG-008, FR-NTF-015, FR-ESC-006 |
| BR-024 | Escalate to responsible manager | FR-ESC-001, 002, 003 |
| BR-025 | Record escalations | FR-ESC-005, 009 |
| BR-026 | Configure escalation rules | FR-ESC-004 |
| BR-027 | Statistics, completion rates, pending, performance | FR-AUTH-008, FR-RPT-001 to 004 |
| BR-028 | Overdue reports | FR-DLN-005, FR-ESC-008, FR-RPT-005 |
| BR-029 | Management dashboard | FR-DSH-001 to 010 |
| BR-030 | Role-based access | FR-AUTH-002, 003, 005 to 009, FR-TWR-007, FR-RPT-006, 010, FR-AUD-004 |
| BR-031 | Notification history | FR-RPT-008, 009, 010, 011 |
| BR-032 | Audit logs | FR-AUD-001, 002, 003 |
| BR-033 | Three notification channels | FR-NTF-001, 004, 005, 006 |
| BR-034 | Automatic communication | FR-NTF-002 |
| BR-035 | Background operation | FR-NTF-003, FR-DLN-004 |
| BR-036 | Configurable reminder schedule | FR-NTF-007, 009, FR-ESC-003, FR-AUD-004 |
| BR-037 | Send per configured rules | FR-NTF-008, 010 |
| BR-038 | Pre-send checks | FR-NTF-014, 016, FR-PRG-006, FR-DLN-008 |
| BR-039 | Stop reminders on completion | FR-NTF-015 |
| BR-040 | Notification log | FR-NTF-017, FR-RPT-011 |
| BR-041 | Retry mechanism | FR-NTF-018 |

---

## Appendix B: Requirement Count Summary

| Module | Code | Total | Stated (fully or partly) | Derived (fully or partly) | With a pending detail | Pending only |
|---|---|---|---|---|---|---|
| 1. User Authentication | AUTH | 10 | 7 | 3 | 2 | 1 |
| 2. Innovation Submission | SUB | 11 | 4 | 4 | 6 | 3 |
| 3. Tower Management | TWR | 7 | 5 | 2 | 4 | 0 |
| 4. Approval and Rejection | APR | 10 | 8 | 2 | 3 | 1 |
| 5. Innovation Assignment | ASN | 8 | 4 | 3 | 4 | 2 |
| 6. Deadline Management | DLN | 8 | 7 | 2 | 6 | 0 |
| 7. Progress Tracking | PRG | 11 | 9 | 2 | 6 | 1 |
| 8. Automated Notifications | NTF | 18 | 15 | 1 | 8 | 3 |
| 9. Overdue Escalation | ESC | 10 | 7 | 2 | 4 | 2 |
| 10. Management Dashboard | DSH | 10 | 9 | 1 | 6 | 0 |
| 11. Reports and Notification History | RPT | 11 | 7 | 4 | 7 | 1 |
| 12. Audit Logging and System Configuration | AUD | 4 | 2 | 2 | 3 | 0 |
| **Total** | | **118** | **84** | **28** | **59** | **14** |

> A requirement can be both Stated and Pending when the need is in the PDF but a detail is missing, or both Stated and Derived when part of the behaviour is derived. The columns therefore do not add up to the total. "Pending only" counts requirements where the whole behaviour awaits a decision.

---

## Appendix C: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] Each functional requirement is supported by a business requirement and the project PDF.
- [ ] Requirements marked **Derived** are confirmed or removed.
- [ ] Assumptions A-09 to A-14 are confirmed, changed, or removed.
- [ ] Pending decisions PD-20 to PD-32 have an owner and a plan.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md` | Stage 1 | Draft v0.3 (approval pending) |
| `functional_requirements.md` (this document) | Stage 1 | Draft v0.1 for review |
| `non_functional_requirements.md` | Stage 1 | Not started |
| `user_roles_and_permissions.md` | Stage 1 | Not started |
| `business_rules.md` | Stage 1 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
