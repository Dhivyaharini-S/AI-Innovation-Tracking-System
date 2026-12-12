# User Roles and Permissions

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `user_roles_and_permissions.md`
**Location in repository:** `docs/01_Requirements/user_roles_and_permissions.md`
**Stage:** Stage 1 – Requirement Analysis
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§3, §4, §5, §12)
**Parent documents:** `business_requirements.md` (v0.3), `functional_requirements.md` (v0.1), `non_functional_requirements.md` (v0.1)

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
- [1. Role Overview](#1-role-overview)
- [2. General Access Rules](#2-general-access-rules)
- [3. Access Scopes](#3-access-scopes)
- [4. Role Descriptions](#4-role-descriptions)
- [5. Role-Permission Matrix](#5-role-permission-matrix)
- [6. Portals and Screens by Role](#6-portals-and-screens-by-role)
- [7. Special Cases](#7-special-cases)
- [8. Assumptions](#8-assumptions)
- [9. Pending Decisions and Open Questions](#9-pending-decisions-and-open-questions)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Permission Count Summary](#appendix-b-permission-count-summary)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

This document defines **who can do what** in the system. For each of the six roles in PDF §3.1 it explains the responsibilities, the accessible modules, the allowed actions, and the restricted actions. It also gives a role-permission matrix. The matrix is the base for `business_rules.md`, the API authorisation design, and the role-based access tests.

This document does **not** select a technology for authentication or authorisation. The backend technology is confirmed as ASP.NET Core Web API using C#. It contains no source code.

### What the PDF Provides

The PDF gives:

- The six roles and one line of responsibility for each (§3.1).
- A rule that each user must have access only to the functions permitted by the role, with five examples (§3.2).
- The workflow steps and who is named in each step (§4).
- The screens of the Employee Portal, Tower Lead Portal, Admin Portal, and Management Dashboard (§12).

The PDF does **not** give a full permission list. For this reason, many permissions below are **derived** or **pending**. This document does not grant a role any action that the PDF does not support, unless it is clearly marked as derived.

### Matrix Legend

| Symbol | Meaning |
|---|---|
| ✔ | **Allowed.** The action is allowed for the role, for all data in the system, and is supported by the PDF. |
| ◐ *scope* | **Allowed within a scope.** The action is allowed only for the scope shown (for example, own tower, own, assigned). See [Section 3](#3-access-scopes). Supported by the PDF. |
| ✔† or ◐† | **Derived.** Needed to deliver a stated requirement, but not worded this way in the PDF. Please confirm. |
| ? *PD-xx* | **Pending.** The PDF is unclear or names the actor only as "manager". A decision is needed. Until it is decided, the action is **not allowed**. |
| ✖ | **Not allowed.** The PDF does not grant the action to this role. It is denied by default (GAR-01). |

### Identifiers Used from Other Documents

| Identifier | Defined In | Meaning |
|---|---|---|
| BR-xxx | `business_requirements.md` | Business requirement |
| FR-xxx-nnn | `functional_requirements.md` | Functional requirement |
| NFR-xxx-nnn | `non_functional_requirements.md` | Non-functional requirement |
| A-01 to A-30, PD-01 to PD-40 | Earlier documents | Existing assumptions and pending decisions |
| A-31 onward, PD-41 onward | This document | New assumptions and pending decisions |
| PRM-xxx-nn | This document | Permission ID (module code and number, for example PRM-APR-03) |

---

## 1. Role Overview

*Source: PDF §3.1, §3.2, §12*

| Role | Responsibility in the PDF (§3.1) | Access Statement in the PDF (§3.2) | Portal or Dashboard in the PDF (§12) | Data Scope |
|---|---|---|---|---|
| Super Admin | Manages the complete application | Can configure the complete system | Admin Portal | System configuration |
| Innovation Manager | Monitors all innovation activities | Can monitor all towers | Not listed (PD-41) | All towers |
| Tower Lead | Reviews and approves innovations within a tower | Can review submissions from their respective towers | Tower Lead Portal | Own tower |
| Employee | Submits innovation ideas and updates progress | Can submit and view their permitted innovation records | Employee Portal | Own records |
| Project Manager | Monitors assigned innovations and deadlines | Not stated | Not listed (PD-41) | Assigned innovations |
| Management | Views overall innovation performance | Can access consolidated reports and dashboards | Management Dashboard | Consolidated data |

**The System** (Automated Follow-up Engine) is not a user role. It acts in the background to monitor deadlines, send notifications, and escalate (PDF §5). It does not log in, and it is not part of the role matrix.

---

## 2. General Access Rules

| ID | Rule | Source | Type |
|---|---|---|---|
| GAR-01 | **Deny by default.** A user can use only the functions that are permitted for the user's assigned role. An action that is not granted to a role is not allowed. | PDF §3.2; BR-030; NFR-SEC-003 | Stated |
| GAR-02 | The system checks the role on **every request**, not only on screens. Hiding a menu item is not enough. | FR-AUTH-003; NFR-SEC-002 | Derived |
| GAR-03 | A Tower Lead's access is limited to the Tower Lead's **own tower**. | PDF §3.2; FR-AUTH-004 | Stated |
| GAR-04 | An Employee's access is limited to the Employee's **permitted records**. | PDF §3.2; FR-AUTH-005 | Stated |
| GAR-05 | An Innovation Manager can monitor **all towers**. | PDF §3.2; FR-AUTH-006 | Stated |
| GAR-06 | Management uses **consolidated** reports and dashboards. | PDF §3.2; FR-AUTH-008 | Stated |
| GAR-07 | Only a Super Admin can create, change, or deactivate users and change roles. A user cannot change their own role. | PDF §3.1, §12; FR-AUTH-009 | Derived |
| GAR-08 | A deactivated user cannot log in or receive access. | FR-AUTH-009 | Derived |
| GAR-09 | Changes to users, roles, and permissions are recorded in the audit log. | FR-AUD-001; NFR-SEC-013 | Derived |
| GAR-10 | No role can edit or delete audit entries. | FR-AUD-002; NFR-AUD-003 | Derived |
| GAR-11 | The role that performs an action is recorded with the action (for example, in approval history and assignment records). | FR-APR-009, FR-ASN-004 | Derived |

---

## 3. Access Scopes

A scope limits the records a role can use for an action.

| Scope | Meaning | Applies To |
|---|---|---|
| *(no scope shown)* | All towers and all records. | Innovation Manager; Super Admin configuration; Management dashboards |
| own tower | Innovations that belong to the user's own tower. | Tower Lead |
| own | Innovations the user submitted or is assigned to. | Employee |
| assigned | For an Employee: innovations assigned to the user. For a Project Manager: innovations linked to the Project Manager. How the link is created is pending (PD-46, A-33). | Employee; Project Manager |

---

## 4. Role Descriptions

Each description shows the responsibilities, the portal and screens, the accessible modules, the allowed actions, the actions pending a decision, and the restricted actions. The lists are produced from the role-permission matrix in [Section 5](#5-role-permission-matrix), so the two always agree.

### 4.1. Super Admin

**Responsibilities**

- Manage the complete application (PDF §3.1).
- Configure the complete system (PDF §3.2).
- Manage users and their roles, and link users to towers (PDF §12: User Management).
- Manage towers (PDF §12: Tower Management).
- Configure reminder rules, escalation rules, notification settings, and system settings (PDF §5.2, §12).
- Maintain the configuration that the Automated Follow-up Engine uses (PDF §5.2).

**Portal and screens:** Admin Portal: User Management, Tower Management, Reminder Configuration, Notification Configuration, System Settings (PDF §12).

**Accessible modules**

| Module | Access | Scope | Allowed permissions | Pending permissions |
|---|---|---|---|---|
| User Authentication and Access | Yes | Not scoped | PRM-AUTH-01, PRM-AUTH-02, PRM-AUTH-03 | — |
| Innovation Submission | Pending decision | — | — | PRM-SUB-05 |
| Tower Management | Yes (some actions pending) | Not scoped | PRM-TWR-01, PRM-TWR-02 | PRM-TWR-03 |
| Approval and Rejection | Pending decision | — | — | PRM-APR-07 |
| Innovation Assignment | No | — | — | — |
| Deadline Management | Pending decision | — | — | PRM-DLN-04 |
| Progress Tracking | Pending decision | — | — | PRM-PRG-04 |
| Automated Notifications | Yes (some actions pending) | Not scoped | PRM-NTF-01, PRM-NTF-02 | PRM-NTF-06 |
| Overdue Escalation | Yes (some actions pending) | Not scoped | PRM-ESC-01 | PRM-ESC-03 |
| Management Dashboard | Pending decision | — | — | PRM-DSH-03, PRM-DSH-04, PRM-DSH-05 |
| Reports and Notification History | Pending decision | — | — | PRM-RPT-01, PRM-RPT-02, PRM-RPT-03 |
| Audit Logging and System Configuration | Yes (some actions pending) | Not scoped | PRM-AUD-03 | PRM-AUD-01 |

**Allowed actions (stated in the PDF)**

- PRM-AUTH-02 – Create, change, and deactivate users and assign roles. Basis: PDF §3.1, §12 (User Management).
- PRM-TWR-02 – Add, change, or deactivate towers. Basis: PDF §12 (Tower Management).
- PRM-NTF-01 – Configure reminder rules. Basis: PDF §5.2, §12 (Reminder Configuration).
- PRM-NTF-02 – Configure notification channel settings and message templates. Basis: PDF §12 (Notification Configuration).
- PRM-ESC-01 – Configure escalation rules. Basis: PDF §5.2; BR-026.
- PRM-AUD-03 – Configure system settings. Basis: PDF §3.2, §12 (System Settings).

**Allowed actions (derived; please confirm)**

- PRM-AUTH-01 – Log in to the system.
- PRM-AUTH-03 – Link employees to towers and set the Tower Lead of a tower.
- PRM-TWR-01 – View the tower list.

**Actions pending a decision**

- PRM-SUB-05 – View innovation records (details, attachments, status, assignee, target date) (PD-43).
- PRM-TWR-03 – View and filter innovations across all towers (PD-43).
- PRM-APR-07 – View the approval history of an innovation (PD-30).
- PRM-DLN-04 – View overdue innovations (PD-43).
- PRM-PRG-04 – Monitor progress, status, and progress history (PD-43).
- PRM-NTF-06 – View the notification history of other users (PD-30).
- PRM-ESC-03 – View escalation history (PD-30).
- PRM-DSH-03 – View the Management Dashboard totals (total, approved, completed, pending, overdue) (PD-45).
- PRM-DSH-04 – View tower-wise performance (PD-45).
- PRM-DSH-05 – View employee-wise performance (PD-45).
- PRM-RPT-01 – View statistics, completion-rate, pending-activities, and performance reports (PD-45).
- PRM-RPT-02 – View overdue reports (PD-45).
- PRM-RPT-03 – Export reports (PD-14).
- PRM-AUD-01 – View audit logs (PD-30).

**Restricted actions** (not granted to this role in the PDF; denied by default, see GAR-01)

| Module | Restricted actions |
|---|---|
| Innovation Submission | PRM-SUB-01 Submit an innovation idea; PRM-SUB-02 Attach documents to own submission; PRM-SUB-03 Change and resubmit after a modification request; PRM-SUB-04 Edit or withdraw a submission at other times |
| Approval and Rejection | PRM-APR-01 View the Pending Approvals list; PRM-APR-02 Open and review a submission; PRM-APR-03 Approve a submission; PRM-APR-04 Reject a submission; PRM-APR-05 Request modification of a submission; PRM-APR-06 Enter a comment or reason with a decision |
| Innovation Assignment | PRM-ASN-01 Assign an approved innovation to an employee or team; PRM-ASN-02 Change an existing assignment |
| Deadline Management | PRM-DLN-01 Set the target completion date; PRM-DLN-02 Request a deadline extension; PRM-DLN-03 Decide on an extension request or extend a deadline |
| Progress Tracking | PRM-PRG-01 Update progress on an assigned innovation; PRM-PRG-02 Submit the completed innovation for review; PRM-PRG-03 Verify the implementation and mark the innovation Completed |
| Automated Notifications | PRM-NTF-03 Receive reminders as the assignee; PRM-NTF-04 Receive manager alerts (for example, the deadline notification); PRM-NTF-05 View own notification history |
| Overdue Escalation | PRM-ESC-02 Receive overdue escalation |
| Management Dashboard | PRM-DSH-01 View the Employee Dashboard; PRM-DSH-02 View the Tower Dashboard |
| Audit Logging and System Configuration | PRM-AUD-02 Edit or delete audit entries |

**Notes**

- The PDF describes the Super Admin as a configuration and management role. It does not say whether the Super Admin can also view or change innovation business data. This is pending (PD-43), so those rows show a question mark.
- The Super Admin cannot approve, assign, or complete innovations in the PDF. Those actions belong to the business roles.
- No role, including Super Admin, can edit or delete audit entries (NFR-AUD-003).

### 4.2. Innovation Manager

**Responsibilities**

- Monitor all innovation activities (PDF §3.1).
- Monitor all towers (PDF §3.2).
- Follow up on delayed and overdue innovations across towers (derived from PDF §3.1 and §1.2 objective 8).

**Portal and screens:** The PDF does not list a portal or screens for the Innovation Manager. This is pending (PD-41).

**Accessible modules**

| Module | Access | Scope | Allowed permissions | Pending permissions |
|---|---|---|---|---|
| User Authentication and Access | Yes | Not scoped | PRM-AUTH-01 | — |
| Innovation Submission | Yes | Not scoped | PRM-SUB-05 | — |
| Tower Management | Yes | Not scoped | PRM-TWR-01, PRM-TWR-03 | — |
| Approval and Rejection | Pending decision | — | — | PRM-APR-01, PRM-APR-02, PRM-APR-03, PRM-APR-04, PRM-APR-05, PRM-APR-07 |
| Innovation Assignment | Pending decision | — | — | PRM-ASN-01, PRM-ASN-02 |
| Deadline Management | Yes (some actions pending) | Not scoped | PRM-DLN-04 | PRM-DLN-01, PRM-DLN-03 |
| Progress Tracking | Yes (some actions pending) | Not scoped | PRM-PRG-04 | PRM-PRG-03 |
| Automated Notifications | Pending decision | — | — | PRM-NTF-04, PRM-NTF-05, PRM-NTF-06 |
| Overdue Escalation | Pending decision | — | — | PRM-ESC-02, PRM-ESC-03 |
| Management Dashboard | Pending decision | — | — | PRM-DSH-02, PRM-DSH-03, PRM-DSH-04, PRM-DSH-05 |
| Reports and Notification History | Yes (some actions pending) | Not scoped | PRM-RPT-02 | PRM-RPT-01, PRM-RPT-03 |
| Audit Logging and System Configuration | No | — | — | — |

**Allowed actions (stated in the PDF)**

- PRM-SUB-05 – View innovation records (details, attachments, status, assignee, target date). Basis: PDF §3.2: Employee views permitted records; Tower Lead own tower; Innovation Manager all towers.
- PRM-TWR-03 – View and filter innovations across all towers. Basis: PDF §3.2: Innovation Manager monitors all towers.
- PRM-PRG-04 – Monitor progress, status, and progress history. Basis: PDF §3.1 (Innovation Manager, Project Manager), §12 (Team Progress).

**Allowed actions (derived; please confirm)**

- PRM-AUTH-01 – Log in to the system.
- PRM-TWR-01 – View the tower list.
- PRM-DLN-04 – View overdue innovations.
- PRM-RPT-02 – View overdue reports.

**Actions pending a decision**

- PRM-APR-01 – View the Pending Approvals list (PD-06).
- PRM-APR-02 – Open and review a submission (PD-06).
- PRM-APR-03 – Approve a submission (PD-06).
- PRM-APR-04 – Reject a submission (PD-06).
- PRM-APR-05 – Request modification of a submission (PD-06).
- PRM-APR-07 – View the approval history of an innovation (PD-30).
- PRM-ASN-01 – Assign an approved innovation to an employee or team (PD-06).
- PRM-ASN-02 – Change an existing assignment (PD-06).
- PRM-DLN-01 – Set the target completion date (PD-06).
- PRM-DLN-03 – Decide on an extension request or extend a deadline (PD-11).
- PRM-PRG-03 – Verify the implementation and mark the innovation Completed (PD-06).
- PRM-NTF-04 – Receive manager alerts (for example, the deadline notification) (PD-06).
- PRM-NTF-05 – View own notification history (PD-30).
- PRM-NTF-06 – View the notification history of other users (PD-30).
- PRM-ESC-02 – Receive overdue escalation (PD-06).
- PRM-ESC-03 – View escalation history (PD-30).
- PRM-DSH-02 – View the Tower Dashboard (PD-45).
- PRM-DSH-03 – View the Management Dashboard totals (total, approved, completed, pending, overdue) (PD-45).
- PRM-DSH-04 – View tower-wise performance (PD-45).
- PRM-DSH-05 – View employee-wise performance (PD-45).
- PRM-RPT-01 – View statistics, completion-rate, pending-activities, and performance reports (PD-45).
- PRM-RPT-03 – Export reports (PD-14).

**Restricted actions** (not granted to this role in the PDF; denied by default, see GAR-01)

| Module | Restricted actions |
|---|---|
| User Authentication and Access | PRM-AUTH-02 Create, change, and deactivate users and assign roles; PRM-AUTH-03 Link employees to towers and set the Tower Lead of a tower |
| Innovation Submission | PRM-SUB-01 Submit an innovation idea; PRM-SUB-02 Attach documents to own submission; PRM-SUB-03 Change and resubmit after a modification request; PRM-SUB-04 Edit or withdraw a submission at other times |
| Tower Management | PRM-TWR-02 Add, change, or deactivate towers |
| Approval and Rejection | PRM-APR-06 Enter a comment or reason with a decision |
| Deadline Management | PRM-DLN-02 Request a deadline extension |
| Progress Tracking | PRM-PRG-01 Update progress on an assigned innovation; PRM-PRG-02 Submit the completed innovation for review |
| Automated Notifications | PRM-NTF-01 Configure reminder rules; PRM-NTF-02 Configure notification channel settings and message templates; PRM-NTF-03 Receive reminders as the assignee |
| Overdue Escalation | PRM-ESC-01 Configure escalation rules |
| Management Dashboard | PRM-DSH-01 View the Employee Dashboard |
| Audit Logging and System Configuration | PRM-AUD-01 View audit logs; PRM-AUD-02 Edit or delete audit entries; PRM-AUD-03 Configure system settings |

**Notes**

- The PDF describes the Innovation Manager as a monitoring role with access to all towers. It does not explicitly grant approval, assignment, deadline, or final-review actions. These are shown as pending because the PDF uses the word "manager" in those steps without naming a role (PD-06).
- Access to dashboards and reports is not defined for this role (PD-45).

### 4.3. Tower Lead

**Responsibilities**

- Review and approve innovations within a tower (PDF §3.1).
- Review submissions from their own tower and approve, reject, or request modification (PDF §3.2, §4 Steps 2–3).
- Assign approved innovations to an employee or team (PDF §12: Assign Innovation; assumption A-09).
- Follow the progress of the tower's innovations (PDF §12: Team Progress).

**Portal and screens:** Tower Lead Portal: Tower Dashboard, Pending Approvals, Innovation Review, Assign Innovation, Team Progress (PDF §12).

**Accessible modules**

| Module | Access | Scope | Allowed permissions | Pending permissions |
|---|---|---|---|---|
| User Authentication and Access | Yes | Not scoped | PRM-AUTH-01 | — |
| Innovation Submission | Yes | own tower | PRM-SUB-05 | — |
| Tower Management | Yes | Not scoped | PRM-TWR-01 | — |
| Approval and Rejection | Yes (some actions pending) | own tower | PRM-APR-01, PRM-APR-02, PRM-APR-03, PRM-APR-04, PRM-APR-05, PRM-APR-07 | PRM-APR-06 |
| Innovation Assignment | Yes (some actions pending) | own tower | PRM-ASN-01 | PRM-ASN-02 |
| Deadline Management | Yes (some actions pending) | own tower | PRM-DLN-04 | PRM-DLN-01, PRM-DLN-03 |
| Progress Tracking | Yes (some actions pending) | own tower | PRM-PRG-04 | PRM-PRG-03 |
| Automated Notifications | Pending decision | — | — | PRM-NTF-04, PRM-NTF-05, PRM-NTF-06 |
| Overdue Escalation | Pending decision | — | — | PRM-ESC-02, PRM-ESC-03 |
| Management Dashboard | Yes (some actions pending) | own tower | PRM-DSH-02 | PRM-DSH-03, PRM-DSH-04, PRM-DSH-05 |
| Reports and Notification History | Pending decision | — | — | PRM-RPT-01, PRM-RPT-02, PRM-RPT-03 |
| Audit Logging and System Configuration | No | — | — | — |

**Allowed actions (stated in the PDF)**

- PRM-SUB-05 – View innovation records (details, attachments, status, assignee, target date) (scope: own tower). Basis: PDF §3.2: Employee views permitted records; Tower Lead own tower; Innovation Manager all towers.
- PRM-APR-01 – View the Pending Approvals list (scope: own tower). Basis: PDF §4 Step 2, §12 (Pending Approvals).
- PRM-APR-02 – Open and review a submission (scope: own tower). Basis: PDF §4 Step 2, §12 (Innovation Review).
- PRM-APR-03 – Approve a submission (scope: own tower). Basis: PDF §4 Step 3.
- PRM-APR-04 – Reject a submission (scope: own tower). Basis: PDF §4 Step 3.
- PRM-APR-05 – Request modification of a submission (scope: own tower). Basis: PDF §4 Step 3.
- PRM-ASN-01 – Assign an approved innovation to an employee or team (scope: own tower). Basis: PDF §4 Step 4, §12 (Assign Innovation in the Tower Lead Portal); A-09.
- PRM-PRG-04 – Monitor progress, status, and progress history (scope: own tower). Basis: PDF §3.1 (Innovation Manager, Project Manager), §12 (Team Progress).
- PRM-DSH-02 – View the Tower Dashboard (scope: own tower). Basis: PDF §12 (Tower Lead Portal).

**Allowed actions (derived; please confirm)**

- PRM-AUTH-01 – Log in to the system.
- PRM-TWR-01 – View the tower list.
- PRM-APR-07 – View the approval history of an innovation (scope: own tower).
- PRM-DLN-04 – View overdue innovations (scope: own tower).

**Actions pending a decision**

- PRM-APR-06 – Enter a comment or reason with a decision (PD-21).
- PRM-ASN-02 – Change an existing assignment (PD-06).
- PRM-DLN-01 – Set the target completion date (PD-06).
- PRM-DLN-03 – Decide on an extension request or extend a deadline (PD-11).
- PRM-PRG-03 – Verify the implementation and mark the innovation Completed (PD-06).
- PRM-NTF-04 – Receive manager alerts (for example, the deadline notification) (PD-06).
- PRM-NTF-05 – View own notification history (PD-30).
- PRM-NTF-06 – View the notification history of other users (PD-30).
- PRM-ESC-02 – Receive overdue escalation (PD-06).
- PRM-ESC-03 – View escalation history (PD-30).
- PRM-DSH-03 – View the Management Dashboard totals (total, approved, completed, pending, overdue) (PD-45).
- PRM-DSH-04 – View tower-wise performance (PD-45).
- PRM-DSH-05 – View employee-wise performance (PD-45).
- PRM-RPT-01 – View statistics, completion-rate, pending-activities, and performance reports (PD-45).
- PRM-RPT-02 – View overdue reports (PD-45).
- PRM-RPT-03 – Export reports (PD-14).

**Restricted actions** (not granted to this role in the PDF; denied by default, see GAR-01)

| Module | Restricted actions |
|---|---|
| User Authentication and Access | PRM-AUTH-02 Create, change, and deactivate users and assign roles; PRM-AUTH-03 Link employees to towers and set the Tower Lead of a tower |
| Innovation Submission | PRM-SUB-01 Submit an innovation idea; PRM-SUB-02 Attach documents to own submission; PRM-SUB-03 Change and resubmit after a modification request; PRM-SUB-04 Edit or withdraw a submission at other times |
| Tower Management | PRM-TWR-02 Add, change, or deactivate towers; PRM-TWR-03 View and filter innovations across all towers |
| Deadline Management | PRM-DLN-02 Request a deadline extension |
| Progress Tracking | PRM-PRG-01 Update progress on an assigned innovation; PRM-PRG-02 Submit the completed innovation for review |
| Automated Notifications | PRM-NTF-01 Configure reminder rules; PRM-NTF-02 Configure notification channel settings and message templates; PRM-NTF-03 Receive reminders as the assignee |
| Overdue Escalation | PRM-ESC-01 Configure escalation rules |
| Management Dashboard | PRM-DSH-01 View the Employee Dashboard |
| Audit Logging and System Configuration | PRM-AUD-01 View audit logs; PRM-AUD-02 Edit or delete audit entries; PRM-AUD-03 Configure system settings |

**Notes**

- All Tower Lead access is limited to the Tower Lead's own tower (PDF §3.2).
- The actor for setting the target completion date, changing an assignment, deciding on extensions, and the final review is not named in the PDF (PD-06, PD-11).
- What happens when a tower has no Tower Lead, has more than one, or the Tower Lead is the submitter is pending (PD-32, PD-47).

### 4.4. Employee

**Responsibilities**

- Submit innovation ideas (PDF §3.1, §4 Step 1).
- Update progress on assigned innovations (PDF §3.1, §4 Step 6).
- Submit the completed innovation for review (PDF §4 Step 9).
- Receive reminders and escalation notices about assigned innovations (PDF §5.2).
- Request a deadline extension when needed (derived from PDF §5.3).

**Portal and screens:** Employee Portal: Login, Employee Dashboard, Submit Innovation, My Innovations, Update Progress, Notification History (PDF §12).

**Accessible modules**

| Module | Access | Scope | Allowed permissions | Pending permissions |
|---|---|---|---|---|
| User Authentication and Access | Yes | Not scoped | PRM-AUTH-01 | — |
| Innovation Submission | Yes (some actions pending) | own | PRM-SUB-01, PRM-SUB-02, PRM-SUB-03, PRM-SUB-05 | PRM-SUB-04 |
| Tower Management | Yes | Not scoped | PRM-TWR-01 | — |
| Approval and Rejection | Yes | own | PRM-APR-07 | — |
| Innovation Assignment | No | — | — | — |
| Deadline Management | Yes | assigned, own | PRM-DLN-02, PRM-DLN-04 | — |
| Progress Tracking | Yes | assigned, own | PRM-PRG-01, PRM-PRG-02, PRM-PRG-04 | — |
| Automated Notifications | Yes | assigned, own | PRM-NTF-03, PRM-NTF-05 | — |
| Overdue Escalation | Yes | assigned, own | PRM-ESC-02, PRM-ESC-03 | — |
| Management Dashboard | Yes | Not scoped | PRM-DSH-01 | — |
| Reports and Notification History | No | — | — | — |
| Audit Logging and System Configuration | No | — | — | — |

**Allowed actions (stated in the PDF)**

- PRM-AUTH-01 – Log in to the system. Basis: PDF §4 Step 1 (Employee).
- PRM-SUB-01 – Submit an innovation idea. Basis: PDF §3.1, §4 Step 1.
- PRM-SUB-05 – View innovation records (details, attachments, status, assignee, target date) (scope: own). Basis: PDF §3.2: Employee views permitted records; Tower Lead own tower; Innovation Manager all towers.
- PRM-PRG-01 – Update progress on an assigned innovation (scope: assigned). Basis: PDF §3.1, §4 Step 6.
- PRM-PRG-02 – Submit the completed innovation for review (scope: assigned). Basis: PDF §4 Step 9.
- PRM-PRG-04 – Monitor progress, status, and progress history (scope: own). Basis: PDF §3.1 (Innovation Manager, Project Manager), §12 (Team Progress).
- PRM-NTF-03 – Receive reminders as the assignee (scope: assigned). Basis: PDF §5.2 (reminders go to the employee).
- PRM-NTF-05 – View own notification history (scope: own). Basis: PDF §12 (Notification History in the Employee Portal).
- PRM-ESC-02 – Receive overdue escalation (scope: assigned). Basis: PDF §5.2 (Day 16: Employee and Manager).
- PRM-DSH-01 – View the Employee Dashboard. Basis: PDF §12 (Employee Portal).

**Allowed actions (derived; please confirm)**

- PRM-SUB-02 – Attach documents to own submission (scope: own).
- PRM-SUB-03 – Change and resubmit after a modification request (scope: own).
- PRM-TWR-01 – View the tower list.
- PRM-APR-07 – View the approval history of an innovation (scope: own).
- PRM-DLN-02 – Request a deadline extension (scope: assigned).
- PRM-DLN-04 – View overdue innovations (scope: own).
- PRM-ESC-03 – View escalation history (scope: own).

**Actions pending a decision**

- PRM-SUB-04 – Edit or withdraw a submission at other times (PD-22).

**Restricted actions** (not granted to this role in the PDF; denied by default, see GAR-01)

| Module | Restricted actions |
|---|---|
| User Authentication and Access | PRM-AUTH-02 Create, change, and deactivate users and assign roles; PRM-AUTH-03 Link employees to towers and set the Tower Lead of a tower |
| Tower Management | PRM-TWR-02 Add, change, or deactivate towers; PRM-TWR-03 View and filter innovations across all towers |
| Approval and Rejection | PRM-APR-01 View the Pending Approvals list; PRM-APR-02 Open and review a submission; PRM-APR-03 Approve a submission; PRM-APR-04 Reject a submission; PRM-APR-05 Request modification of a submission; PRM-APR-06 Enter a comment or reason with a decision |
| Innovation Assignment | PRM-ASN-01 Assign an approved innovation to an employee or team; PRM-ASN-02 Change an existing assignment |
| Deadline Management | PRM-DLN-01 Set the target completion date; PRM-DLN-03 Decide on an extension request or extend a deadline |
| Progress Tracking | PRM-PRG-03 Verify the implementation and mark the innovation Completed |
| Automated Notifications | PRM-NTF-01 Configure reminder rules; PRM-NTF-02 Configure notification channel settings and message templates; PRM-NTF-04 Receive manager alerts (for example, the deadline notification); PRM-NTF-06 View the notification history of other users |
| Overdue Escalation | PRM-ESC-01 Configure escalation rules |
| Management Dashboard | PRM-DSH-02 View the Tower Dashboard; PRM-DSH-03 View the Management Dashboard totals (total, approved, completed, pending, overdue); PRM-DSH-04 View tower-wise performance; PRM-DSH-05 View employee-wise performance |
| Reports and Notification History | PRM-RPT-01 View statistics, completion-rate, pending-activities, and performance reports; PRM-RPT-02 View overdue reports; PRM-RPT-03 Export reports |
| Audit Logging and System Configuration | PRM-AUD-01 View audit logs; PRM-AUD-02 Edit or delete audit entries; PRM-AUD-03 Configure system settings |

**Notes**

- Employees can submit and view only their permitted innovation records (PDF §3.2). In this document "own" means innovations the employee submitted or is assigned to.
- Employees have no configuration, approval, assignment, or management reporting access.
- The PDF does not say whether an Employee can see the decision comments of the Tower Lead (PD-21) or edit a submission after submitting it (PD-22).

### 4.5. Project Manager

**Responsibilities**

- Monitor assigned innovations and deadlines (PDF §3.1).

**Portal and screens:** The PDF does not list a portal or screens for the Project Manager. This is pending (PD-41).

**Accessible modules**

| Module | Access | Scope | Allowed permissions | Pending permissions |
|---|---|---|---|---|
| User Authentication and Access | Yes | Not scoped | PRM-AUTH-01 | — |
| Innovation Submission | Yes | assigned | PRM-SUB-05 | — |
| Tower Management | Yes | Not scoped | PRM-TWR-01 | — |
| Approval and Rejection | Pending decision | — | — | PRM-APR-07 |
| Innovation Assignment | No | — | — | — |
| Deadline Management | Yes (some actions pending) | assigned | PRM-DLN-04 | PRM-DLN-03 |
| Progress Tracking | Yes (some actions pending) | assigned | PRM-PRG-04 | PRM-PRG-03 |
| Automated Notifications | Pending decision | — | — | PRM-NTF-04, PRM-NTF-05, PRM-NTF-06 |
| Overdue Escalation | Pending decision | — | — | PRM-ESC-02, PRM-ESC-03 |
| Management Dashboard | Pending decision | — | — | PRM-DSH-03, PRM-DSH-04, PRM-DSH-05 |
| Reports and Notification History | Pending decision | — | — | PRM-RPT-01, PRM-RPT-02, PRM-RPT-03 |
| Audit Logging and System Configuration | No | — | — | — |

**Allowed actions (stated in the PDF)**

- PRM-SUB-05 – View innovation records (details, attachments, status, assignee, target date) (scope: assigned). Basis: PDF §3.2: Employee views permitted records; Tower Lead own tower; Innovation Manager all towers.
- PRM-PRG-04 – Monitor progress, status, and progress history (scope: assigned). Basis: PDF §3.1 (Innovation Manager, Project Manager), §12 (Team Progress).

**Allowed actions (derived; please confirm)**

- PRM-AUTH-01 – Log in to the system.
- PRM-TWR-01 – View the tower list.
- PRM-DLN-04 – View overdue innovations (scope: assigned).

**Actions pending a decision**

- PRM-APR-07 – View the approval history of an innovation (PD-30).
- PRM-DLN-03 – Decide on an extension request or extend a deadline (PD-11).
- PRM-PRG-03 – Verify the implementation and mark the innovation Completed (PD-06).
- PRM-NTF-04 – Receive manager alerts (for example, the deadline notification) (PD-06).
- PRM-NTF-05 – View own notification history (PD-30).
- PRM-NTF-06 – View the notification history of other users (PD-30).
- PRM-ESC-02 – Receive overdue escalation (PD-06).
- PRM-ESC-03 – View escalation history (PD-30).
- PRM-DSH-03 – View the Management Dashboard totals (total, approved, completed, pending, overdue) (PD-45).
- PRM-DSH-04 – View tower-wise performance (PD-45).
- PRM-DSH-05 – View employee-wise performance (PD-45).
- PRM-RPT-01 – View statistics, completion-rate, pending-activities, and performance reports (PD-45).
- PRM-RPT-02 – View overdue reports (PD-45).
- PRM-RPT-03 – Export reports (PD-14).

**Restricted actions** (not granted to this role in the PDF; denied by default, see GAR-01)

| Module | Restricted actions |
|---|---|
| User Authentication and Access | PRM-AUTH-02 Create, change, and deactivate users and assign roles; PRM-AUTH-03 Link employees to towers and set the Tower Lead of a tower |
| Innovation Submission | PRM-SUB-01 Submit an innovation idea; PRM-SUB-02 Attach documents to own submission; PRM-SUB-03 Change and resubmit after a modification request; PRM-SUB-04 Edit or withdraw a submission at other times |
| Tower Management | PRM-TWR-02 Add, change, or deactivate towers; PRM-TWR-03 View and filter innovations across all towers |
| Approval and Rejection | PRM-APR-01 View the Pending Approvals list; PRM-APR-02 Open and review a submission; PRM-APR-03 Approve a submission; PRM-APR-04 Reject a submission; PRM-APR-05 Request modification of a submission; PRM-APR-06 Enter a comment or reason with a decision |
| Innovation Assignment | PRM-ASN-01 Assign an approved innovation to an employee or team; PRM-ASN-02 Change an existing assignment |
| Deadline Management | PRM-DLN-01 Set the target completion date; PRM-DLN-02 Request a deadline extension |
| Progress Tracking | PRM-PRG-01 Update progress on an assigned innovation; PRM-PRG-02 Submit the completed innovation for review |
| Automated Notifications | PRM-NTF-01 Configure reminder rules; PRM-NTF-02 Configure notification channel settings and message templates; PRM-NTF-03 Receive reminders as the assignee |
| Overdue Escalation | PRM-ESC-01 Configure escalation rules |
| Management Dashboard | PRM-DSH-01 View the Employee Dashboard; PRM-DSH-02 View the Tower Dashboard |
| Audit Logging and System Configuration | PRM-AUD-01 View audit logs; PRM-AUD-02 Edit or delete audit entries; PRM-AUD-03 Configure system settings |

**Notes**

- The PDF does not say how an innovation is linked to a Project Manager (for example, per innovation, per tower, or per project). "Assigned" scope in this document means innovations linked to the Project Manager, and the link is pending (PD-46, A-33).
- The PDF describes the Project Manager as a monitoring role. Approval, assignment, deadline setting, and progress updates are not granted. Whether the Project Manager decides on extensions or performs the final review is pending (PD-06, PD-11).

### 4.6. Management

**Responsibilities**

- View overall innovation performance (PDF §3.1).
- Access consolidated reports and dashboards (PDF §3.2).
- Use innovation statistics, completion rates, pending activities, and performance reports for decisions (PDF §4 Step 11).

**Portal and screens:** Management Dashboard: Total, Approved, Completed, Pending, and Overdue Innovations, Tower-Wise Performance, Employee-Wise Performance (PDF §12).

**Accessible modules**

| Module | Access | Scope | Allowed permissions | Pending permissions |
|---|---|---|---|---|
| User Authentication and Access | Yes | Not scoped | PRM-AUTH-01 | — |
| Innovation Submission | Pending decision | — | — | PRM-SUB-05 |
| Tower Management | Yes (some actions pending) | Not scoped | PRM-TWR-01 | PRM-TWR-03 |
| Approval and Rejection | Pending decision | — | — | PRM-APR-07 |
| Innovation Assignment | No | — | — | — |
| Deadline Management | Yes | Not scoped | PRM-DLN-04 | — |
| Progress Tracking | Pending decision | — | — | PRM-PRG-04 |
| Automated Notifications | Pending decision | — | — | PRM-NTF-04, PRM-NTF-05, PRM-NTF-06 |
| Overdue Escalation | Pending decision | — | — | PRM-ESC-02, PRM-ESC-03 |
| Management Dashboard | Yes | Not scoped | PRM-DSH-03, PRM-DSH-04, PRM-DSH-05 | — |
| Reports and Notification History | Yes (some actions pending) | Not scoped | PRM-RPT-01, PRM-RPT-02 | PRM-RPT-03 |
| Audit Logging and System Configuration | No | — | — | — |

**Allowed actions (stated in the PDF)**

- PRM-DLN-04 – View overdue innovations. Basis: PDF §12 (Overdue Innovations), §7.2.
- PRM-DSH-03 – View the Management Dashboard totals (total, approved, completed, pending, overdue). Basis: PDF §3.2, §12 (Management Dashboard).
- PRM-DSH-04 – View tower-wise performance. Basis: PDF §12.
- PRM-DSH-05 – View employee-wise performance. Basis: PDF §12.
- PRM-RPT-01 – View statistics, completion-rate, pending-activities, and performance reports. Basis: PDF §3.2, §4 Step 11.
- PRM-RPT-02 – View overdue reports. Basis: PDF §7.2, §12.

**Allowed actions (derived; please confirm)**

- PRM-AUTH-01 – Log in to the system.
- PRM-TWR-01 – View the tower list.

**Actions pending a decision**

- PRM-SUB-05 – View innovation records (details, attachments, status, assignee, target date) (PD-44).
- PRM-TWR-03 – View and filter innovations across all towers (PD-44).
- PRM-APR-07 – View the approval history of an innovation (PD-30).
- PRM-PRG-04 – Monitor progress, status, and progress history (PD-44).
- PRM-NTF-04 – Receive manager alerts (for example, the deadline notification) (PD-06).
- PRM-NTF-05 – View own notification history (PD-30).
- PRM-NTF-06 – View the notification history of other users (PD-30).
- PRM-ESC-02 – Receive overdue escalation (PD-06).
- PRM-ESC-03 – View escalation history (PD-30).
- PRM-RPT-03 – Export reports (PD-14).

**Restricted actions** (not granted to this role in the PDF; denied by default, see GAR-01)

| Module | Restricted actions |
|---|---|
| User Authentication and Access | PRM-AUTH-02 Create, change, and deactivate users and assign roles; PRM-AUTH-03 Link employees to towers and set the Tower Lead of a tower |
| Innovation Submission | PRM-SUB-01 Submit an innovation idea; PRM-SUB-02 Attach documents to own submission; PRM-SUB-03 Change and resubmit after a modification request; PRM-SUB-04 Edit or withdraw a submission at other times |
| Tower Management | PRM-TWR-02 Add, change, or deactivate towers |
| Approval and Rejection | PRM-APR-01 View the Pending Approvals list; PRM-APR-02 Open and review a submission; PRM-APR-03 Approve a submission; PRM-APR-04 Reject a submission; PRM-APR-05 Request modification of a submission; PRM-APR-06 Enter a comment or reason with a decision |
| Innovation Assignment | PRM-ASN-01 Assign an approved innovation to an employee or team; PRM-ASN-02 Change an existing assignment |
| Deadline Management | PRM-DLN-01 Set the target completion date; PRM-DLN-02 Request a deadline extension; PRM-DLN-03 Decide on an extension request or extend a deadline |
| Progress Tracking | PRM-PRG-01 Update progress on an assigned innovation; PRM-PRG-02 Submit the completed innovation for review; PRM-PRG-03 Verify the implementation and mark the innovation Completed |
| Automated Notifications | PRM-NTF-01 Configure reminder rules; PRM-NTF-02 Configure notification channel settings and message templates; PRM-NTF-03 Receive reminders as the assignee |
| Overdue Escalation | PRM-ESC-01 Configure escalation rules |
| Management Dashboard | PRM-DSH-01 View the Employee Dashboard; PRM-DSH-02 View the Tower Dashboard |
| Audit Logging and System Configuration | PRM-AUD-01 View audit logs; PRM-AUD-02 Edit or delete audit entries; PRM-AUD-03 Configure system settings |

**Notes**

- Management is a view-only role in the PDF. It has no action on individual innovations.
- Whether Management can open individual innovation records, or sees only consolidated data, is pending (PD-44).
- The term "manager" in the PDF is not mapped to the Management role (PD-06).

---

## 5. Role-Permission Matrix

### 5.1 How to Read the Matrix

- Read the legend in [About This Document](#matrix-legend).
- Permission IDs (PRM-) are unique and are used in the role descriptions and in later documents.
- The "Related FR" column links each permission to the functional requirements in `functional_requirements.md`.
- A "?" means the action is **not allowed until the decision is made**.

### 5.2 Matrix by Module

#### 1. User Authentication and Access

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-AUTH-01 | Log in to the system | ✔† | ✔† | ✔† | ✔ | ✔† | ✔† | FR-AUTH-001 | PDF §4 Step 1 (Employee). All users must log in. Rules: PD-20. |
| PRM-AUTH-02 | Create, change, and deactivate users and assign roles | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-AUTH-009 | PDF §3.1, §12 (User Management). |
| PRM-AUTH-03 | Link employees to towers and set the Tower Lead of a tower | ✔† | ✖ | ✖ | ✖ | ✖ | ✖ | FR-TWR-004, FR-TWR-005 | Derived from User Management; PDF §9.1 (Employees, Towers). |

#### 2. Innovation Submission

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-SUB-01 | Submit an innovation idea | ✖ | ✖ | ✖ | ✔ | ✖ | ✖ | FR-SUB-001 | PDF §3.1, §4 Step 1. Whether other roles can also submit: PD-42. |
| PRM-SUB-02 | Attach documents to own submission | ✖ | ✖ | ✖ | ◐† own | ✖ | ✖ | FR-SUB-008 | PDF §9.1 (Attachments). Rules: PD-09. |
| PRM-SUB-03 | Change and resubmit after a modification request | ✖ | ✖ | ✖ | ◐† own | ✖ | ✖ | FR-SUB-010 | PDF §4 Step 3, §15. |
| PRM-SUB-04 | Edit or withdraw a submission at other times | ✖ | ✖ | ✖ | ? PD-22 | ✖ | ✖ | FR-SUB-011 | PDF §11.1 (preliminary). PD-22 also decides whether any other role may edit. |
| PRM-SUB-05 | View innovation records (details, attachments, status, assignee, target date) | ? PD-43 | ✔ | ◐ own tower | ◐ own | ◐ assigned | ? PD-44 | FR-SUB-009, FR-APR-002, FR-ASN-007 | PDF §3.2: Employee views permitted records; Tower Lead own tower; Innovation Manager all towers. PDF §3.1: Project Manager monitors assigned innovations. |

#### 3. Tower Management

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-TWR-01 | View the tower list | ✔† | ✔† | ✔† | ✔† | ✔† | ✔† | FR-TWR-001 | Derived: needed for submission and filtering. |
| PRM-TWR-02 | Add, change, or deactivate towers | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-TWR-002 | PDF §12 (Tower Management). Extent of changes: PD-10. |
| PRM-TWR-03 | View and filter innovations across all towers | ? PD-43 | ✔ | ✖ | ✖ | ✖ | ? PD-44 | FR-TWR-007 | PDF §3.2: Innovation Manager monitors all towers. Tower Lead is limited to own tower. |

#### 4. Approval and Rejection

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-APR-01 | View the Pending Approvals list | ✖ | ? PD-06 | ◐ own tower | ✖ | ✖ | ✖ | FR-APR-001 | PDF §4 Step 2, §12 (Pending Approvals). |
| PRM-APR-02 | Open and review a submission | ✖ | ? PD-06 | ◐ own tower | ✖ | ✖ | ✖ | FR-APR-002 | PDF §4 Step 2, §12 (Innovation Review). |
| PRM-APR-03 | Approve a submission | ✖ | ? PD-06 | ◐ own tower | ✖ | ✖ | ✖ | FR-APR-003, FR-APR-005 | PDF §4 Step 3. PDF §7.2 says "managers" approve or reject, so other manager roles are pending. |
| PRM-APR-04 | Reject a submission | ✖ | ? PD-06 | ◐ own tower | ✖ | ✖ | ✖ | FR-APR-003, FR-APR-006 | PDF §4 Step 3. Action after rejection: PD-07. |
| PRM-APR-05 | Request modification of a submission | ✖ | ? PD-06 | ◐ own tower | ✖ | ✖ | ✖ | FR-APR-003, FR-APR-007 | PDF §4 Step 3. |
| PRM-APR-06 | Enter a comment or reason with a decision | ✖ | ✖ | ? PD-21 | ✖ | ✖ | ✖ | FR-APR-008 | Not defined in the PDF. |
| PRM-APR-07 | View the approval history of an innovation | ? PD-30 | ? PD-30 | ◐† own tower | ◐† own | ? PD-30 | ? PD-30 | FR-APR-009 | PDF §9.1 (Approval_History). Employee sees the decision on own submissions (FR-APR-006). |

#### 5. Innovation Assignment

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-ASN-01 | Assign an approved innovation to an employee or team | ✖ | ? PD-06 | ? PD-06 | ✖ | ✖ | ✖ | FR-ASN-001, FR-ASN-002, FR-ASN-003 | PDF §4 Step 4, §12 (Assign Innovation in the Tower Lead Portal); A-09. Teams: PD-17. |
| PRM-ASN-02 | Change an existing assignment | ✖ | ? PD-06 | ? PD-06 | ✖ | ✖ | ✖ | FR-ASN-006 | PDF §5.3 (check e) says "manager" without naming a role. |

#### 6. Deadline Management

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-DLN-01 | Set the target completion date | ✖ | ? PD-06 | ? PD-06 | ✖ | ✖ | ✖ | FR-DLN-001 | PDF §4 Step 5 does not name the actor. |
| PRM-DLN-02 | Request a deadline extension | ✖ | ✖ | ✖ | ◐† assigned | ✖ | ✖ | FR-DLN-006 | PDF §5.3 (check d: extension request pending). |
| PRM-DLN-03 | Decide on an extension request or extend a deadline | ✖ | ? PD-11 | ? PD-11 | ✖ | ? PD-11 | ✖ | FR-DLN-007 | PDF §5.3 (checks c, d). Process: PD-11. |
| PRM-DLN-04 | View overdue innovations | ? PD-43 | ✔† | ◐† own tower | ◐† own | ◐† assigned | ✔ | FR-DLN-005, FR-ESC-008 | PDF §12 (Overdue Innovations), §7.2. |

#### 7. Progress Tracking

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-PRG-01 | Update progress on an assigned innovation | ✖ | ✖ | ✖ | ◐ assigned | ✖ | ✖ | FR-PRG-001 | PDF §3.1, §4 Step 6. Team assignments: PD-17. |
| PRM-PRG-02 | Submit the completed innovation for review | ✖ | ✖ | ✖ | ◐ assigned | ✖ | ✖ | FR-PRG-007 | PDF §4 Step 9. |
| PRM-PRG-03 | Verify the implementation and mark the innovation Completed | ✖ | ? PD-06 | ? PD-06 | ✖ | ? PD-06 | ✖ | FR-PRG-008 | PDF §4 Step 10 says "manager" without naming a role. |
| PRM-PRG-04 | Monitor progress, status, and progress history | ? PD-43 | ✔ | ◐ own tower | ◐ own | ◐ assigned | ? PD-44 | FR-PRG-002, FR-PRG-003, FR-PRG-010, FR-PRG-011 | PDF §3.1 (Innovation Manager, Project Manager), §12 (Team Progress). |

#### 8. Automated Notifications

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-NTF-01 | Configure reminder rules | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-NTF-007 | PDF §5.2, §12 (Reminder Configuration). |
| PRM-NTF-02 | Configure notification channel settings and message templates | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-NTF-011, FR-AUD-004 | PDF §12 (Notification Configuration). Content: PD-28. |
| PRM-NTF-03 | Receive reminders as the assignee | ✖ | ✖ | ✖ | ◐ assigned | ✖ | ✖ | FR-NTF-008 | PDF §5.2 (reminders go to the employee). |
| PRM-NTF-04 | Receive manager alerts (for example, the deadline notification) | ✖ | ? PD-06 | ? PD-06 | ✖ | ? PD-06 | ? PD-06 | FR-NTF-010 | PDF §5.2 (Day 15: Manager Alert). "Manager" is not mapped to a role. |
| PRM-NTF-05 | View own notification history | ✖ | ? PD-30 | ? PD-30 | ◐ own | ? PD-30 | ? PD-30 | FR-RPT-008 | PDF §12 (Notification History in the Employee Portal). |
| PRM-NTF-06 | View the notification history of other users | ? PD-30 | ? PD-30 | ? PD-30 | ✖ | ? PD-30 | ? PD-30 | FR-RPT-010 | Not defined in the PDF. |

#### 9. Overdue Escalation

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-ESC-01 | Configure escalation rules | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-ESC-004 | PDF §5.2; BR-026. |
| PRM-ESC-02 | Receive overdue escalation | ✖ | ? PD-06 | ? PD-06 | ◐ assigned | ? PD-06 | ? PD-06 | FR-ESC-002, FR-ESC-003 | PDF §5.2 (Day 16: Employee and Manager). |
| PRM-ESC-03 | View escalation history | ? PD-30 | ? PD-30 | ? PD-30 | ◐† own | ? PD-30 | ? PD-30 | FR-ESC-009 | PDF §9.1 (Escalation_Logs). |

#### 10. Management Dashboard

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-DSH-01 | View the Employee Dashboard | ✖ | ✖ | ✖ | ✔ | ✖ | ✖ | FR-DSH-010 | PDF §12 (Employee Portal). |
| PRM-DSH-02 | View the Tower Dashboard | ✖ | ? PD-45 | ◐ own tower | ✖ | ✖ | ✖ | FR-TWR-006 | PDF §12 (Tower Lead Portal). |
| PRM-DSH-03 | View the Management Dashboard totals (total, approved, completed, pending, overdue) | ? PD-45 | ? PD-45 | ? PD-45 | ✖ | ? PD-45 | ✔ | FR-DSH-001 to FR-DSH-006 | PDF §3.2, §12 (Management Dashboard). |
| PRM-DSH-04 | View tower-wise performance | ? PD-45 | ? PD-45 | ? PD-45 | ✖ | ? PD-45 | ✔ | FR-DSH-007 | PDF §12. Meaning of performance: PD-14. |
| PRM-DSH-05 | View employee-wise performance | ? PD-45 | ? PD-45 | ? PD-45 | ✖ | ? PD-45 | ✔ | FR-DSH-008 | PDF §12. Personal data of employees: PD-30. |

#### 11. Reports and Notification History

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-RPT-01 | View statistics, completion-rate, pending-activities, and performance reports | ? PD-45 | ? PD-45 | ? PD-45 | ✖ | ? PD-45 | ✔ | FR-RPT-001 to FR-RPT-004 | PDF §3.2, §4 Step 11. |
| PRM-RPT-02 | View overdue reports | ? PD-45 | ✔† | ? PD-45 | ✖ | ? PD-45 | ✔ | FR-RPT-005 | PDF §7.2, §12. |
| PRM-RPT-03 | Export reports | ? PD-14 | ? PD-14 | ? PD-14 | ✖ | ? PD-14 | ? PD-14 | FR-RPT-007 | Not defined in the PDF. |

#### 12. Audit Logging and System Configuration

| ID | Action | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management | Related FR | Basis / Notes |
|---|---|---|---|---|---|---|---|---|---|
| PRM-AUD-01 | View audit logs | ? PD-30 | ✖ | ✖ | ✖ | ✖ | ✖ | FR-AUD-003 | PDF §9.1 (Audit_Logs). Who can view: PD-30, PD-31. |
| PRM-AUD-02 | Edit or delete audit entries | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-AUD-002 | No role may do this (NFR-AUD-003). |
| PRM-AUD-03 | Configure system settings | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | FR-AUD-004 | PDF §3.2, §12 (System Settings). Content: PD-28. |

---

## 6. Portals and Screens by Role

*Source: PDF §12*

| Portal / Dashboard | Screens | Role in the PDF | Related Permissions |
|---|---|---|---|
| Employee Portal | Login; Employee Dashboard; Submit Innovation; My Innovations; Update Progress; Notification History | Employee | PRM-AUTH-01, PRM-SUB-01 to 05, PRM-PRG-01, 02, PRM-NTF-05, PRM-DSH-01 |
| Tower Lead Portal | Tower Dashboard; Pending Approvals; Innovation Review; Assign Innovation; Team Progress | Tower Lead | PRM-DSH-02, PRM-APR-01 to 05, PRM-ASN-01, PRM-PRG-04 |
| Admin Portal | User Management; Tower Management; Reminder Configuration; Notification Configuration; System Settings | Super Admin | PRM-AUTH-02, 03, PRM-TWR-02, PRM-NTF-01, 02, PRM-ESC-01, PRM-AUD-03 |
| Management Dashboard | Total, Approved, Completed, Pending, and Overdue Innovations; Tower-Wise Performance; Employee-Wise Performance | Management | PRM-DSH-03 to 05, PRM-RPT-01, 02 |

> **Gap in the PDF:** No portal or screens are listed for the **Innovation Manager** and the **Project Manager**, although both roles have monitoring responsibilities (PDF §3.1). Their screens must be decided (PD-41). The Login screen is used by all roles.

---

## 7. Special Cases

These cases are not described in the PDF. They are listed so that they can be decided before `business_rules.md` is written.

| ID | Case | Why It Matters | Related |
|---|---|---|---|
| SC-01 | A person needs more than one role (for example, a Tower Lead who also submits ideas as an Employee, or an Innovation Manager who also acts as a Tower Lead). | Decides whether a user can hold several roles and how the permissions combine. | PD-42, A-32 |
| SC-02 | A Tower Lead submits an idea in their own tower, and would also be the reviewer. | Possible conflict of interest in approval. | PD-47, PD-32 |
| SC-03 | The same person is the approver, the assigner, the assignee, or the final reviewer of the same innovation. | Possible conflict of interest and loss of independent review. | PD-47 |
| SC-04 | An employee changes tower or role, or leaves the organisation, while innovations are in progress. | Decides what happens to open innovations, assignments, and reminders. | PD-48 |
| SC-05 | A tower has no Tower Lead, more than one, or the Tower Lead is absent. | Decides who can review submissions and how delegation works. | PD-32, PD-48 |
| SC-06 | A user with assigned innovations is deactivated. | Reminders and escalation must not go to an inactive user. | PD-48, FR-AUTH-009 |
| SC-07 | A Project Manager must be linked to innovations. | The PDF has no field for the Project Manager in the innovation record. | PD-46 |

---

## 8. Assumptions

These assumptions extend A-01 to A-30. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-31 | An action that the PDF does not grant to a role is **not allowed** for that role until a decision is made (deny by default). | PDF §3.2 says each user has access only to the functions permitted for the role. | GAR-01 |
| A-32 | Each user has **one assigned role**. Business staff such as Tower Leads are also employees, but the system applies the permissions of the assigned role only. | The PDF says "assigned role" (singular) in §3.2. | PD-42 |
| A-33 | For a Project Manager, "assigned" means innovations linked to that Project Manager. | The PDF says "monitors assigned innovations". It does not say assigned to whom or how. | PD-46 |
| A-34 | All roles can log in and can view the list of towers. | Needed to use the system and to filter by tower. | PRM-AUTH-01, PRM-TWR-01 |
| A-35 | Where the PDF says "manager" without naming a role (final review, escalation, assignment change, manager alerts), the permission is **pending** and is not given to any role yet. | The PDF names several manager roles (Tower Lead, Innovation Manager, Project Manager) and does not map them. | PD-06 |

---

## 9. Pending Decisions and Open Questions

### 9.1 Decisions from Earlier Documents Used Here

| ID | Topic | Used In |
|---|---|---|
| PD-06 | Which manager role performs approval, assignment, deadline setting, final review, and receives alerts and escalation | Approval, assignment, deadline, progress, notification, and escalation permissions |
| PD-09 | Attachment rules | PRM-SUB-02 |
| PD-10 | Tower changes | PRM-TWR-02 |
| PD-11 | Deadline extension process | PRM-DLN-03 |
| PD-14 | Meaning of performance; report export | PRM-RPT-03, PRM-DSH-04 |
| PD-17 | Team assignments | PRM-PRG-01 |
| PD-20 | Authentication rules | PRM-AUTH-01 |
| PD-21 | Decision comments | PRM-APR-06 |
| PD-22 | Editing after submission | PRM-SUB-04 |
| PD-28 | Notification content and configuration | PRM-NTF-02, PRM-AUD-03 |
| PD-30 | Visibility of history, logs, and personal data by role | Notification history, escalation history, approval history, audit logs |
| PD-31 | Audit log scope | PRM-AUD-01 |
| PD-32 | Tower Lead availability | Special cases |

### 9.2 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-41 | Which portal and screens do the **Innovation Manager** and the **Project Manager** use? | The PDF lists screens for four roles only. | `screen_design.md` | Open |
| PD-42 | Can a user hold more than one role? Can a Tower Lead, Innovation Manager, Project Manager, or Super Admin also submit ideas and update progress as an Employee? | Decides how permissions combine (SC-01, A-32). | `business_rules.md` | Open |
| PD-43 | Can the Super Admin view or change innovation business data (records, history, progress), or only the system configuration? Can the Super Admin act on behalf of another user? | The PDF says "manages the complete application" without defining this. | `business_rules.md` | Open |
| PD-44 | Can Management open individual innovation records, or only see consolidated dashboards and reports? Can Management see employee-level data? | Decides record-level access and privacy of employee-wise performance. | `business_rules.md` | Open |
| PD-45 | Which of the Innovation Manager, Tower Lead, Project Manager, and Super Admin can see the Management Dashboard and each report, and for which scope (all, own tower, assigned)? | The PDF names only Management for consolidated reports. | `business_rules.md` | Open |
| PD-46 | How is an innovation linked to a Project Manager (per innovation, per tower, or per project)? Can several Project Managers be linked? | The PDF has no Project Manager field in the innovation record. | `database_design.md` | Open |
| PD-47 | What conflict-of-interest rules apply (for example, can a Tower Lead approve their own submission, or can an assignee verify their own work)? | Protects independent review and approval. | `business_rules.md` | Open |
| PD-48 | What happens to open innovations and scheduled reminders when a user changes tower or role, leaves, is deactivated, or is absent? Is temporary delegation allowed? | Prevents orphaned innovations and reminders sent to the wrong person. | `business_rules.md` | Open |

---

## Appendix A: Traceability

### A.1 PDF Sections Used

| PDF Section | Content | Used In |
|---|---|---|
| §3.1 User Roles | Six roles and responsibilities | Sections 1, 4 |
| §3.2 Role-Based Access Control | Access rule and examples | Sections 2, 3, 4 |
| §4 Business Workflow | Who acts in each step | Matrix: APR, ASN, DLN, PRG |
| §5.2, §5.3 Reminder schedule and checks | Employee and manager recipients | Matrix: NTF, ESC, DLN |
| §9.1 Database tables | Approval, notification, escalation, and audit records | Matrix: APR, NTF, ESC, AUD |
| §12 Proposed Screens | Portals and dashboard measures | Sections 4, 6; Matrix: DSH |

### A.2 Role-Related Functional Requirements

| Functional Requirement | Where It Is Covered |
|---|---|
| FR-AUTH-002, FR-AUTH-003 | Section 2 (GAR-01, GAR-02) and the whole matrix |
| FR-AUTH-004 (Tower Lead, own tower) | Matrix rows with scope "own tower" |
| FR-AUTH-005 (Employee, permitted records) | Matrix rows with scope "own" and "assigned" |
| FR-AUTH-006 (Innovation Manager, all towers) | PRM-SUB-05, PRM-TWR-03, PRM-PRG-04 |
| FR-AUTH-007 (Super Admin, configure the system) | PRM-AUTH-02, 03, PRM-TWR-02, PRM-NTF-01, 02, PRM-ESC-01, PRM-AUD-03 |
| FR-AUTH-008 (Management, dashboards and reports) | PRM-DSH-03 to 05, PRM-RPT-01, 02 |
| FR-AUTH-009 (user management) | PRM-AUTH-02, GAR-07, GAR-08 |

---

## Appendix B: Permission Count Summary

The matrix has **48** permissions across 12 modules.

| Role | Allowed (stated) | Allowed (derived) | Pending decision | Not granted | Total |
|---|---|---|---|---|---|
| Super Admin | 6 | 3 | 14 | 25 | 48 |
| Innovation Manager | 3 | 4 | 22 | 19 | 48 |
| Tower Lead | 9 | 4 | 16 | 19 | 48 |
| Employee | 10 | 7 | 1 | 30 | 48 |
| Project Manager | 2 | 3 | 14 | 29 | 48 |
| Management | 6 | 2 | 10 | 30 | 48 |

> "Allowed" counts permissions the role can use now (stated or derived). "Pending decision" permissions are **not allowed** until the decision is made. "Not granted" permissions are denied by default.

---

## Appendix C: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The responsibilities of each role match PDF §3.1.
- [ ] Each allowed action is supported by the PDF or marked as derived.
- [ ] Each derived permission (†) is confirmed or removed.
- [ ] Each "?" in the matrix has a decision plan (PD-06, PD-11, PD-21, PD-22, PD-30, PD-41 to PD-48).
- [ ] Assumptions A-31 to A-35 are confirmed, changed, or removed.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md` | Stage 1 | Draft v0.3 (approval pending) |
| `functional_requirements.md` | Stage 1 | Draft v0.1 (approval pending) |
| `non_functional_requirements.md` | Stage 1 | Draft v0.1 (approval pending) |
| `user_roles_and_permissions.md` (this document) | Stage 1 | Draft v0.1 for review |
| `business_rules.md` | Stage 1 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.


## 10. Unresolved Permission Decisions (PENDING)

The PDF does not identify the exact role for every action described as being performed by a "manager". The following permissions must not be granted by assumption:

| Action | Status | Required clarification |
|---|---|---|
| Assign an approved innovation to an employee or team | **PENDING** | Confirm whether the Tower Lead, Innovation Manager, Project Manager or another authorised role performs assignment. |
| Set or change the target completion date | **PENDING** | Confirm the responsible role. |
| Approve or reject a deadline extension | **PENDING** | Confirm the decision-making role and approval process. |
| Perform the final completion review | **PENDING** | Confirm which manager role verifies completed work. |
| Receive escalation notifications and act on escalations | **PENDING** | Confirm recipients and escalation levels. |
| Decide an unsatisfactory final review outcome | **PENDING** | Confirm whether work returns for further updates, is rejected, or follows another process. |

Until these decisions are approved, corresponding API operations must not grant an unverified role permission.
