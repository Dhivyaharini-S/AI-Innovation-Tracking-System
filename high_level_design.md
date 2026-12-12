# High-Level Design

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `high_level_design.md`
**Location in repository:** `docs/02_Architecture/high_level_design.md`
**Stage:** Stage 2 – Software Architecture Design
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§4, §5, §8, §9, §10, §12)
**Parent documents:** `business_requirements.md` (v0.3), `functional_requirements.md` (v0.1), `non_functional_requirements.md` (v0.1), `user_roles_and_permissions.md` (v0.1), `business_rules.md` (v0.1), `system_architecture.md` (v0.1)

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
| 0.1 | 05-12-2026 | First draft prepared for review |

### Table of Contents

- [About This Document](#about-this-document)
- [1. High-Level System Overview](#1-high-level-system-overview)
- [2. Major Modules](#2-major-modules)
- [3. Employee Module](#3-employee-module)
- [4. Innovation Management Module](#4-innovation-management-module)
- [5. Approval Module](#5-approval-module)
- [6. Assignment Module](#6-assignment-module)
- [7. Progress Tracking Module](#7-progress-tracking-module)
- [8. Notification Module](#8-notification-module)
- [9. Escalation Module](#9-escalation-module)
- [10. Dashboard and Reporting Module](#10-dashboard-and-reporting-module)
- [11. Audit Log Module](#11-audit-log-module)
- [12. Communication Between Modules](#12-communication-between-modules)
- [13. High-Level Data Flow](#13-high-level-data-flow)
- [14. Mermaid Component Diagram](#14-mermaid-component-diagram)
- [15. Assumptions](#15-assumptions)
- [16. Pending Decisions and Open Questions](#16-pending-decisions-and-open-questions)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Review and Approval](#appendix-b-review-and-approval)

---

## About This Document

### Purpose

This document describes the system **by business module**. For each module it explains the purpose, the main responsibilities, the inputs, and the outputs. It then shows how the modules talk to each other and how data moves through the system.

`system_architecture.md` describes the components and layers. This document does **not** repeat that detail. It groups the components of the architecture into modules that are easy to review and that `low_level_design.md` can detail one by one.

### What This Document Does Not Contain

- Application source code (PDF §20; BRD C-01).
- Implementation-level framework configuration and source code. The confirmed stack is documented in `technology_stack.md`.
- Database tables with columns, API endpoint definitions, or screen layouts. These are covered by `database_design.md`, `api_specification.md`, and `screen_design.md`.

### Markers Used

| Marker | Meaning |
|---|---|
| **Stated** | The requirement or element comes from the PDF or from an earlier document. |
| **Derived** | It follows directly from a stated item. |
| **Proposed** | It is a design proposal in this document. It is an assumption (**A-81** onward, see [Section 15](#15-assumptions)) and needs approval. |
| **Pending** | A decision is still open (**PD-xx**). The design does not guess it. It keeps a policy point where the decision will be applied (`system_architecture.md` Section 5.6). |

Identifiers from earlier documents are reused so that the documents stay consistent: `BR-xxx`, `FR-xxx-nnn`, `NFR-xxx-nnn`, `RULE-xxx`, `PRM-xxx`, and the architecture component IDs `UI-xx`, `APP-xx`, `NE-xx`, `BG-xx`, `DAT-xx`, `INF-xx`, `EXT-xx`. Module IDs `MOD-xx` and `SUP-xx` are new in this document (A-81).

Numbering of new items continues from the earlier documents: assumptions start at **A-81** and pending decisions at **PD-65**.

---

## 1. High-Level System Overview

### 1.1 Purpose of the System

*Source: PDF §1.1, §1.2*

The system is a centralised platform where employees of a large IT organisation submit innovation ideas by technology tower. Tower Leads review and approve them. Approved innovations are assigned, given a target completion date, tracked, and completed. An automated follow-up engine sends reminders by WhatsApp, Email, and phone calls, and escalates overdue work. Management sees dashboards and reports. All important activity is recorded in history and audit records.

### 1.2 The Business Process in One View

*Source: PDF §4 (Steps 1 to 11)*

| Step | Business Activity | Handled by Module |
|---|---|---|
| 1 | Innovation submission | MOD-02 Innovation Management |
| 2 | Initial review by the Tower Lead | MOD-03 Approval |
| 3 | Approval, rejection, or request for modification | MOD-03 Approval |
| 4 | Assignment to an employee or team | MOD-04 Assignment |
| 5 | Target completion date | MOD-04 Assignment with SUP-01 Deadline Management (actor pending, PD-06) |
| 6 | Progress monitoring | MOD-05 Progress Tracking |
| 7 | Automated follow-up | MOD-06 Notification |
| 8 | Escalation | MOD-07 Escalation |
| 9 | Completion submitted for review | MOD-05 Progress Tracking |
| 10 | Final review and Completed | MOD-05 Progress Tracking (reviewer role pending, PD-06) |
| 11 | Reporting | MOD-08 Dashboard and Reporting |

Throughout all steps, MOD-01 decides who may act, and MOD-09 keeps the audit record.

### 1.3 Users and External Parties

*Source: PDF §3.1, §8.2; `user_roles_and_permissions.md`*

| Party | Role in the High-Level Design |
|---|---|
| Employee | Submits ideas, updates progress, receives reminders. |
| Tower Lead | Reviews and approves the innovations of the tower, and assigns them. |
| Super Admin | Maintains users, towers, reminder and escalation rules, and settings. |
| Management | Views dashboards and reports. |
| Innovation Manager | Monitors all innovations. Screens are not defined in the PDF (PD-41). |
| Project Manager | Monitors assigned innovations and deadlines. Screens are not defined in the PDF (PD-41). |
| System (Automated Follow-up Engine) | Works in the background. It is not a user role. |
| WhatsApp, Email, and Telephony/Voice services | Deliver the notifications. Providers are not decided (PD-15). |
| AI provider, identity provider, employee data source | Optional. Scope is pending (PD-58, PD-04, PD-64). They are **not** part of the baseline design. |

### 1.4 Design Principles

These principles come from the architectural drivers in `system_architecture.md` Section 1.3.

| Principle | Meaning for the Modules | Source |
|---|---|---|
| Modular separation | Business modules have clear responsibilities and do not become separate deployable services by default. | `system_architecture.md`; confirmed stack |
| One owner per record type | Each kind of data has one owning module that writes it. Other modules use the owner's interface. | A-85; NFR-MNT-001 |
| Rules in one place | Business rules and allowed status changes are applied by the shared Workflow and Rules module, not repeated in each module. | APP-12 |
| Access checked on the server | Every request is checked for role and data scope before a module runs. | BR-030; NFR-SEC-002 |
| Follow-up works without users | Notification and escalation run in the background and need no logged-in user. | BR-035; PDF §5.4 |
| Rules as data | Reminder and escalation rules are stored and changed by the administrator. They are not fixed in the program. | BR-036; NFR-SCL-005 |
| No guessing of open rules | Open business decisions stay as policy points until decided. | `system_architecture.md` §5.6 |
| Full history | Decisions, assignments, progress, notifications, and escalations are recorded and cannot be silently changed. | BR-032; NFR-AUD-001 to 008 |

---

## 2. Major Modules

### 2.1 Business Modules

*Proposed grouping (A-81). The components are those of `system_architecture.md` Section 3.*

| ID | Module | Architecture Components | Functional Modules | Main Users | Status |
|---|---|---|---|---|---|
| MOD-01 | Employee and Organisation | APP-02, APP-03, APP-04 (users, roles, towers), UI-01 (login) | FR-AUTH, FR-TWR | All roles; Super Admin manages | Stated (services in PDF §8.2); grouping Proposed |
| MOD-02 | Innovation Management | APP-05, DAT-02 | FR-SUB | Employee | Stated |
| MOD-03 | Approval | APP-06 | FR-APR | Tower Lead | Stated |
| MOD-04 | Assignment | APP-07 | FR-ASN | Tower Lead (others pending) | Stated |
| MOD-05 | Progress Tracking | APP-09 | FR-PRG | Employee, reviewing manager | Stated |
| MOD-06 | Notification | NE-01 to NE-08, NE-10, APP-14, BG-01 to BG-03, EXT-01 to EXT-03 | FR-NTF | System; Super Admin (configuration) | Stated |
| MOD-07 | Escalation | NE-09 with NE-02, NE-03, NE-10; overdue detection in APP-08 | FR-ESC | System; responsible manager | Stated (function); grouping Proposed (A-86) |
| MOD-08 | Dashboard and Reporting | APP-10, UI-04 | FR-DSH, FR-RPT | Management, all roles within scope | Stated |
| MOD-09 | Audit Log | APP-11 | FR-AUD | Authorised users (pending, PD-31) | Stated (data); service Proposed |

### 2.2 Supporting Services

These are shared by several modules. They are not business modules, but the modules cannot work without them.

| ID | Supporting Service | Components | Purpose | Status |
|---|---|---|---|---|
| SUP-01 | Deadline Management | APP-08 | Owns target dates, extension requests, and overdue detection. Used by MOD-04, MOD-05, MOD-06, and MOD-07. | Function Stated; grouping Proposed (A-83, PD-66) |
| SUP-02 | Platform Services | APP-01 (API Layer), APP-12 (Workflow and Rules), APP-13 (Event Publisher) | Single entry point, shared rules and status changes, and reliable event passing. | Proposed |
| SUP-03 | Infrastructure | DAT-01, DAT-03, INF-01 to INF-03 | Database, configuration and secrets, logging, backup, and deployment. | Stated (concepts) |
| SUP-04 | AI Integration (optional) | APP-15, EXT-04 | Optional AI gateway. **Not in the baseline.** | Pending (PD-58) |

### 2.3 Module Structure at a Glance

| Module | Owns (Main Data) | Publishes Events | Reacts to Events |
|---|---|---|---|
| MOD-01 | Users, roles, towers, tower-employee links, contact details | UserDeactivated | None |
| MOD-02 | Innovation record, attachments | InnovationSubmitted | None |
| MOD-03 | Approval history | InnovationApproved, InnovationRejected, ModificationRequested | None |
| MOD-04 | Assignment records | InnovationAssigned, AssignmentChanged | None |
| MOD-05 | Progress updates, completion | ProgressUpdated, SubmittedForReview, InnovationCompleted | None |
| MOD-06 | Reminder rules, planned notifications, notification log | None (reports results through its log) | InnovationAssigned, AssignmentChanged, DeadlineSet, DeadlineExtended, InnovationCompleted, UserDeactivated |
| MOD-07 | Escalation records | None | InnovationOverdue, InnovationCompleted |
| MOD-08 | None (reads only) | None | None |
| MOD-09 | Audit log | None | All events listed in Section 12.3 |
| SUP-01 | Target dates, extension requests | DeadlineSet, DeadlineExtended, ExtensionRequested, ExtensionDecided, InnovationOverdue | None |

*Data ownership is proposed (A-85) and is detailed in [Section 13.3](#133-data-ownership).*

---

## 3. Employee Module

**ID:** MOD-01 (Employee and Organisation)

| Item | Details |
|---|---|
| Purpose | Knows who the users are, which role and tower each one has, and how to reach them. Confirms identity at login and decides what each user may do. |
| Components | APP-02 Authentication Service, APP-03 Access Control Component, APP-04 Administration Service. Screens: login (UI-06), Employee Portal (UI-01), User Management and Tower Management (UI-03). |
| Requirements | FR-AUTH-001 to 010; FR-TWR-001 to 007 |
| Main users | All roles use login and access control. The Super Admin maintains the data. |
| Status | Stated (Authentication Service, Employees, Towers, and Roles in PDF §8.2 and §9.1); grouping Proposed (A-82) |

### 3.1 Main Responsibilities

- **Login and logout.** Check credentials, apply security rules, and end the session (FR-AUTH-001, FR-AUTH-010). The rules (sign-in method, password, lockout, timeout) are pending (PD-20).
- **Identify the role** of the logged-in user (FR-AUTH-002).
- **Decide what a user may do.** Apply the permission matrix and the data scope: own records for an Employee, own tower for a Tower Lead, all towers for an Innovation Manager, consolidated data for Management (FR-AUTH-003 to 008). Anything not granted is denied.
- **Maintain users and roles.** The Super Admin creates users, assigns roles and towers, and deactivates users (FR-AUTH-009).
- **Maintain towers.** Keep the list of IT towers, link employees to towers, and identify the Tower Lead of each tower (FR-TWR-001, 002, 004, 005). Whether towers can be added or changed, and whether an employee can belong to more than one tower, is pending (PD-10).
- **Hold contact details** needed by the Notification module. Where they come from, and consent and contact hours, are pending (PD-16, PD-64).
- **Publish `UserDeactivated`** so that open assignments can be handled. The handling is pending (PD-48).

### 3.2 Inputs

| Input | From |
|---|---|
| Credentials | User, through the login screen |
| User, role, tower, and Tower Lead data | Super Admin, through User Management and Tower Management |
| Employee master data | Super Admin entry. A file import or organisation directory is an option (PD-64) |
| Contact details and consent | Source pending (PD-16, PD-64) |
| Permission questions ("may this user do this?") | All other modules, through the API Layer |

### 3.3 Outputs

| Output | To |
|---|---|
| Authenticated identity, role, and data scope | API Layer and all modules |
| Allow or deny decision for each request | API Layer |
| Employee name, tower, and role information | MOD-02 to MOD-08 for display and routing |
| Tower Lead of a tower | MOD-03 (routing of submissions), MOD-04 |
| Recipient contact details | MOD-06 (Recipient and Template Resolver) |
| `UserDeactivated` event | MOD-06, MOD-09 |
| Audit entries for user and role changes | MOD-09 |

### 3.4 Pending Points

Manager role mapping (PD-06); authentication rules (PD-20); roles, access, and conflict of interest (PD-42 to PD-48); screens for Innovation Manager and Project Manager (PD-41).

---

## 4. Innovation Management Module

**ID:** MOD-02

| Item | Details |
|---|---|
| Purpose | Owns the innovation record from the moment an employee submits an idea. |
| Components | APP-05 Innovation Management Service, DAT-02 Attachment Storage. Screens: Submit Innovation, My Innovations (UI-01). |
| Requirements | FR-SUB-001 to 011 |
| Main users | Employee (submits and views); all other modules read the record. |
| Status | Stated |

### 4.1 Main Responsibilities

- **Accept a submission** from a logged-in employee (FR-SUB-001) and **validate** it before saving (FR-SUB-006).
- **Capture the details**: at least the title and the tower. The full field list, required fields, and allowed values are pending (FR-SUB-002; PD-05).
- **Create a unique Innovation ID** that is never reused (FR-SUB-003). The sample format INV-1001 is only an example.
- **Record who submitted and when** (FR-SUB-004) and **link the innovation to a tower** (FR-SUB-005).
- **Set the initial status** and make the submission available to the Tower Lead (FR-SUB-007). The status name "Submitted" is indicative (PD-05).
- **Store supporting documents** with the innovation (FR-SUB-008). Rules on file types, size, and retention are pending (PD-09, PD-61).
- **Show an employee their own innovations**, submitted or assigned (FR-SUB-009).
- **Accept a changed submission** after a modification request and return it for review (FR-SUB-010). Whether the Innovation ID stays the same is pending (PD-68).
- **Edit and withdrawal rules** are pending (FR-SUB-011; PD-22).

The innovation record carries the current status. Status changes are made only through allowed changes defined in APP-12 (A-85).

### 4.2 Inputs

| Input | From |
|---|---|
| Submission form data and attachments | Employee, through UI-01 |
| Resubmission after a modification request | Employee, through UI-01 |
| Status change requests | MOD-03, MOD-04, MOD-05, SUP-01 (applied under the rules in APP-12) |
| Identity, role, and tower of the submitter | MOD-01 |

### 4.3 Outputs

| Output | To |
|---|---|
| Innovation record with Innovation ID and status | All modules; employee screens |
| Submission waiting for review | MOD-03 (Pending Approvals) |
| Stored attachment files | DAT-02; shown on review screens |
| `InnovationSubmitted` event | MOD-09 |
| Validation messages | Employee |

### 4.4 Pending Points

Fields and allowed values (PD-05); editing and withdrawal (PD-22); attachments (PD-09, PD-61); resubmission behaviour (PD-07, PD-68).

---

## 5. Approval Module

**ID:** MOD-03

| Item | Details |
|---|---|
| Purpose | Runs the review of a submitted innovation and records the decision. |
| Components | APP-06 Approval Workflow Service. Screens: Pending Approvals, Innovation Review (UI-02). |
| Requirements | FR-APR-001 to 010 |
| Main users | Tower Lead of the innovation's tower |
| Status | Stated |

### 5.1 Main Responsibilities

- **List the submissions waiting for review** for the Tower Lead's own tower only (FR-APR-001, FR-AUTH-004).
- **Show the full submission and attachments** for review (FR-APR-002).
- **Accept one of three decisions**: Approve, Reject, or Request Modification (FR-APR-003). This is stated in PDF §4 Step 3.
- **Allow the decision only for the Tower Lead of that tower** (FR-APR-004).
- **On approval**, make the innovation available for assignment (FR-APR-005).
- **On rejection**, close the review and show the decision to the employee (FR-APR-006). What happens next is pending (PD-07).
- **On a modification request**, return the innovation to the employee (FR-APR-007).
- **Keep an approval history** with the innovation, decision, decision maker, and date and time. It cannot be changed (FR-APR-009).
- **Prevent conflicting decisions** on the same submission version (FR-APR-010).
- **Decision comments** are pending: whether they are allowed or required, and who can read them (FR-APR-008).

### 5.2 Inputs

| Input | From |
|---|---|
| Decision and comment (comment rules pending) | Tower Lead, through UI-02 |
| Submitted innovation | MOD-02 |
| Tower Lead of the tower | MOD-01 |

### 5.3 Outputs

| Output | To |
|---|---|
| Updated status: Approved, Rejected, or Modification Requested (indicative names) | MOD-02 (innovation record) |
| Approved innovation available for assignment | MOD-04 |
| Modification request shown to the employee | MOD-02, UI-01 |
| Approval history record | Owned data (Approval_History) |
| `InnovationApproved`, `InnovationRejected`, `ModificationRequested` events | MOD-09 |

### 5.4 Pending Points

Role that approves if not the Tower Lead (PD-06); action after rejection (PD-07); decision comments (FR-APR-008); whether the employee is informed by notification (PD-28).

---

## 6. Assignment Module

**ID:** MOD-04

| Item | Details |
|---|---|
| Purpose | Gives an approved innovation to an employee or team, and starts the follow-up for it. |
| Components | APP-07 Assignment Management Service. Screen: Assign Innovation (UI-02). The target date is handled with SUP-01 (APP-08). |
| Requirements | FR-ASN-001 to 008; FR-DLN-001 |
| Main users | Tower Lead (other roles pending) |
| Status | Stated |

### 6.1 Main Responsibilities

- **Assign only approved innovations** (FR-ASN-001).
- **Control who can assign.** The Tower Lead of the tower is stated. Other roles are pending (FR-ASN-002; PD-06).
- **Accept an employee or a team as the assignee** (FR-ASN-003). The meaning of a team, who is accountable, and who gets reminders are pending (FR-ASN-008; PD-17).
- **Record each assignment** with the innovation, assignee, who assigned, and the date and time (FR-ASN-004).
- **Update the innovation** to the assigned status and show it to the assignee (FR-ASN-005).
- **Require a target completion date** for an assigned innovation, through SUP-01 (FR-DLN-001). Who sets the date is pending (PD-06).
- **Change an assignment** and keep the previous assignee in the history (FR-ASN-006).
- **Show assigned innovations** to the assignee and to the people who monitor them (FR-ASN-007).
- **Publish `InnovationAssigned` and `AssignmentChanged`** so that MOD-06 can create or update the planned notifications (FR-NTF-008).

### 6.2 Inputs

| Input | From |
|---|---|
| Assignee and target completion date | Authorised user, through UI-02 |
| Approved innovation | MOD-03 through MOD-02 |
| List of employees (and teams, once defined) | MOD-01 |

### 6.3 Outputs

| Output | To |
|---|---|
| Assignment record | Owned data (Innovation_Assignments) |
| Updated status (indicative: Assigned) | MOD-02 |
| Innovation visible on the assignee's My Innovations | UI-01 |
| Target date | SUP-01 |
| `InnovationAssigned`, `AssignmentChanged` events | MOD-06, MOD-09 |

### 6.4 Pending Points

Which role assigns and sets deadlines (PD-06); team assignments (PD-17); what happens to reminders when the assignment changes (PD-12).

---

## 7. Progress Tracking Module

**ID:** MOD-05

| Item | Details |
|---|---|
| Purpose | Records the progress of assigned innovations and handles the completion and final review. |
| Components | APP-09 Progress Tracking Service. Screens: Update Progress (UI-01), Team Progress (UI-02), monitoring views (UI-05, pending). |
| Requirements | FR-PRG-001 to 011 |
| Main users | Assigned employee; the manager who performs the final review; monitoring roles |
| Status | Stated |

### 7.1 Main Responsibilities

- **Accept regular progress updates** from the assignee (FR-PRG-001) and **validate** them. The percentage must be from 0 to 100. Other rules, such as whether progress may decrease, are pending (FR-PRG-005).
- **Keep a separate record of every update** with the progress value, the person, and the date and time (FR-PRG-003).
- **Store the date of the last update** so that the Notification module can check whether the employee has updated progress (FR-PRG-006).
- **Show status and progress percentage** on every innovation record and list (FR-PRG-002).
- **Allow updates only by authorised users.** The assignee is stated. Team rules are pending (FR-PRG-004).
- **Accept "Submit for Review"** from the assignee when the work is complete (FR-PRG-007).
- **Let the authorised manager verify the work and mark it Completed** (FR-PRG-008). The role is pending (PD-06).
- **Let Tower Leads see team progress** and let monitoring roles see progress (FR-PRG-010, FR-PRG-011).
- **Publish `ProgressUpdated`, `SubmittedForReview`, and `InnovationCompleted`.** `InnovationCompleted` makes MOD-06 and MOD-07 cancel all pending reminders and escalations (FR-NTF-015, FR-ESC-006; RULE-CAN).

If the final review is not satisfactory, the PDF does not say what happens (FR-PRG-009; PD-08). The design keeps a policy point for this decision.

### 7.2 Inputs

| Input | From |
|---|---|
| Progress value and comment | Assigned employee, through UI-01 |
| Submit-for-review action | Assigned employee |
| Verification and completion decision | Authorised manager (role pending) |
| Assignment and innovation status | MOD-04, MOD-02 |

### 7.3 Outputs

| Output | To |
|---|---|
| Progress update record | Owned data (Innovation_Updates) |
| Current status and progress percentage | MOD-02, MOD-08, UI-01, UI-02 |
| Date of last update | MOD-06 (pre-send check) |
| `ProgressUpdated`, `SubmittedForReview`, `InnovationCompleted` events | MOD-06, MOD-07, MOD-09 |

### 7.4 Pending Points

Reviewer role (PD-06); unsatisfactory final review (PD-08); team progress (PD-17); whether the reviewer is notified (PD-28).

---

## 8. Notification Module

**ID:** MOD-06 (the Automated Follow-up Engine)

| Item | Details |
|---|---|
| Purpose | Automatically reminds employees about their assigned innovations through WhatsApp, Email, and automated phone calls, in the background and without a logged-in user. This is the most important module in the PDF (§5). |
| Components | NE-01 Schedule Planner and Cancellation Handler; NE-02 Reminder and Escalation Rule Manager; NE-03 Pre-Send Checker; NE-04 Recipient and Template Resolver; NE-05, NE-06, NE-07 channel adapters; NE-08 Retry Manager; NE-10 Notification Logger; APP-14 Provider Callback Endpoint; BG-01 Scheduler, BG-02 Task Queue, BG-03 Background Workers; EXT-01 to EXT-03. Screens: Reminder Configuration and Notification Configuration (UI-03); Notification History (UI-01). |
| Requirements | FR-NTF-001 to 018 |
| Main users | The system acts. The Super Admin configures the rules. |
| Status | Stated (engine, channels, checks, logs, retry); internal parts Proposed |

### 8.1 Main Responsibilities

- **Support three channels**: WhatsApp, Email, and automated phone call (FR-NTF-001, 004, 005, 006). One adapter per channel, so that a failure in one channel does not stop the others, and a provider can be replaced (NFR-REL-005, NFR-MNT-002).
- **Plan the notifications** for each assigned innovation from the reminder rules, once it has an assignee and a target date (FR-NTF-008).
- **Hold configurable reminder rules** that the Super Admin can create, change, and deactivate: timing, notification type, channel, and recipient (FR-NTF-007, FR-NTF-009). The schedule in PDF §5.2 (Day 1 to Day 16) is only an example. The real intervals are set by the administrator.
- **Send due notifications** by starting work at the right time through the Scheduler, Task Queue, and Workers (FR-NTF-003).
- **Run the six checks before every send** (PDF §5.3; FR-NTF-014): is the innovation completed, has the employee updated progress, has the deadline been extended, is an extension request pending, has the assignment changed, and has the notification already been sent. The action for four of the six results is pending (PD-12).
- **Stop all reminders when the innovation is completed** (FR-NTF-015), and **never send the same notification twice** (FR-NTF-016).
- **Find the recipient and prepare the message** using minimum data. Content, language, consent, contact hours, and missing contact data are pending (FR-NTF-011 to 013; PD-16, PD-28).
- **Retry failed sends** and record each attempt (FR-NTF-018; PDF §5.4). Retry rules are pending (PD-13).
- **Log every attempt, outcome, skip, and cancellation** with the reason (FR-NTF-017).
- **Receive delivery status** from providers where they support it (APP-14). The level of tracking is pending (PD-62).
- **Send the manager alert** on the deadline date defined by the rule (FR-NTF-010).

### 8.2 Inputs

| Input | From |
|---|---|
| Events `InnovationAssigned`, `AssignmentChanged`, `DeadlineSet`, `DeadlineExtended`, `InnovationCompleted`, `UserDeactivated` | MOD-04, SUP-01, MOD-05, MOD-01 |
| Reminder rules | Super Admin, through UI-03 |
| Current state of the innovation: status, last progress date, target date, extension requests, assignment | MOD-02, MOD-05, MOD-04, SUP-01 (read for the six checks) |
| Recipient contact details and consent | MOD-01 |
| Time triggers | BG-01 Scheduler |
| Delivery status | Providers, through APP-14 |

### 8.3 Outputs

| Output | To |
|---|---|
| Messages (WhatsApp, Email, phone call) | EXT-01, EXT-02, EXT-03, then the employee or manager |
| Notification log record for every attempt, skip, and cancellation | Owned data (Notification_Logs); shown by MOD-08 |
| Planned notifications, updated or cancelled | Owned data (planned notifications; table to be decided) |
| Delivery status updates | Notification log |
| Failure alerts for operators | Logging and monitoring (INF-01); recipient pending (PD-40) |

### 8.4 Pending Points

Action for each pre-send check (PD-12); retry rules and all-channel failure (PD-13); providers (PD-15); consent, contact hours, and time zone (PD-16); reminder rule scope, weekends, and holidays (PD-29); missed notifications after downtime (PD-39); content and language (PD-28); queue product (PD-60).

---

## 9. Escalation Module

**ID:** MOD-07

| Item | Details |
|---|---|
| Purpose | Makes sure an innovation that passes its target date does not go unnoticed, by informing the responsible manager and the employee. |
| Components | NE-09 Escalation Manager; overdue detection in APP-08 (SUP-01); rules in NE-02; the pre-send check (NE-03), channel adapters (NE-05 to NE-07), and logger (NE-10) are shared with MOD-06. |
| Requirements | FR-ESC-001 to 010; FR-DLN-005 |
| Main users | The system acts. The responsible manager and the employee receive the escalation. The Super Admin configures the rules. |
| Status | Stated (function); grouping Proposed (A-86) |

### 9.1 Main Responsibilities

- **Detect overdue innovations**: the target completion date has passed and the innovation is not completed (FR-ESC-001, FR-DLN-005). The exact cut-off and the meaning of "delayed" are pending (PD-25).
- **Escalate to the responsible manager** (FR-ESC-002). Which role this is, is pending (PD-06).
- **Notify both the employee and the manager** on overdue, as in the PDF sample (FR-ESC-003).
- **Hold configurable escalation rules**: timing, recipients, and channels (FR-ESC-004).
- **Record every escalation** with the innovation, recipients, channel, date and time, and outcome (FR-ESC-005), and **show the escalation history** on the innovation (FR-ESC-009).
- **Stop when the innovation is completed** (FR-ESC-006).
- **Check for a pending extension request or a changed deadline before escalating** (FR-ESC-010). The action is pending (PD-12).
- **List overdue innovations** within the user's scope (FR-ESC-008).
- **Escalation levels and repetition** are pending (FR-ESC-007; PD-27).

### 9.2 Inputs

| Input | From |
|---|---|
| `InnovationOverdue` event | SUP-01 (scheduled overdue check) |
| Escalation rules | Super Admin, through UI-03 |
| Responsible manager and employee contact | MOD-01 |
| `InnovationCompleted` event | MOD-05 |
| Extension and deadline information | SUP-01 |

### 9.3 Outputs

| Output | To |
|---|---|
| Escalation notification (Day 16 in the sample) | The employee and the responsible manager, through the channel adapters |
| Escalation record | Owned data (Escalation_Logs) |
| Notification log record | MOD-06 log |
| Overdue lists and escalation history | MOD-08 |
| Audit entries | MOD-09 |

### 9.4 Pending Points

Responsible manager (PD-06); overdue definition (PD-25); levels, repetition, and later recipients (PD-27); extension handling (PD-11).

---

## 10. Dashboard and Reporting Module

**ID:** MOD-08

| Item | Details |
|---|---|
| Purpose | Gives each role the view of the data that it needs and is allowed to see. |
| Components | APP-10 Reporting Service. Screens: Management Dashboard (UI-04), Employee Dashboard and Tower Dashboard (UI-01, UI-02), Notification History (UI-01). |
| Requirements | FR-DSH-001 to 010; FR-RPT-001 to 011 |
| Main users | Management (consolidated); every role within its scope |
| Status | Stated |

### 10.1 Main Responsibilities

- **Show the Management Dashboard** with Total, Approved, Completed, Pending, and Overdue Innovations, and Tower-Wise and Employee-Wise Performance (FR-DSH-001 to 008; PDF §12). The meaning of "pending", the approved count, and how "performance" is measured are pending (PD-14).
- **Show a dashboard that suits each role**: Employee Dashboard, Tower Dashboard, and consolidated data for Management (FR-DSH-010).
- **Produce reports**: innovation statistics, completion rate, pending activities, performance, and overdue (FR-RPT-001 to 005). Calculation methods are pending (PD-14).
- **Show notification history** and allow filtering (FR-RPT-008, FR-RPT-009). It stays available after completion (FR-RPT-011).
- **Limit every dashboard, report, and history view to the user's permitted scope** (FR-RPT-006, FR-RPT-010).
- **Read only.** This module never changes business data.
- **Report parameters, export formats, report frequency, and refresh rate** are pending (FR-RPT-007, FR-DSH-009; PD-14, PD-26). Whether summary tables are needed is pending (PD-63).

### 10.2 Inputs

| Input | From |
|---|---|
| Dashboard and report requests with filters | Users, through UI-01, UI-02, UI-04 |
| Innovation, assignment, progress, and tower data | MOD-02, MOD-04, MOD-05, MOD-01 (read) |
| Notification and escalation records | MOD-06, MOD-07 (read) |
| User scope | MOD-01 |

### 10.3 Outputs

| Output | To |
|---|---|
| Counts, statistics, completion rates, and lists | Dashboards and reports |
| Overdue report | Authorised users |
| Notification history list | Employee and authorised users |
| Exported reports (if approved) | Authorised users (pending, PD-14) |

### 10.4 Pending Points

Performance measures and report formats (PD-14); refresh frequency (PD-26); history visibility for managers and Tower Leads (FR-RPT-010); screens for Innovation Manager and Project Manager (PD-41).

---

## 11. Audit Log Module

**ID:** MOD-09

| Item | Details |
|---|---|
| Purpose | Keeps a trusted record of who did what and when, for accountability and review. |
| Components | APP-11 Audit Service |
| Requirements | FR-AUD-001 to 004 |
| Main users | Authorised users (not yet defined, PD-31) |
| Status | Audit data Stated (Audit_Logs in PDF §9.1); service Proposed |

### 11.1 Main Responsibilities

- **Record system activity** with the user or system actor, the action, the affected record, and the date and time (FR-AUD-001). Which activities are audited is pending (PD-31).
- **Protect entries from change.** No user can edit or delete an audit entry through the system (FR-AUD-002).
- **Let authorised users search and view the log** (FR-AUD-003). Which roles can view it, and the retention period, are pending (PD-19, PD-31).
- **Receive entries** from the domain events listed in Section 12.3 and from direct calls for actions that do not publish events, such as sign-in and configuration changes (A-87).

The audit log is separate from the history records of other modules (approval history, assignment history, progress updates, notification log, and escalation log). Those hold the business history. The audit log holds the activity record.

### 11.2 Inputs

| Input | From |
|---|---|
| Domain events | MOD-02 to MOD-05, SUP-01, MOD-01 |
| Direct audit calls (sign-in, configuration changes) | MOD-01, MOD-06, MOD-07 |
| Search and view requests | Authorised users |

### 11.3 Outputs

| Output | To |
|---|---|
| Audit entries | Owned data (Audit_Logs) |
| Audit search results | Authorised users (through the Admin Portal, A-89) |

### 11.4 Pending Points

Audit scope (PD-31); viewing roles (PD-31); retention (PD-19).

---

## 12. Communication Between Modules

### 12.1 Communication Principles

| Principle | Description | Source |
|---|---|---|
| Entry through one API | Users reach every module through the API Layer (APP-01). The API Layer checks identity and permission first. No module is called directly from a screen. | `system_architecture.md` §5.1, §5.4 |
| Direct calls for user actions | When a user action needs another module's answer at once (for example, "is this user the Tower Lead of the tower?"), the module calls the other module's defined interface. | A-84 |
| Events for follow-on work | When something important happens (for example, an innovation is assigned), the owning module publishes an event. Other modules react later. The event is saved in the same transaction as the data change, so it is not lost. | A-84; A-71; NFR-REL-002 |
| No direct data access across modules | A module does not write another module's data. MOD-08 has read-only access. | A-85 |
| Shared rules module | All status changes are checked by APP-12 using the allowed changes. | APP-12; PD-05 |
| Background work separated | Scheduler, queue, and workers run apart from the user-facing application. | BR-035; NFR-AVL-003 |

### 12.2 Interaction Matrix

"Calls" means a request answered at once. "Event" means asynchronous publishing. "Reads" means read-only access to the owner's data.

| From \ To | MOD-01 | MOD-02 | MOD-03 | MOD-04 | MOD-05 | MOD-06 | MOD-07 | MOD-08 | MOD-09 | SUP-01 |
|---|---|---|---|---|---|---|---|---|---|---|
| **MOD-01** Employee and Organisation | – | – | – | – | – | Event | – | – | Event, call | – |
| **MOD-02** Innovation Mgmt | Calls | – | – | – | – | – | – | – | Event | – |
| **MOD-03** Approval | Calls | Calls | – | – | – | – | – | – | Event | – |
| **MOD-04** Assignment | Calls | Calls | – | – | – | Event | – | – | Event | Calls |
| **MOD-05** Progress | Calls | Calls | – | Reads | – | Event | Event | – | Event | – |
| **MOD-06** Notification | Reads | Reads | – | Reads | Reads | – | – | – | Call | Reads |
| **MOD-07** Escalation | Reads | Reads | – | Reads | Reads | Calls (shared send parts) | – | – | Call | Reads |
| **MOD-08** Reporting | Reads | Reads | Reads | Reads | Reads | Reads | Reads | – | – | Reads |
| **MOD-09** Audit Log | – | – | – | – | – | – | – | – | – | – |
| **SUP-01** Deadline Mgmt | Calls | Calls | – | Reads | – | Event | Event | – | Event | – |

*The matrix is proposed (A-84) and will be refined in `low_level_design.md`.*

### 12.3 Domain Events Between Modules

*Source: `system_architecture.md` Section 5.5. The event list is unchanged. This table shows it by module.*

| Event | Published By | Reacting Modules | Purpose |
|---|---|---|---|
| InnovationSubmitted | MOD-02 | MOD-09 | Audit the submission |
| InnovationApproved, InnovationRejected, ModificationRequested | MOD-03 | MOD-09 | Audit the decision |
| InnovationAssigned | MOD-04 | MOD-06, MOD-09 | Create planned notifications |
| AssignmentChanged | MOD-04 | MOD-06, MOD-09 | Update reminders (action pending, PD-12) |
| DeadlineSet, DeadlineExtended | SUP-01 | MOD-06, MOD-09 | Recalculate planned notifications (action pending, PD-12) |
| ExtensionRequested, ExtensionDecided | SUP-01 | MOD-06 (check data), MOD-09 | Keep check data current |
| ProgressUpdated | MOD-05 | MOD-06 (check data), MOD-09 | Keep check data current |
| SubmittedForReview | MOD-05 | MOD-09 | Audit; inform the reviewer (pending, PD-28) |
| InnovationCompleted | MOD-05 | MOD-06, MOD-07, MOD-09 | Cancel pending notifications and escalations (RULE-CAN-01) |
| InnovationOverdue | SUP-01 | MOD-07, MOD-09 | Start escalation |
| UserDeactivated | MOD-01 | MOD-06, MOD-09 | Handle open assignments (pending, PD-48) |

### 12.4 Event Flow Diagram

```mermaid
flowchart LR
    M01["MOD-01 Employee and Organisation"]
    M02["MOD-02 Innovation Management"]
    M03["MOD-03 Approval"]
    M04["MOD-04 Assignment"]
    M05["MOD-05 Progress Tracking"]
    S01["SUP-01 Deadline Management"]
    EVT["APP-13 Event Publisher"]
    M06["MOD-06 Notification"]
    M07["MOD-07 Escalation"]
    M09["MOD-09 Audit Log"]

    M01 -->|"UserDeactivated"| EVT
    M02 -->|"InnovationSubmitted"| EVT
    M03 -->|"Approved, Rejected, ModificationRequested"| EVT
    M04 -->|"Assigned, AssignmentChanged"| EVT
    S01 -->|"DeadlineSet, DeadlineExtended, Extension events, Overdue"| EVT
    M05 -->|"ProgressUpdated, SubmittedForReview, Completed"| EVT

    EVT -->|"Assigned, Deadline, Completed, UserDeactivated"| M06
    EVT -->|"Overdue, Completed"| M07
    EVT -->|"All events"| M09
```

---

## 13. High-Level Data Flow

### 13.1 End-to-End Flow

*Source: PDF §4; `system_architecture.md` Section 12 (flows DF-01 to DF-12)*

| Step | Business Activity | Data Moves From to | Data | Flow ID |
|---|---|---|---|---|
| 0 | Login | User to MOD-01 | Credentials, session, role | DF-01 |
| 1 | Submission | Employee to MOD-02 | Innovation details, attachments, Innovation ID | DF-02 |
| 2–3 | Review and decision | Tower Lead to MOD-03 | Decision, approval history | DF-03 |
| 4–5 | Assignment and target date | Tower Lead to MOD-04 and SUP-01, then event to MOD-06 | Assignee, target date, planned notifications | DF-04 |
| 6 | Progress update | Employee to MOD-05 | Progress value, last update date | DF-05 |
| 7 | Automated follow-up | Scheduler to MOD-06 to providers | Due notification, message, outcome | DF-06 |
| 7 | Delivery status | Providers to MOD-06 | Delivery status | DF-07 |
| – | Extension request | Employee to SUP-01, then event to MOD-06 | Request, decision (process pending) | DF-11 |
| 8 | Overdue and escalation | Scheduler to SUP-01 to MOD-07 to providers | Overdue innovation, escalation message, record | DF-08 |
| 9–10 | Completion and final review | Employee and manager to MOD-05, then event to MOD-06 and MOD-07 | Completion, cancelled notifications | DF-09 |
| 11 | Reporting | Users to MOD-08 | Counts, statistics, lists | DF-10 |
| – | Administration | Super Admin to MOD-01 and MOD-06 | Users, towers, rules, settings | DF-12 |

### 13.2 Data Flow Diagram

```mermaid
flowchart TB
    EMP(["Employee"])
    TL(["Tower Lead"])
    MGR(["Manager - role pending"])
    ADM(["Super Admin"])
    MNG(["Management"])

    subgraph MODS["Business Modules"]
        M01["MOD-01 Employee and Organisation"]
        M02["MOD-02 Innovation Management"]
        M03["MOD-03 Approval"]
        M04["MOD-04 Assignment"]
        M05["MOD-05 Progress Tracking"]
        S01["SUP-01 Deadline Management"]
        M06["MOD-06 Notification"]
        M07["MOD-07 Escalation"]
        M08["MOD-08 Dashboard and Reporting"]
        M09["MOD-09 Audit Log"]
    end

    DB[("Relational Database")]
    ATT[("Attachment Storage")]
    PRV["WhatsApp, Email, Voice providers"]

    ADM -->|"users, towers, rules"| M01
    ADM -->|"reminder and escalation rules"| M06
    EMP -->|"1 submission and attachments"| M02
    M02 --> ATT
    TL -->|"2-3 decision"| M03
    M03 -->|"approved innovation"| M04
    TL -->|"4-5 assignee and target date"| M04
    M04 --> S01
    EMP -->|"6 progress update"| M05
    EMP -->|"extension request"| S01
    EMP -->|"9 submit for review"| M05
    MGR -->|"10 verify and complete"| M05

    M04 -->|"assigned event"| M06
    S01 -->|"deadline events"| M06
    M05 -->|"progress, completed events"| M06
    M06 -->|"7 reminders"| PRV
    PRV -->|"delivery status"| M06
    S01 -->|"overdue event"| M07
    M05 -->|"completed event"| M07
    M07 -->|"8 escalation"| PRV
    PRV -->|"messages"| EMP
    PRV -->|"alerts and escalations"| MGR

    M01 --> DB
    M02 --> DB
    M03 --> DB
    M04 --> DB
    M05 --> DB
    S01 --> DB
    M06 --> DB
    M07 --> DB
    M09 --> DB
    M02 -.->|"events"| M09
    M03 -.->|"events"| M09
    M04 -.->|"events"| M09
    M05 -.->|"events"| M09

    DB -->|"read only"| M08
    MNG -->|"11 dashboard and reports"| M08
```

### 13.3 Data Ownership

*Source of table names: PDF §9.1. The ownership is proposed (A-85). Columns, keys, and relationships are defined in `database_design.md`.*

| Data (PDF §9.1 Table) | Owning Module | Read By | Notes |
|---|---|---|---|
| Employees | MOD-01 | All modules | Source of master data pending (PD-64) |
| Towers | MOD-01 | All modules | Tower rules pending (PD-10) |
| Roles | MOD-01 | MOD-01 (access control) | Role list is stated (PDF §3.1) |
| Innovations | MOD-02 | All modules | Status changes only through allowed changes in APP-12 (A-85) |
| Attachments | MOD-02 | MOD-03, MOD-05 | File rules pending (PD-09, PD-61) |
| Approval_History | MOD-03 | MOD-08, MOD-09 | Cannot be changed (FR-APR-009) |
| Innovation_Assignments | MOD-04 | MOD-05, MOD-06, MOD-07, MOD-08 | Keeps assignment history |
| Innovation_Updates | MOD-05 | MOD-06 (last update), MOD-08 | One record per update (FR-PRG-003) |
| Reminder_Rules | MOD-06 | MOD-07 | Whether escalation rules use the same table is a decision for `database_design.md` |
| Notification_Logs | MOD-06 | MOD-08 | Every attempt, skip, and cancellation (FR-NTF-017) |
| Escalation_Logs | MOD-07 | MOD-08 | Every escalation (FR-ESC-005) |
| Audit_Logs | MOD-09 | MOD-09 | Append-only (FR-AUD-002) |
| *Not in the PDF table list:* target dates and extension requests | SUP-01 | MOD-06, MOD-07, MOD-08 | Table design to be decided |
| *Not in the PDF table list:* planned notifications and retry attempts | MOD-06 | MOD-07 | Table design to be decided |
| *Not in the PDF table list:* domain events | SUP-02 (APP-13) | MOD-06, MOD-07, MOD-09 | Stored with the data change (A-71) |

### 13.4 Data Protection in the Flows

- Messages carry the **minimum data** needed (NFR-PRV; `system_architecture.md` §8.2).
- Contact details are read only by the Recipient and Template Resolver when a message is prepared.
- Provider credentials are kept in the configuration and secrets store (DAT-03), never in business data.
- Data sent to an AI provider is **not** part of the baseline. If PD-58 approves an AI feature, PDF §21 Rule 8 applies.

---

## 14. Mermaid Component Diagram

This diagram shows the modules, supporting services, and the components inside them. Dashed borders mark pending components.

```mermaid
flowchart TB
    subgraph PRES["Presentation Layer"]
        UI6["UI-06 Shared UI Shell - login and navigation"]
        UI1["UI-01 Employee Portal"]
        UI2["UI-02 Tower Lead Portal"]
        UI3["UI-03 Admin Portal"]
        UI4["UI-04 Management Dashboard"]
        UI5["UI-05 Monitoring Views - pending"]
    end

    subgraph PLAT["Platform Services SUP-02"]
        API["APP-01 API Layer"]
        RULES["APP-12 Workflow and Rules"]
        EVT["APP-13 Event Publisher"]
    end

    subgraph APPL["Application Layer - Business Modules"]
        subgraph M1["MOD-01 Employee and Organisation"]
            AUTH["APP-02 Authentication Service"]
            ACL["APP-03 Access Control"]
            ADMS["APP-04 Administration Service"]
        end
        M2["MOD-02 Innovation Management - APP-05"]
        M3["MOD-03 Approval - APP-06"]
        M4["MOD-04 Assignment - APP-07"]
        M5["MOD-05 Progress Tracking - APP-09"]
        S1["SUP-01 Deadline Management - APP-08"]
        M8["MOD-08 Dashboard and Reporting - APP-10"]
        M9["MOD-09 Audit Log - APP-11"]
    end

    subgraph NOTI["MOD-06 Notification and MOD-07 Escalation - Notification Engine"]
        NE1["NE-01 Schedule Planner and Cancellation Handler"]
        NE2["NE-02 Reminder and Escalation Rule Manager"]
        NE3["NE-03 Pre-Send Checker"]
        NE4["NE-04 Recipient and Template Resolver"]
        NE8["NE-08 Retry Manager"]
        NE9["NE-09 Escalation Manager"]
        NEA["NE-05 to NE-07 WhatsApp, Email, Voice Adapters"]
        NE10["NE-10 Notification Logger"]
        CB["APP-14 Provider Callback Endpoint"]
    end

    subgraph BG["Background Processing"]
        SCH["BG-01 Scheduler"]
        Q["BG-02 Task Queue"]
        WRK["BG-03 Background Workers"]
    end

    subgraph DATA["Data Layer"]
        DB[("DAT-01 Relational Database")]
        ATT[("DAT-02 Attachment Storage")]
        CFG[("DAT-03 Configuration and Secrets")]
    end

    subgraph EXT["External Integration Layer"]
        WA["EXT-01 WhatsApp Business API"]
        EM["EXT-02 Email Service"]
        VO["EXT-03 Telephony and Voice API"]
        IDP["EXT-05 Identity Provider - optional"]
        EDS["EXT-06 Employee Data Source - optional"]
    end

    UI1 --> UI6
    UI2 --> UI6
    UI3 --> UI6
    UI4 --> UI6
    UI5 -.-> UI6
    UI6 --> API

    API --> AUTH
    API --> ACL
    API --> ADMS
    API --> M2
    API --> M3
    API --> M4
    API --> M5
    API --> S1
    API --> M8

    M2 --> RULES
    M3 --> RULES
    M4 --> RULES
    M5 --> RULES
    S1 --> RULES

    M2 --> DB
    M2 --> ATT
    M3 --> DB
    M4 --> DB
    M5 --> DB
    S1 --> DB
    ADMS --> DB
    AUTH --> DB
    M8 -->|"read only"| DB
    M9 --> DB

    M2 --> EVT
    M3 --> EVT
    M4 --> EVT
    M5 --> EVT
    S1 --> EVT
    ADMS --> EVT
    EVT --> M9
    EVT --> NE1
    EVT --> NE9

    SCH --> Q
    Q --> WRK
    WRK --> NE3
    NE1 --> NE2
    NE1 --> DB
    NE3 --> NE4
    NE4 --> NEA
    NE9 --> NE3
    NEA --> NE8
    NEA --> NE10
    NE8 --> Q
    NE10 --> DB
    SCH --> S1

    NEA --> WA
    NEA --> EM
    NEA --> VO
    WA --> CB
    EM --> CB
    VO --> CB
    CB --> NE10

    NE4 -->|"contact details"| ADMS
    AUTH -.-> IDP
    ADMS -.-> EDS
    WRK --> CFG
    NEA --> CFG

    classDef pending stroke-dasharray: 5 5
    class UI5,IDP,EDS pending
```

### 14.1 How to Read the Diagram

| Area | Meaning |
|---|---|
| Presentation Layer | Users reach every portal through the shared shell and the API Layer. The Monitoring Views for Innovation Manager and Project Manager are pending (PD-41). |
| Platform Services | The API Layer checks access first. APP-12 applies the rules. APP-13 passes events on. |
| Business Modules | Each module has a clear owner and does one job. MOD-08 only reads. |
| Notification Engine | MOD-06 and MOD-07 share the pre-send check, adapters, and logger. The Escalation Manager (NE-09) reacts to overdue events. |
| Background Processing | The Scheduler, queue, and workers run apart from the user-facing application. |
| Data Layer | One database and file storage. Products are not decided (PD-59, PD-61). |
| External Integration | Provider adapters isolate the system from provider changes. Optional items are dashed. |

---

## 15. Assumptions

These are proposals in this document. Each needs confirmation, change, or removal. Numbering continues from `system_architecture.md` (A-80).

| ID | Assumption | Related |
|---|---|---|
| A-81 | The components of `system_architecture.md` are grouped into nine business modules (MOD-01 to MOD-09) and supporting services (SUP-01 to SUP-04). The grouping is for design and documentation. It does not mean nine separately deployed services. | PD-57, PD-65 |
| A-82 | Users, roles, employee-tower links, Tower Leads, towers, and contact details are treated as one module, "Employee and Organisation" (MOD-01), because they are reference data used by every other module. | PDF §8.2 (Employee Database, Tower Database), PDF §9.1 |
| A-83 | Deadline Management (APP-08) is a supporting service shared by Assignment, Progress Tracking, Notification, and Escalation. The PDF does not name a deadline module. | PD-66 |
| A-84 | Modules use direct calls for answers needed at once and domain events for follow-on work. The interaction matrix in Section 12.2 is indicative. | A-71 |
| A-85 | Each data type has one owning module that writes it. Reporting reads only. Status changes on the innovation record are made through allowed changes defined in APP-12 and applied by the module that handles the action. The exact mechanism is decided in `low_level_design.md`. | NFR-MNT-001 |
| A-86 | Escalation is a logical module. It is realised by the Escalation Manager (NE-09) and overdue detection in APP-08, and it reuses the pre-send check, channel adapters, and logger of the Notification Engine. | `system_architecture.md` §3.3 |
| A-87 | The Audit Service receives entries from domain events and from direct calls for actions that publish no event, such as sign-in and configuration changes. The full list of audited actions is pending. | PD-31 |
| A-88 | Status names (Submitted, Modification Requested, Rejected, Approved, Assigned, In Progress, Submitted for Review, Completed, Overdue) are the indicative names of `functional_requirements.md`. They are not final. | PD-05 |
| A-89 | Audit log viewing and the notification configuration are placed in the Admin Portal. Screens for the Innovation Manager and Project Manager remain undefined. | PD-31, PD-41 |

---

## 16. Pending Decisions and Open Questions

### 16.1 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-65 | Is the grouping into nine business modules (MOD-01 to MOD-09) accepted as the structure for `low_level_design.md`? | Decides how the low-level design is organised (A-81). | `low_level_design.md` | Open |
| PD-66 | Should Deadline Management, with extension requests, remain a supporting service, or be part of the Assignment or Progress module, or a module of its own? | The PDF does not define it. It also depends on the extension process (PD-11). | `low_level_design.md` | Open |
| PD-67 | Can an employee view or correct their own contact details and consent, or only the Super Admin? | Affects MOD-01 screens and the quality of contact data (extends PD-16, PD-64). | `screen_design.md` | Open |
| PD-68 | When an innovation is returned for modification and resubmitted, does it keep the same Innovation ID and is each version kept? | Affects MOD-02, MOD-03, and conflict prevention in FR-APR-010 (extends PD-07). | `database_design.md` | Open |

### 16.2 Earlier Decisions That Affect This Design

| ID | Topic | Affects |
|---|---|---|
| PD-03 | Closed: backend is ASP.NET Core Web API using C#. | Stack recorded in `technology_stack.md`; no longer an open decision. |
| PD-05 | Fields, statuses, and values | MOD-02, MOD-05, MOD-08 |
| PD-06 | Manager role mapping | MOD-03, MOD-04, MOD-05, MOD-07 |
| PD-07, PD-08 | After rejection and after unsatisfactory final review | MOD-03, MOD-05 |
| PD-09, PD-61 | Attachment rules and storage | MOD-02 |
| PD-11 | Extension process | SUP-01, MOD-06, MOD-07 |
| PD-12 | Action for each pre-send check | MOD-06, MOD-07 |
| PD-13 | Retry rules | MOD-06 |
| PD-14 | Performance measures and reports | MOD-08 |
| PD-15, PD-16 | Providers, consent, and contact hours | MOD-06, MOD-01 |
| PD-17 | Team assignments | MOD-04, MOD-05, MOD-06 |
| PD-19, PD-31 | Retention and audit scope | MOD-09, MOD-06 |
| PD-25, PD-27, PD-29, PD-39 | Overdue, escalation levels, rule scope, missed notifications | SUP-01, MOD-06, MOD-07 |
| PD-26, PD-63 | Refresh rate and summary tables | MOD-08 |
| PD-28 | Notification content and events | MOD-06 |
| PD-41 | Screens for Innovation Manager and Project Manager | MOD-05, MOD-08 |
| PD-57, PD-60 | Architecture style and queue product | Module deployment, MOD-06 |
| PD-58 | In-application AI feature | SUP-04 (not in baseline) |
| PD-64 | Source of employee data | MOD-01 |

---

## Appendix A: Traceability

### A.1 Requested Sections to Modules

| Section in This Document | Module | Functional Requirements | Architecture Components |
|---|---|---|---|
| 3. Employee Module | MOD-01 | FR-AUTH, FR-TWR | APP-02, APP-03, APP-04 |
| 4. Innovation Management Module | MOD-02 | FR-SUB | APP-05, DAT-02 |
| 5. Approval Module | MOD-03 | FR-APR | APP-06 |
| 6. Assignment Module | MOD-04 | FR-ASN, FR-DLN-001 | APP-07 |
| 7. Progress Tracking Module | MOD-05 | FR-PRG | APP-09 |
| 8. Notification Module | MOD-06 | FR-NTF | NE-01 to NE-08, NE-10, APP-14, BG-01 to BG-03 |
| 9. Escalation Module | MOD-07 | FR-ESC | NE-09, APP-08 |
| 10. Dashboard and Reporting Module | MOD-08 | FR-DSH, FR-RPT | APP-10 |
| 11. Audit Log Module | MOD-09 | FR-AUD | APP-11 |
| 2.2 Supporting Services | SUP-01 to SUP-04 | FR-DLN | APP-01, APP-08, APP-12, APP-13, APP-15 |

### A.2 Match with the Project PDF

| PDF Reference | Content | Where Covered |
|---|---|---|
| §4 Steps 1 to 11 | Business workflow | Section 1.2, Section 13.1 |
| §5.1 to §5.4 | Follow-up engine, channels, checks, concepts | Sections 8 and 9 |
| §8.2 Layer 1 | Presentation layer portals | Section 14 |
| §8.2 Layer 2 | Application services | Sections 3 to 11 |
| §8.2 Layer 3 | Data layer | Section 13.3 |
| §8.2 Layer 4 | External integration layer | Sections 8 and 14 |
| §9.1 | Proposed database tables | Section 13.3 |
| §12 | Screens by role | Sections 3 to 10 |

---

## Appendix B: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The modules match PDF §4, §5, and §8.2 and the earlier documents.
- [ ] Each **Proposed** element (A-81 to A-89) is confirmed, changed, or removed.
- [ ] Each new **Pending** decision (PD-65 to PD-68) has an owner and a plan.
- [ ] No business rule has been invented. Open rules are shown as Pending.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md` | Stage 1 | Drafts (approval pending) |
| `system_architecture.md` | Stage 2 | Draft v0.1 for review |
| `high_level_design.md` (this document) | Stage 2 | Draft v0.1 for review |
| `low_level_design.md` | Stage 2 | Not started |
| `technology_stack.md` | Stage 2 | Not started (waits for instructor confirmation of the backend) |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
