# Low-Level Design

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `low_level_design.md`
**Location in repository:** `docs/02_Architecture/low_level_design.md`
**Stage:** Stage 2 – Software Architecture Design
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§4, §5, §8, §10, §11)
**Parent documents:** `business_requirements.md` (v0.3), `functional_requirements.md` (v0.1), `non_functional_requirements.md` (v0.1), `user_roles_and_permissions.md` (v0.1), `business_rules.md` (v0.1), `system_architecture.md` (v0.1), `high_level_design.md` (v0.1)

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
- [1. Detailed Module Breakdown](#1-detailed-module-breakdown)
- [2. Responsibilities of Each Module](#2-responsibilities-of-each-module)
- [3. Main Processing Steps](#3-main-processing-steps)
- [4. Internal Component Interactions](#4-internal-component-interactions)
- [5. Authentication and Authorization Flow](#5-authentication-and-authorization-flow)
- [6. Innovation Submission Processing](#6-innovation-submission-processing)
- [7. Approval Processing](#7-approval-processing)
- [8. Assignment Processing](#8-assignment-processing)
- [9. Progress Update Processing](#9-progress-update-processing)
- [10. Notification Processing](#10-notification-processing)
- [11. Escalation Processing](#11-escalation-processing)
- [12. Audit Logging](#12-audit-logging)
- [13. Error Handling](#13-error-handling)
- [14. Validation Requirements](#14-validation-requirements)
- [15. Diagram Catalogue](#15-diagram-catalogue)
- [16. Assumptions](#16-assumptions)
- [17. Pending Decisions and Open Questions](#17-pending-decisions-and-open-questions)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Review and Approval](#appendix-b-review-and-approval)

---

## About This Document

### Purpose

`high_level_design.md` describes **what** each module does and how modules relate. This document describes **how each module works inside**: its internal units, the steps of each main process, the order in which units call each other, and how errors and validation are handled.

It stays at **documentation level**. It names units, steps, decisions, and data items. It does **not** contain source code, class definitions, database columns, endpoint definitions, or screen layouts. Those belong to `database_design.md`, `api_specification.md`, and `screen_design.md`.

### What Is Not Decided Here

- The backend technology is confirmed as **ASP.NET Core Web API using C#**. JWT, REST API, Entity Framework Core and SQL Server are also confirmed. The background worker/scheduler and any separate queue remain pending technical choices. This document contains no source code.
- **Open business rules** stay open. A step that depends on an open decision shows a **policy point** (`system_architecture.md` Section 5.6) and names the decision.

### Markers Used

| Marker | Meaning |
|---|---|
| **Stated** | Taken from the PDF or from an earlier document. |
| **Derived** | Follows directly from a stated item. |
| **Proposed** | A design proposal in this document. It is an assumption (**A-90** onward, see [Section 16](#16-assumptions)) and needs approval. |
| **Pending clarification** | An implementation detail or business decision is not confirmed (**PD-xx**). The design does not guess it. |

Identifiers from earlier documents are reused: `FR-xxx-nnn`, `NFR-xxx-nnn`, `RULE-xxx-nn`, `PRM-xxx-nn`, `GAR-nn`, `MOD-xx`, `SUP-xx`, and the component IDs `UI-xx`, `APP-xx`, `NE-xx`, `BG-xx`, `DAT-xx`, `EXT-xx`. New in this document are **unit IDs** `U-xxx-nn` (A-90). New assumptions start at **A-90** and new pending decisions at **PD-69**.

The innovation status names (Submitted, Modification Requested, Rejected, Approved, Assigned, In Progress, Submitted for Review, Completed, Overdue) are **indicative** (PD-05, A-88). They are used so that the steps can be read. They are not final.

---

## 1. Detailed Module Breakdown

### 1.1 Common Internal Structure

*Source: `system_architecture.md` Section 5.2*

Every module is built from the same five internal layers. The layers keep the design easy to understand and test (NFR-MNT-001, NFR-MNT-006).

| Layer Code | Internal Layer | Responsibility | Must Not |
|---|---|---|---|
| **H** | API handler | Receive the request, call the access check, check the input format, call an application service, return the result. | Contain business rules or database access. |
| **S** | Application service | Carry out one use case, such as "approve a submission". Control the transaction. Call the rules module and publish events. | Know about screens or the delivery channel. |
| **D** | Domain rules | Apply the business rules and allowed status changes (APP-12). | Depend on the database or on external services. |
| **R** | Data access | Read and write the owned data through clear methods. | Contain business rules. |
| **I** | Integration | Talk to external providers through adapters. | Contain business rules. |
| **J** | Job or event handler | Run background jobs and react to domain events. | Be called directly by screens. |

*"J" is added in this document for background work (A-90).*

The units below are **logical documentation units**, not classes or files. How they are named and packaged is decided at implementation (A-90).

### 1.2 MOD-01 Employee and Organisation

*Components: APP-02, APP-03, APP-04. Requirements: FR-AUTH-001 to 010, FR-TWR-001 to 007.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-AUT-01 | Login Handler | H | Receive login and logout requests. Return the result without business rules. | FR-AUTH-001 |
| U-AUT-02 | Credential Verifier | S | Check the credentials against the credential source. The source (own credentials or company login) is pending. | FR-AUTH-001, FR-AUTH-010; PD-20 |
| U-AUT-03 | Session Manager | S | Issue, validate, extend, and end JWT access tokens according to the approved token policy. Token lifetime, refresh and revocation rules remain pending. | FR-AUTH-010; NFR-SEC-006; PD-20, PD-69 |
| U-AUT-04 | Lockout Tracker | D | Count failed logins and block the account or source for a short time. Proposed: 5 attempts, 15 minutes. | NFR-SEC-005; A-25 |
| U-ACL-01 | Permission Checker | D | Answer "may this role do this action?" using the permission matrix. Deny by default. | FR-AUTH-003; GAR-01; PRM-xxx |
| U-ACL-02 | Scope Resolver | D | Work out the data scope of the user: own, own tower, assigned, or all. | FR-AUTH-004 to 008; GAR-03 to 06 |
| U-ACL-03 | Permission Reference Data | R | Hold the role-permission matrix as reference data, not in screens. | A-76 |
| U-ADM-01 | User and Role Manager | S | Create, change, and deactivate users. Assign roles and towers. Publish `UserDeactivated`. | FR-AUTH-009; GAR-07 |
| U-ADM-02 | Tower Manager | S | Maintain the tower list, the employee-tower links, and the Tower Lead of each tower. The extent of changes is pending. | FR-TWR-001 to 005; PD-10 |
| U-ADM-03 | Contact Data Manager | S | Hold contact details and consent for notification. The source of the data, consent, and contact hours are pending. | FR-NTF-012; PD-16, PD-64 |
| U-ADM-04 | System Settings Manager | S | Hold system settings changed on the System Settings screen. The list of settings is pending clarification. | FR-AUD-004 |

### 1.3 MOD-02 Innovation Management

*Component: APP-05, DAT-02. Requirements: FR-SUB-001 to 011.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-INN-01 | Submission Handler | H | Receive the submission and call the submission service. | FR-SUB-001 |
| U-INN-02 | Submission Service | S | Run the submission use case in one transaction (Section 6). | FR-SUB-001 to 007 |
| U-INN-03 | Submission Validator | D | Check required fields, tower, and the format of the data. Field list pending. | FR-SUB-002, FR-SUB-006; PD-05 |
| U-INN-04 | Innovation ID Generator | D | Create a unique ID that is never reused. The format is pending. | FR-SUB-003; PD-05 |
| U-INN-05 | Attachment Handler | S | Receive attachments, check them, and store them in attachment storage. Rules pending. | FR-SUB-008; PD-09, PD-61 |
| U-INN-06 | Innovation Record Store | R | Read and write the innovation record, including current status. | FR-SUB-004, FR-SUB-005 |
| U-INN-07 | Innovation Viewer | S | Provide My Innovations and record views within the user's scope. | FR-SUB-009 |
| U-INN-08 | Resubmission Service | S | Accept a changed submission after a modification request and return it for review. | FR-SUB-010 |

### 1.4 MOD-03 Approval

*Component: APP-06. Requirements: FR-APR-001 to 010.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-APR-01 | Pending Approval Lister | S | List submissions of the Tower Lead's tower that have no decision. | FR-APR-001 |
| U-APR-02 | Review Viewer | S | Show submission details and attachments with the decision options. | FR-APR-002 |
| U-APR-03 | Decision Handler | H | Receive the decision request. | FR-APR-003 |
| U-APR-04 | Decision Service | S | Run the decision use case in one transaction (Section 7). | FR-APR-003 to 007 |
| U-APR-05 | Decision Authoriser | D | Check that the user is the Tower Lead of the innovation's tower. | FR-APR-004 |
| U-APR-06 | Conflict Guard | D | Refuse a second decision on the same submission version. | FR-APR-010; RULE-APR-07 |
| U-APR-07 | Approval History Recorder | R | Write the approval history record. It cannot be changed. | FR-APR-009; RULE-APR-04 |

### 1.5 MOD-04 Assignment

*Component: APP-07. Requirements: FR-ASN-001 to 008.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-ASN-01 | Assignment Handler | H | Receive assign and reassign requests. | FR-ASN-001, FR-ASN-006 |
| U-ASN-02 | Assignment Service | S | Run the assignment use case in one transaction (Section 8). | FR-ASN-001 to 005 |
| U-ASN-03 | Assignee Validator | D | Check that the assignee is allowed (active user; team and tower rules pending). | FR-ASN-003; RULE-ASN-05; PD-17, PD-51 |
| U-ASN-04 | Assignment Recorder | R | Write the assignment record and keep the history. | FR-ASN-004; RULE-ASN-06 |
| U-ASN-05 | Reassignment Service | S | Change an assignment and record previous and new assignee. | FR-ASN-006 |
| U-ASN-06 | Assignment Viewer | S | Show assigned innovations to the assignee and to monitoring roles. | FR-ASN-007 |

### 1.6 MOD-05 Progress Tracking

*Component: APP-09. Requirements: FR-PRG-001 to 011.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-PRG-01 | Progress Handler | H | Receive progress, submit-for-review, and final-review requests. | FR-PRG-001, 007, 008 |
| U-PRG-02 | Progress Update Service | S | Run the progress update use case (Section 9.1). | FR-PRG-001 to 006 |
| U-PRG-03 | Progress Validator | D | Check the progress value and the update rights. | FR-PRG-004, FR-PRG-005 |
| U-PRG-04 | Progress Recorder | R | Write each update as a separate record and the last update date. | FR-PRG-003, FR-PRG-006 |
| U-PRG-05 | Review Submission Service | S | Set the status to Submitted for Review (Section 9.2). | FR-PRG-007 |
| U-PRG-06 | Final Review Service | S | Verify and set Completed (Section 9.3). | FR-PRG-008 |
| U-PRG-07 | Progress Viewer | S | Provide team progress and monitoring views within scope. | FR-PRG-002, 010, 011 |

### 1.7 SUP-01 Deadline Management

*Component: APP-08. Requirements: FR-DLN-001 to 008.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-DLN-01 | Target Date Service | S | Set and change the target completion date. | FR-DLN-001, FR-DLN-003 |
| U-DLN-02 | Date Validator | D | Check that the date is a valid calendar date. Other date rules pending. | FR-DLN-002; RULE-DLN-06; PD-25 |
| U-DLN-03 | Extension Request Service | S | Record an extension request from the assignee. | FR-DLN-006; RULE-DLN-07 |
| U-DLN-04 | Extension Decision Service | S | Record the decision and update the date. Who decides is pending. | FR-DLN-007; PD-11 |
| U-DLN-05 | Date History Recorder | R | Keep previous dates and extension decisions. | RULE-DLN-08 |
| U-DLN-06 | Overdue Detector | J | Find innovations past the target date and not completed. Publish `InnovationOverdue`. | FR-DLN-004, FR-DLN-005 |

### 1.8 MOD-06 Notification and MOD-07 Escalation (Notification Engine)

*Components: NE-01 to NE-10, APP-14, BG-01 to BG-03. Requirements: FR-NTF-001 to 018, FR-ESC-001 to 010.*

| Component | Internal Parts (Units) | Layer | Responsibility |
|---|---|---|---|
| NE-01 | (a) Schedule Planner, (b) Cancellation Handler | J | (a) Create planned notifications from events and rules. (b) Update or cancel them. |
| NE-02 | (a) Rule Reader, (b) Rule Configuration Service | S | Serve and maintain the reminder and escalation rules set by the Super Admin. |
| NE-03 | Pre-Send Checker | D | Run the six checks and apply the policy points. |
| NE-04 | (a) Recipient Resolver, (b) Template Builder | S | Find the recipient and contact, check consent and contact hours (pending), build the message with minimum data. |
| NE-05 | WhatsApp Adapter | I | Send a WhatsApp message through EXT-01 and return the result. |
| NE-06 | Email Adapter | I | Send an email through EXT-02 and return the result. |
| NE-07 | Voice Adapter | I | Place an automated call through EXT-03 and return the result. |
| NE-08 | Retry Manager | S | Apply the retry rules. Rules pending. |
| NE-09 | (a) Overdue Event Consumer, (b) Escalation Builder | J | Create and send the escalation for an overdue innovation. |
| NE-10 | Notification Logger | R | Record every attempt, skip, cancellation, and outcome with the reason. |
| APP-14 | Provider Callback Endpoint | H | Receive delivery status from providers and update the record. |
| BG-01 | Scheduler | J | Start the due-notification pickup, the overdue check, and other periodic jobs. |
| BG-02 | Task Queue | – | Hold jobs for workers. Product pending (PD-60). |
| BG-03 | Background Workers | J | Run jobs outside the user-facing application. |

### 1.9 MOD-08 Dashboard and Reporting

*Component: APP-10. Requirements: FR-DSH-001 to 010, FR-RPT-001 to 011.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-RPT-01 | Dashboard Query Service | S | Provide the dashboard measures for the user's role. | FR-DSH-001 to 010 |
| U-RPT-02 | Report Service | S | Produce the standard reports. Parameters and formats pending. | FR-RPT-001 to 007; PD-14 |
| U-RPT-03 | Notification History Viewer | S | List notification and escalation history within scope. | FR-RPT-008 to 011 |
| U-RPT-04 | Scope Filter | D | Limit every result to the user's permitted scope. | FR-RPT-006, FR-RPT-010 |
| U-RPT-05 | Read Access | R | Read-only access to the data of other modules. | A-85 |

### 1.10 MOD-09 Audit Log

*Component: APP-11. Requirements: FR-AUD-001 to 004.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-AUD-01 | Audit Event Subscriber | J | Receive domain events and create audit entries. | FR-AUD-001; A-87 |
| U-AUD-02 | Audit Direct Writer | S | Create entries for actions that publish no event (sign-in, configuration changes). | NFR-SEC-013 |
| U-AUD-03 | Audit Store | R | Append entries. No edit or delete. | FR-AUD-002; NFR-AUD-003 |
| U-AUD-04 | Audit Search Service | S | Search and filter entries for authorised users. | FR-AUD-003; NFR-AUD-006 |

### 1.11 SUP-02 Platform Services

*Components: APP-01, APP-12, APP-13.*

| Unit ID | Unit | Layer | Responsibility | Requirements |
|---|---|---|---|---|
| U-PLT-01 | Request Pipeline | H | Apply the same steps to every request (Section 3.1). | APP-01; A-91 |
| U-PLT-02 | Status Transition Checker | D | Decide whether a status change is allowed. Status model pending. | APP-12; PD-05 |
| U-PLT-03 | Event Recorder | R | Store a domain event in the same transaction as the data change. | A-71; NFR-REL-002 |
| U-PLT-04 | Event Dispatcher | J | Pass stored events to the consumers and mark them delivered. | APP-13; A-93 |
| U-PLT-05 | Error Mapper | H | Turn an internal error into a safe message and a log record. | NFR-REL-008 |

---

## 2. Responsibilities of Each Module

This section states what each module is responsible for, what it must **not** do, and what it depends on. The boundaries support the single-owner principle (A-85).

| Module | Responsible For | Must Not | Depends On |
|---|---|---|---|
| MOD-01 Employee and Organisation | Login, session, role and scope decisions, users, towers, tower-employee links, Tower Leads, contact data. | Contain any innovation business rule. Show or enforce access only in the screen (GAR-02). | Credential source (pending PD-20), employee data source (pending PD-64). |
| MOD-02 Innovation Management | The innovation record: submission, validation, Innovation ID, initial status, attachments, resubmission, owner views. | Decide approval or assignment. Change status outside the allowed changes of U-PLT-02. | MOD-01 (identity, tower), U-PLT-02, DAT-02. |
| MOD-03 Approval | Decisions by the Tower Lead, approval history, conflict prevention. | Change assignment or progress. Let any user except the authorised Tower Lead decide. | MOD-01, MOD-02, U-PLT-02. |
| MOD-04 Assignment | Assignment records, changes of assignment, starting follow-up through events. | Assign an innovation that is not approved. Send notifications itself. | MOD-01, MOD-02, SUP-01, U-PLT-02. |
| MOD-05 Progress Tracking | Progress records, last update date, submit for review, final review, completion. | Mark an innovation Completed on progress alone (RULE-PRG-08, RULE-CMP-06). | MOD-01, MOD-02, MOD-04, U-PLT-02. |
| SUP-01 Deadline Management | Target dates, extension requests, overdue detection. | Send notifications itself. | MOD-02, MOD-04, MOD-01. |
| MOD-06 Notification | Planning, checking, sending, retrying, logging, cancelling notifications. Reminder rule maintenance. | Run only while a user is logged in. Send the same notification twice. Contain provider details outside adapters. | Events from MOD-01, MOD-04, MOD-05, SUP-01; read access to MOD-02, MOD-04, MOD-05, SUP-01; providers. |
| MOD-07 Escalation | Escalation of overdue innovations, escalation records, stopping on completion. | Escalate a completed innovation. Use a provider directly. | SUP-01 (overdue event), NE-02, NE-03, adapters, NE-10. |
| MOD-08 Dashboard and Reporting | Dashboards, reports, notification history views. | Change business data. Show data outside the user's scope. | Read access to all modules. |
| MOD-09 Audit Log | Audit entries, protection, search. | Allow edit or delete of entries by any user, including Super Admin (NFR-AUD-003). | Domain events, direct calls. |
| SUP-02 Platform Services | Request pipeline, status change checks, event recording and delivery, error mapping. | Contain business rules of one module. | MOD-01 (identity, permission). |

---

## 3. Main Processing Steps

Three kinds of processing exist: **user requests**, **background jobs**, and **event handling**. Each follows a fixed pattern so that behaviour is the same in every module (A-91).

### 3.1 Standard Request Processing

*Source: `system_architecture.md` Sections 5.4, 5.7, 7.3*

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-PLT-01 | Receive the request and attach a correlation ID so that all logs of one request can be joined. | NFR-MNT-007; `system_architecture.md` §5.4 | Derived |
| 2 | APP-02 (U-AUT-03) | Validate the session. If it is missing or expired, stop with an authentication error. | NFR-SEC-001; FR-AUTH-003 | Stated |
| 3 | APP-03 (U-ACL-01) | Check that the role has the permission for the action. If not, stop with an access denied error and log the event. | GAR-01, GAR-02; NFR-SEC-002 | Stated |
| 4 | API handler | Check the format of the input (types, required fields, lengths). If invalid, stop with a validation error. | NFR-SEC-010 | Derived |
| 5 | U-PLT-01 | For a state-changing request, ignore a repeat of the same request. | `system_architecture.md` §5.4; A-96 | Proposed |
| 6 | Application service | Resolve the data scope (U-ACL-02) and load only records in scope. | FR-AUTH-004, FR-AUTH-005 | Stated |
| 7 | Domain rules (U-PLT-02 and module rules) | Check the business rules and that the status change is allowed. If not, stop with a business rule error. | APP-12 | Stated (concept); status model pending |
| 8 | Application service | In **one transaction**: save the data change, the history record, and the domain event. If any part fails, nothing is saved. | NFR-REL-007; A-71 | Derived |
| 9 | U-PLT-04 | After the commit, deliver the event to its consumers. | A-93 | Proposed |
| 10 | U-PLT-01 | Return the result or a safe error message. | NFR-REL-008 | Derived |

```mermaid
flowchart TD
    A["Receive request and set correlation ID"] --> B{"Valid session?"}
    B -->|No| E1["Authentication error"]
    B -->|Yes| C{"Role has permission?"}
    C -->|No| E2["Access denied and security log"]
    C -->|Yes| D{"Input format valid?"}
    D -->|No| E3["Validation error"]
    D -->|Yes| F{"Repeat of an earlier request?"}
    F -->|Yes| R0["Return the earlier result"]
    F -->|No| G["Resolve data scope and load records"]
    G --> H{"Business rules and status change allowed?"}
    H -->|No| E4["Business rule error"]
    H -->|Yes| I["Start transaction"]
    I --> J["Save data, history record, and event"]
    J --> K{"All saved?"}
    K -->|No| E5["Roll back and return error"]
    K -->|Yes| L["Commit"]
    L --> M["Deliver event after commit"]
    M --> N["Return result"]
```

*Whether the audit entry is written inside the same transaction or from the stored event is pending clarification (PD-69).*

### 3.2 Standard Background Job Processing

*Source: PDF §5.4; `system_architecture.md` Section 10*

| Step | Unit | Action |
|---|---|---|
| 1 | BG-01 Scheduler | Start a job at its time. How often each repeated job runs is pending (PD-26). The schedule is kept in the database so that a restart loses nothing (NFR-REL-006). |
| 2 | Job | Find the items to process (for example, due planned notifications or innovations past their target date). |
| 3 | BG-02 Task Queue | Queue one task per item. |
| 4 | BG-03 Worker | Take one task. Only one worker takes a given item (A-101). |
| 5 | Worker | Run the work. The action must be **repeatable without harm**: running it twice must not send a notification twice (NFR-REL-003). |
| 6 | Worker | Record the result. On failure, retry or mark the item failed under the rules for that job, and report it. Retry rules are pending (PD-13). |
| 7 | Monitoring | Record queue size, delays, and failures (INF-01; NFR-AVL-006). |

The job catalogue is in `system_architecture.md` Section 10.3. The jobs are: due notification pickup, notification dispatch, retry, overdue detection, escalation, schedule update, event delivery, retention and cleanup (pending, PD-19), and long reports (pending, PD-14).

### 3.3 Standard Event Handling

*Source: `system_architecture.md` Section 5.5; A-71*

| Step | Unit | Action |
|---|---|---|
| 1 | Publishing module | Store the event with the data change in the same transaction. |
| 2 | U-PLT-04 Event Dispatcher | Find stored events not yet delivered and pass each to its consumers (Section 12.2 and HLD Section 12.3 list them). |
| 3 | Consumer | Handle the event. A consumer that receives the same event twice ignores the repeat (idempotent). |
| 4 | U-PLT-04 | Mark the event delivered for that consumer. If the consumer fails, deliver again later. |
| 5 | Monitoring | Report events that stay undelivered. The alert recipient is pending (PD-40). |

Event delivery is **at least once**, so consumers must tolerate repeats (A-93).

---

## 4. Internal Component Interactions

### 4.1 Interaction Rules

*Source: HLD Section 12.1; A-84, A-85*

| Rule | Description |
|---|---|
| Call direction | Handler → application service → domain rules and data access. A lower layer never calls a higher layer. |
| Calls across modules | A service calls another module only through that module's defined interface, never its data. |
| Data ownership | Only the owning module writes its data (HLD Section 13.3). MOD-08 reads only. |
| Status changes | Made only through allowed changes checked by U-PLT-02. Which module performs the write is decided at implementation (A-85). |
| Events for follow-on work | Notification, escalation, and audit react to events. They are not called inside the user's request (A-84). |
| Providers | Only the channel adapters (NE-05 to NE-07) call providers. |
| Background | Workers are separate from the user-facing application (A-72). |

### 4.2 Interaction by Use Case

| Use Case | Units Involved, in Order |
|---|---|
| Login | U-AUT-01 → U-AUT-04 → U-AUT-02 → U-AUT-03 → U-AUD-02 |
| Submit innovation | U-PLT-01 → U-ACL-01 → U-INN-01 → U-INN-02 → U-INN-03 → U-INN-04 → U-INN-05 → U-INN-06 → U-PLT-03 → U-PLT-04 → U-AUD-01 |
| Approval decision | U-PLT-01 → U-ACL-01 → U-APR-03 → U-APR-04 → U-APR-05 → U-APR-06 → U-PLT-02 → U-APR-07 → U-INN-06 (status) → U-PLT-03 → U-AUD-01 |
| Assignment | U-PLT-01 → U-ACL-01 → U-ASN-01 → U-ASN-02 → U-ASN-03 → U-DLN-01 → U-PLT-02 → U-ASN-04 → U-INN-06 (status) → U-PLT-03 → NE-01 (event) → U-AUD-01 |
| Progress update | U-PLT-01 → U-ACL-01 → U-PRG-01 → U-PRG-02 → U-PRG-03 → U-PLT-02 → U-PRG-04 → U-PLT-03 → U-AUD-01 |
| Completion | U-PRG-01 → U-PRG-06 → U-PLT-02 → U-PRG-04 → U-INN-06 (status) → U-PLT-03 → NE-01(b), NE-09, U-AUD-01 (events) |
| Notification dispatch | BG-01 → BG-02 → BG-03 → NE-03 → NE-04 → NE-05 to NE-07 → NE-10 (→ NE-08 on failure) |
| Overdue and escalation | BG-01 → U-DLN-06 → U-PLT-03 → NE-09 → NE-03 → NE-04 → NE-05 to NE-07 → NE-10 |
| Dashboard or report | U-PLT-01 → U-ACL-01 → U-RPT-01 or U-RPT-02 → U-RPT-04 → U-RPT-05 |

### 4.3 Transaction and Event Boundaries

| Use Case | Saved Together in One Transaction | Event Stored | Consumers |
|---|---|---|---|
| Submission | Innovation record, attachment records | `InnovationSubmitted` | MOD-09 |
| Resubmission | Changed record, status | Event pending (PD-71) | MOD-09 |
| Approval decision | Status, approval history | `InnovationApproved`, `InnovationRejected`, or `ModificationRequested` | MOD-09 |
| Assignment | Assignment record, target date, status | `InnovationAssigned` (and `DeadlineSet`) | NE-01, MOD-09 |
| Reassignment | New assignment record, history | `AssignmentChanged` | NE-01, MOD-09 |
| Progress update | Update record, last update date, current progress and status | `ProgressUpdated` | MOD-06 (check data), MOD-09 |
| Submit for review | Status | `SubmittedForReview` | MOD-09 |
| Completion | Status, completion date, verifier | `InnovationCompleted` | NE-01(b), NE-09, MOD-09 |
| Extension request / decision | Request or decision, date history | `ExtensionRequested`, `ExtensionDecided`, `DeadlineExtended` | NE-01, MOD-09 |
| Overdue detection | Overdue marking | `InnovationOverdue` | NE-09, MOD-09 |

**Points pending clarification**

- NFR-REL-007 names "assignment with scheduling" as an action that must be fully updated or unchanged, while A-71 creates planned notifications after the commit through an event. Whether the planned notifications are created inside the assignment transaction or after it is pending clarification (PD-70).
- Attachment files live outside the database (DAT-02). How a failed save of the record is matched with the stored file is pending (PD-61).
- Whether a notification may be sent between the moment an innovation is completed and the moment the cancellation event is handled is covered by the pre-send check (a), which reads the completed status at send time (A-99).

### 4.4 Internal Interaction Diagram

```mermaid
flowchart LR
    subgraph REQ["User Request Path"]
        PIPE["U-PLT-01 Request Pipeline"]
        AUTH["MOD-01 Authentication and Access Control"]
        SVC["Module Application Service"]
        RULES["U-PLT-02 Status Transition Checker"]
        STORE["Module Data Access"]
        EVR["U-PLT-03 Event Recorder"]
    end

    subgraph ASYNC["Event and Background Path"]
        DISP["U-PLT-04 Event Dispatcher"]
        AUD["MOD-09 Audit Log"]
        NE1["NE-01 Schedule Planner and Cancellation Handler"]
        NE9["NE-09 Escalation"]
        SCH["BG-01 Scheduler"]
        WRK["BG-03 Workers"]
        NE3["NE-03 Pre-Send Checker"]
        NE4["NE-04 Recipient and Template"]
        AD["NE-05 to NE-07 Adapters"]
        NE10["NE-10 Notification Logger"]
        NE8["NE-08 Retry Manager"]
    end

    DB[("Relational Database")]
    PRV["WhatsApp, Email, Voice providers"]

    PIPE --> AUTH
    PIPE --> SVC
    SVC --> RULES
    SVC --> STORE
    SVC --> EVR
    STORE --> DB
    EVR --> DB

    DB --> DISP
    DISP --> AUD
    DISP --> NE1
    DISP --> NE9
    NE1 --> DB

    SCH --> WRK
    WRK --> NE3
    NE3 --> NE4
    NE4 --> AD
    NE9 --> NE3
    AD --> PRV
    AD --> NE10
    AD --> NE8
    NE8 --> WRK
    NE10 --> DB
```

---

## 5. Authentication and Authorization Flow

### 5.1 Overview

*Source: `system_architecture.md` Section 7; `user_roles_and_permissions.md`*

Authentication confirms **who** the user is (APP-02). Authorization decides **what** the user may do (APP-03). Both run for **every request** (NFR-SEC-001, NFR-SEC-002). Access is checked in two places: the request pipeline (identity and permission) and the application service (data scope and, once decided, conflict of interest).

**Not confirmed (pending clarification):**

| Item | Status |
|---|---|
| Sign-in method: own credentials or company login (single sign-on) | Pending (PD-20, PD-04, PD-64) |
| Password rules, password reset, and account lockout details | Pending (PD-20) |
| JWT authentication mechanism | **CONFIRMED**; token lifetime, refresh, revocation and sign-in integration remain pending (PD-20) |
| Whether a user can hold more than one role | Pending (PD-42) |
| Whether the Super Admin can see business data | Pending (PD-43) |

If the organisation uses company login, only the credential check (U-AUT-02) changes. The rest of the flow stays the same.

### 5.2 Login Processing

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-AUT-01 | Receive the user name and credential. | FR-AUTH-001 | Stated |
| 2 | U-AUT-04 | Check whether the account or source is temporarily blocked. If blocked, refuse. | NFR-SEC-005 | Proposed (A-25) |
| 3 | U-AUT-02 | Check the credential. Passwords are never stored in readable form and never written to logs. | NFR-SEC-004 | Stated |
| 4 | U-ADM-01 | Check that the user is active. A deactivated user cannot log in. | GAR-08; FR-AUTH-009 | Derived |
| 5 | U-AUT-04 | On failure, count the attempt. On success, clear the count. | NFR-SEC-005 | Proposed (A-25) |
| 6 | U-AUT-03 | On success, read the user's role and start a time-limited session. | FR-AUTH-002; NFR-SEC-006 | Stated; mechanism pending |
| 7 | U-AUD-02 | Record the result (success or failure) with the user and time. | NFR-SEC-013 | Derived |
| 8 | U-AUT-01 | Return the role-based start page, or a failure message. | FR-AUTH-002 | Derived |

The failure message does not say whether the user name or the credential was wrong (A-94). Whether a blocked account shows a different message is pending clarification (PD-74).

```mermaid
sequenceDiagram
    autonumber
    actor U as User
    participant UI as Portal
    participant LH as Login Handler
    participant LK as Lockout Tracker
    participant CV as Credential Verifier
    participant UM as User and Role Manager
    participant SM as Session Manager
    participant AUD as Audit Direct Writer
    U->>UI: Enter credentials
    UI->>LH: Login request
    LH->>LK: Is the account blocked
    alt Blocked
        LK-->>LH: Blocked
        LH-->>UI: Safe failure message
    else Not blocked
        LH->>CV: Check credential
        CV-->>LH: Valid or not valid
        alt Not valid
            LH->>LK: Count failed attempt
            LH->>AUD: Record login failure
            LH-->>UI: Safe failure message
        else Valid
            LH->>UM: Is the user active and what is the role
            UM-->>LH: Active with role
            LH->>LK: Clear failed attempts
            LH->>SM: Start session
            SM-->>LH: Session
            LH->>AUD: Record login success
            LH-->>UI: Session and role-based start page
        end
    end
```

### 5.3 Session Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Active : Login succeeds
    Active --> Active : Request received - inactivity period restarts
    Active --> Expired : No request within the inactivity period
    Active --> Ended : User logs out
    Active --> Ended : User deactivated or role changed - pending PD-48
    Expired --> [*] : Next request needs a new login
    Ended --> [*]
```

The inactivity period is proposed as 30 minutes (A-24). Logout ends the session at once (NFR-SEC-006). What happens to a live session when a user is deactivated or changes role or tower is pending clarification (PD-48).

### 5.4 Authorization Processing (Every Request)

| Step | Check Point | Action | Source |
|---|---|---|---|
| 1 | Request pipeline (U-AUT-03) | Confirm the session and read the user's identity and role. | NFR-SEC-001 |
| 2 | Request pipeline (U-ACL-01) | Check that the role has the permission (PRM-xxx) for the requested action. **Deny by default.** A permission marked "?" in the matrix is **not allowed** until its decision is made. | GAR-01; `user_roles_and_permissions.md` §5.1 |
| 3 | Application service (U-ACL-02) | Resolve the data scope for the user and limit all reads and changes to it. | GAR-03 to GAR-06 |
| 4 | Application service | Apply rules that depend on the record, for example "only the Tower Lead of this tower may decide". Conflict-of-interest rules are applied once decided. | FR-APR-004; PD-47 |
| 5 | Application service | Record the acting role with the action. | GAR-11 |
| 6 | Pipeline | On refusal at any step, return a safe message and log the access denied event. | NFR-SEC-013 |

The menu of the portal is **not** an enforcement point. Hiding a menu item is never enough (GAR-02).

```mermaid
flowchart TD
    A["Request with session"] --> B{"Session valid?"}
    B -->|No| X1["Reject: authentication error"]
    B -->|Yes| C["Read user identity and role"]
    C --> D{"Permission granted for the role?"}
    D -->|"No or pending decision"| X2["Reject: access denied, write security log"]
    D -->|Yes| E["Resolve data scope"]
    E --> F{"Record inside the scope?"}
    F -->|No| X3["Reject: record not available - wording pending PD-74"]
    F -->|Yes| G{"Record-level rule satisfied?"}
    G -->|No| X4["Reject: not allowed for this record"]
    G -->|Yes| H["Run the use case"]
```

### 5.5 Data Scopes

*Source: `user_roles_and_permissions.md` Section 3; GAR-03 to GAR-06*

| Role | Scope Applied by U-ACL-02 | Notes |
|---|---|---|
| Employee | **own**: innovations the user submitted or is assigned to | Stated (GAR-04) |
| Tower Lead | **own tower** | Stated (GAR-03). A tower with no, several, or an absent Tower Lead is pending (PD-32). |
| Innovation Manager | All towers | Stated (GAR-05). Screens pending (PD-41). |
| Project Manager | **assigned**: innovations linked to the Project Manager | Link method pending (PD-46). |
| Management | Consolidated dashboards and reports | Access to individual records pending (PD-44). |
| Super Admin | Configuration functions | Access to business data pending (PD-43). |
| System (background workers) | Only the permissions the workers need | Stated (`system_architecture.md` §7.4) |

### 5.6 The System as an Actor

Background workers act as **System**, with their own service credentials and only the permissions they need (least privilege, NFR-SEC-003). Every action they take is recorded with the actor "System" (FR-AUD-001). Service credentials are kept in the configuration and secrets store (DAT-03), never in code or documents (NFR-SEC-009). The service-credential storage and rotation mechanism is pending technical design.

### 5.7 User and Role Administration

| Step | Unit | Action | Source |
|---|---|---|---|
| 1 | U-ACL-01 | Allow only the Super Admin (PRM-AUTH-02). A user cannot change their own role. | GAR-07 |
| 2 | U-ADM-01 | Create, change, or deactivate the user. Assign the role and, where needed, the tower. | FR-AUTH-009 |
| 3 | U-ADM-01 | On deactivation, publish `UserDeactivated`. Handling of open assignments and live sessions is pending. | PD-48 |
| 4 | U-AUD-02 | Record the change with old and new values. | GAR-09; NFR-AUD-002 |

---

## 6. Innovation Submission Processing

**Module:** MOD-02. **Requirements:** FR-SUB-001 to 011. **Permission:** PRM-SUB-01. **Rules:** RULE-SUB-01 to 08.

### 6.1 Trigger, Preconditions, and Result

| Item | Details |
|---|---|
| Trigger | A logged-in employee confirms the Submit Innovation form (PDF §4 Step 1). |
| Preconditions | Valid session; role Employee (whether other roles may submit is pending, PD-42). |
| Result | A saved innovation with a unique Innovation ID and the initial status, waiting for the Tower Lead's review (RULE-SUB-04). |

### 6.2 Processing Steps

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-PLT-01, U-ACL-01 | Run the standard request steps: session, permission, format. | Section 3.1 | Stated |
| 2 | U-INN-03 | Check the required data. At least the **title** and the **tower** are required. The full list of fields, required fields, and allowed values for Priority and Status is pending. | FR-SUB-002; RULE-SUB-09; PD-05 | Stated (title, tower); rest pending |
| 3 | U-INN-03 | Find the tower. The tower must exist. Whether the employee selects it or the system uses the employee's own tower is pending. An innovation belongs to one tower only. | FR-SUB-005; RULE-SUB-08; RULE-SUB-10; PD-10 | Proposed (one tower); selection pending |
| 4 | U-INN-03 | Handle duplicate or similar ideas. | RULE-SUB-14 | Pending (PD-49) |
| 5 | U-INN-05 | If attachments are given, check type, size, and number, then store the files in attachment storage. Not run by the system. Rules and scanning are pending. | FR-SUB-008; NFR-SEC-011; PD-09, PD-61 | Pending |
| 6 | U-INN-04 | Create the unique Innovation ID. It is never reused. The sample format INV-1001 is an example only. | FR-SUB-003; RULE-SUB-03; PD-05 | Stated (unique); format pending |
| 7 | U-INN-02 | Fill **Submitted By** from the session and **Submission Date** from the system clock. The employee cannot change them. | FR-SUB-004; RULE-SUB-06 | Proposed (RULE-SUB-06) |
| 8 | U-PLT-02 | Set the initial status (indicative: Submitted). | FR-SUB-007 | Stated; name indicative |
| 9 | U-INN-06, U-PLT-03 | In **one transaction**, save the innovation, the attachment records, and the `InnovationSubmitted` event. | NFR-REL-007; A-71 | Derived |
| 10 | U-INN-02 | Return the Innovation ID to the employee. | FR-SUB-003 | Derived |
| 11 | U-AUD-01 | The audit entry is created from the event (PD-69). | FR-AUD-001 | Derived |

The innovation now appears on the Tower Lead's Pending Approvals screen (FR-APR-001).

```mermaid
sequenceDiagram
    autonumber
    actor E as Employee
    participant UI as Employee Portal
    participant PIPE as Request Pipeline
    participant SH as Submission Service
    participant VAL as Submission Validator
    participant ATT as Attachment Handler
    participant IDG as Innovation ID Generator
    participant RULES as Status Transition Checker
    participant DB as Database
    participant EVT as Event Recorder
    participant AUD as Audit Log
    E->>UI: Fill and confirm the form
    UI->>PIPE: Submit request
    PIPE->>PIPE: Session, permission, format
    PIPE->>SH: Submit use case
    SH->>VAL: Check required data and tower
    alt Not valid
        VAL-->>SH: Problems list
        SH-->>UI: Validation messages and kept data
    else Valid
        opt Attachments given
            SH->>ATT: Check and store files
        end
        SH->>IDG: Create Innovation ID
        SH->>RULES: Initial status
        SH->>DB: Save innovation and attachment records
        SH->>EVT: Store InnovationSubmitted
        SH-->>UI: Innovation ID
        EVT-->>AUD: Event delivered later
    end
```

### 6.3 Resubmission After a Modification Request

*Source: FR-SUB-010; RULE-SUB-05*

| Step | Unit | Action | Status |
|---|---|---|---|
| 1 | U-INN-08 | The employee opens the returned innovation (status Modification Requested) and changes it. | Stated |
| 2 | U-ACL-01, U-ACL-02 | Allow only the submitter (PRM-SUB-03, scope own). | Stated |
| 3 | U-INN-03 | Validate the changed data as in Section 6.2. | Derived |
| 4 | U-PLT-02 | Allow the change only from Modification Requested. Set the status back to Submitted. | Stated; status names indicative |
| 5 | U-INN-06, U-PLT-03 | Save in one transaction. The innovation returns to the Tower Lead for a new decision, because a new decision is possible only after resubmission (RULE-APR-07). | Proposed |

**Pending clarification:** whether the Innovation ID stays the same and each version is kept (PD-68); which event is published (PD-71); whether the employee may edit or withdraw at other times (FR-SUB-011; PD-22); resubmission after a rejection (PD-07).

### 6.4 Failure Cases

| Failure | Handling |
|---|---|
| Required data missing or invalid | Nothing is saved. A clear message names each problem. The entered data is kept on screen (FR-SUB-006). |
| Attachment not accepted | The submission is not saved, or the attachment is refused alone. Which of the two is pending (PD-09). |
| Save fails | The transaction is rolled back. No ID is shown. The employee sees a safe message and can try again (NFR-REL-007). |
| Same submission sent twice | The repeat is ignored and the first result is returned (A-96). |

---

## 7. Approval Processing

**Module:** MOD-03. **Requirements:** FR-APR-001 to 010. **Permissions:** PRM-APR-xx. **Rules:** RULE-APR-01 to 08.

### 7.1 Trigger, Preconditions, and Result

| Item | Details |
|---|---|
| Trigger | The Tower Lead opens Pending Approvals, reviews a submission, and chooses a decision (PDF §4 Steps 2–3). |
| Preconditions | The innovation has the status Submitted and has no decision on its current version. The user is the Tower Lead of the innovation's tower. |
| Result | A recorded decision and a new status: Approved, Rejected, or Modification Requested. |

### 7.2 Processing Steps

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-APR-01 | List the submissions of the Tower Lead's own tower that have no decision. A review time limit and reminders to Tower Leads are not defined. | FR-APR-001; RULE-APR-13; PD-50 | Stated; time limit pending |
| 2 | U-APR-02 | Show the details and attachments with the three decision options. | FR-APR-002 | Stated |
| 3 | U-PLT-01, U-ACL-01 | Standard steps: session, permission, format. The decision must be one of **Approve**, **Reject**, **Request Modification**. | FR-APR-003 | Stated |
| 4 | U-APR-05 | Check that the user is the Tower Lead of the innovation's tower. Other roles that may decide are pending. A Tower Lead deciding on their own submission is pending. | FR-APR-004; RULE-APR-09; RULE-APR-12; PD-06, PD-47 | Stated (Tower Lead); rest pending |
| 5 | U-APR-06 | Check that the current version has no decision. If it has, refuse. | FR-APR-010; RULE-APR-07 | Proposed |
| 6 | U-PLT-02 | Check that the status change is allowed from the current status. | APP-12 | Stated |
| 7 | U-APR-04 | Check the comment. Whether a comment is allowed or required for each decision is pending. | FR-APR-008; PD-21 | Pending |
| 8 | U-APR-07, U-INN-06, U-PLT-03 | In **one transaction**, save the new status, the approval history (innovation, decision, decision maker, date and time), and the event. | FR-APR-009; RULE-APR-04, RULE-APR-06; NFR-REL-007 | Stated; fields Proposed |
| 9 | U-APR-04 | Return the result to the Tower Lead. | – | Derived |

### 7.3 Result by Decision

| Decision | New Status (Indicative) | Event | What Happens Next | Status |
|---|---|---|---|---|
| Approve | Approved | `InnovationApproved` | The innovation becomes available for assignment (FR-APR-005; RULE-APR-03). | Stated |
| Reject | Rejected | `InnovationRejected` | The review closes, and the decision is shown to the employee. The innovation does not go to assignment (RULE-APR-08). Whether the employee may resubmit is pending. | Stated; next step pending (PD-07) |
| Request Modification | Modification Requested | `ModificationRequested` | The innovation returns to the employee (FR-APR-007; RULE-APR-05). The employee changes and resubmits (Section 6.3). | Stated |

Whether the employee is told of the decision by a notification is pending (PD-28).

```mermaid
sequenceDiagram
    autonumber
    actor T as Tower Lead
    participant UI as Tower Lead Portal
    participant PIPE as Request Pipeline
    participant DS as Decision Service
    participant AU as Decision Authoriser
    participant CG as Conflict Guard
    participant RULES as Status Transition Checker
    participant DB as Database
    participant EVT as Event Recorder
    participant AUD as Audit Log
    T->>UI: Open Pending Approvals and review
    T->>UI: Choose a decision
    UI->>PIPE: Decision request
    PIPE->>PIPE: Session, permission, format
    PIPE->>DS: Decision use case
    DS->>AU: Is the user the Tower Lead of this tower
    alt Not authorised
        AU-->>DS: No
        DS-->>UI: Access denied
    else Authorised
        DS->>CG: Is the version still undecided
        alt Already decided
            CG-->>DS: Refuse
            DS-->>UI: Conflict message
        else Undecided
            DS->>RULES: Is the status change allowed
            DS->>DB: Save status and approval history
            DS->>EVT: Store decision event
            DS-->>UI: Decision recorded
            EVT-->>AUD: Event delivered later
        end
    end
```

### 7.4 Failure Cases

| Failure | Handling |
|---|---|
| A second Tower Lead or the same user decides again | The second request is refused with a conflict message. No data changes (FR-APR-010). |
| User is not the Tower Lead of the tower | Access denied and a security log entry (NFR-SEC-013). |
| Status is not Submitted | The business rule error "this innovation cannot be decided now". |
| Save fails | Roll back. Status and history stay unchanged (NFR-REL-007). |
| Tower has no Tower Lead, several, or an absent one | Pending clarification (PD-32). |

---

## 8. Assignment Processing

**Modules:** MOD-04 with SUP-01. **Requirements:** FR-ASN-001 to 008, FR-DLN-001 to 003. **Rules:** RULE-ASN-01 to 07, RULE-DLN-01 to 11.

### 8.1 Trigger, Preconditions, and Result

| Item | Details |
|---|---|
| Trigger | An authorised user assigns an approved innovation and gives a target completion date (PDF §4 Steps 4–5). |
| Preconditions | The innovation has the status Approved. The user is the Tower Lead of the innovation's tower. Other roles that may assign, and which role sets the date, are pending (PD-06). |
| Result | An assignment record, a target date, the status Assigned, and the follow-up started through an event. |

### 8.2 Processing Steps

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-ASN-06 | The Assign Innovation screen lists approved innovations of the Tower Lead's tower. | FR-ASN-001 | Stated |
| 2 | U-PLT-01, U-ACL-01 | Standard steps: session, permission, format. | Section 3.1 | Stated |
| 3 | U-ASN-02 | Check the control of who can assign. The Tower Lead is stated. Other roles are pending. | FR-ASN-002; RULE-ASN-04, RULE-ASN-08; PD-06 | Proposed; rest pending |
| 4 | U-PLT-02 | Check that the status is Approved. Only an approved innovation can be assigned. | FR-ASN-001; RULE-APR-03 | Stated |
| 5 | U-ASN-03 | Check the assignee: an employee or a team. The assignee must be an active user. Whether the assignee must belong to the same tower, may be the submitter or approver, and what a team is are pending. | FR-ASN-003; RULE-ASN-05; RULE-ASN-09, 10, 11; PD-17, PD-47, PD-51 | Proposed (active); rest pending |
| 6 | U-DLN-02 | Check that the target date is a valid calendar date. Whether a past date is allowed, any maximum or default duration, and the cut-off time are pending. | FR-DLN-001, FR-DLN-002; RULE-DLN-06; PD-25, PD-52 | Proposed; rest pending |
| 7 | U-ASN-04, U-DLN-01, U-INN-06, U-PLT-03 | In **one transaction**, save the assignment (innovation, assignee, assigned by, date and time), the target date, the status Assigned, and the event(s) `InnovationAssigned` and `DeadlineSet`. | FR-ASN-004, FR-ASN-005; RULE-ASN-02, RULE-ASN-07 | Stated; Proposed (status) |
| 8 | NE-01(a) | After the commit, the event starts the planned notifications (Section 10.2). Whether this happens inside the transaction is pending. | RULE-REM-10; PD-70 | Pending |
| 9 | U-ASN-06 | The innovation appears on the assignee's My Innovations. | FR-ASN-005, FR-ASN-007 | Stated |
| 10 | U-AUD-01 | The audit entry is created. | FR-AUD-001 | Derived |

```mermaid
sequenceDiagram
    autonumber
    actor T as Tower Lead
    participant PIPE as Request Pipeline
    participant AS as Assignment Service
    participant AV as Assignee Validator
    participant DL as Target Date Service
    participant RULES as Status Transition Checker
    participant DB as Database
    participant EVT as Event Recorder
    participant NE1 as Schedule Planner
    participant AUD as Audit Log
    T->>PIPE: Assign innovation with assignee and target date
    PIPE->>PIPE: Session, permission, format
    PIPE->>AS: Assignment use case
    AS->>RULES: Is the innovation Approved
    AS->>AV: Is the assignee allowed
    AS->>DL: Is the target date valid
    alt Any check fails
        AS-->>T: Message naming the problem
    else All checks pass
        AS->>DB: Save assignment, target date, and status Assigned
        AS->>EVT: Store InnovationAssigned and DeadlineSet
        AS-->>T: Assignment recorded
        EVT-->>NE1: Event delivered
        NE1->>DB: Create planned notifications from reminder rules
        EVT-->>AUD: Event delivered
    end
```

### 8.3 Reassignment

*Source: FR-ASN-006; RULE-ASN-03, RULE-ASN-06*

| Step | Unit | Action | Status |
|---|---|---|---|
| 1 | U-ASN-05 | An authorised manager selects a new employee or team for an assigned innovation. The roles that may reassign are pending. | Stated; roles pending (PD-06) |
| 2 | U-ASN-03 | Validate the new assignee as in Section 8.2 step 5. | Derived |
| 3 | U-ASN-04, U-PLT-03 | In one transaction, record previous assignee, new assignee, who changed it, and when. Store `AssignmentChanged`. | Proposed (RULE-ASN-06) |
| 4 | NE-01 | React to the event. What happens to the previous assignee's remaining reminders and to the new assignee's schedule is a policy point. | Pending (PD-12; RULE-REM-17, RULE-CAN-10) |

What happens to assignments when the assignee changes role or tower, leaves, or is deactivated is pending (PD-48).

### 8.4 Target Date Change and Extension Handling

*Source: FR-DLN-006 to 008; RULE-DLN-05, RULE-DLN-07 to 09. The PDF names extensions but gives no process (PD-11).*

| Step | Unit | Action | Status |
|---|---|---|---|
| 1 | U-DLN-03 | The assignee submits an extension request for an innovation assigned to them. The request is saved with status "pending". Event `ExtensionRequested`. | Proposed (RULE-DLN-07) |
| 2 | U-DLN-04 | An authorised user decides. **Who decides, whether a reason is required, and how many extensions are allowed are pending.** Event `ExtensionDecided`. | Pending (PD-11, PD-06) |
| 3 | U-DLN-04, U-DLN-05 | If extended, update the target date and keep the previous date and the decision. Event `DeadlineExtended`. | Proposed (RULE-DLN-08) |
| 4 | NE-01, NE-03 | Later reminders and escalation checks use the new date. The action on existing planned notifications is a policy point. | Proposed (RULE-DLN-09); action pending (PD-12) |
| 5 | U-DLN-04 | If refused, what happens next is not defined. | Pending clarification (PD-11) |
| 6 | U-DLN-06 | While an extension request is pending, whether escalation and reminders continue or wait is a policy point. | Pending (PD-12; RULE-ESC-11) |

### 8.5 Failure Cases

| Failure | Handling |
|---|---|
| Innovation not Approved | Business rule error. No data changes. |
| Assignee not allowed (inactive or not found) | Message naming the problem. Nothing saved. |
| Target date missing or invalid | Message. An assigned innovation must have a target date (RULE-DLN-01). |
| Save fails | Roll back. No assignment, no date, no event (NFR-REL-007). |
| Two users assign at the same time | The second request finds the status already Assigned and is refused by the status check. |

---

## 9. Progress Update Processing

**Module:** MOD-05. **Requirements:** FR-PRG-001 to 011. **Rules:** RULE-PRG-01 to 09, RULE-CMP-01 to 08.

### 9.1 Progress Update

| Item | Details |
|---|---|
| Trigger | The assignee opens Update Progress and submits an update (PDF §4 Step 6). |
| Preconditions | The innovation is assigned to the user, is not Completed, and the status allows updates. Updates are accepted while the innovation is Overdue (RULE-PRG-09, proposed). Team assignments are pending (PD-17). |
| Result | A new update record, the last update date, and the current progress and status. |

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-PLT-01, U-ACL-01, U-ACL-02 | Standard steps. Only the assignee may update (scope: assigned). Others can only view. | FR-PRG-004; RULE-PRG-01 | Stated |
| 2 | U-PRG-03 | Check the progress value: a number from **0 to 100**. Whether progress may decrease, whether a comment or attachment is required, and whether a frequency applies are pending. | FR-PRG-005; RULE-PRG-05; RULE-PRG-10, 11; PD-23 | Proposed (0–100); rest pending |
| 3 | U-PLT-02 | Check that the status allows the update. The first update moves the innovation from Assigned to In Progress (indicative). | Section 15.2 | Proposed |
| 4 | U-PRG-04, U-INN-06, U-PLT-03 | In **one transaction**, save a **new** update record (innovation, value, person, date and time), the last update date, the current progress and status, and the event `ProgressUpdated`. Earlier updates are never overwritten. | FR-PRG-003, FR-PRG-006; RULE-PRG-06, RULE-PRG-07 | Stated; Proposed |
| 5 | U-PRG-02 | Return the updated status and progress. | FR-PRG-002 | Stated |
| 6 | NE-03 | At the next due notification, the pre-send check (b) reads the last update date. The action is a policy point. | RULE-PRG-04; PD-12 | Pending |
| 7 | U-AUD-01 | The audit entry is created. | FR-AUD-001 | Derived |

Reaching 100% does **not** complete the innovation (RULE-PRG-08).

### 9.2 Submit for Review

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-PRG-05 | The assignee uses **Submit for Review**. Allowed only for the assignee. Whether 100% is required first is pending. | FR-PRG-007; RULE-CMP-01; PD-23 | Stated; rule pending |
| 2 | U-PLT-02 | Check the status. An overdue innovation can still be submitted (RULE-CMP-08, proposed). | RULE-CMP-08 | Proposed |
| 3 | U-PRG-04, U-INN-06, U-PLT-03 | In one transaction, set the status to Submitted for Review and store `SubmittedForReview`. | FR-PRG-007 | Stated |
| 4 | – | Whether the reviewing manager is notified is pending. | PD-28 | Pending |

### 9.3 Final Review and Completion

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | U-PRG-06, U-ACL-01 | The authorised manager opens the work submitted for review. **The role that performs the final review is pending.** | FR-PRG-008; RULE-CMP-09; PD-06 | Stated; role pending |
| 2 | U-PRG-06 | The manager verifies the implementation. The evidence or criteria needed are pending. | RULE-CMP-02; RULE-CMP-11; PD-53 | Stated; criteria pending |
| 3 | U-PLT-02 | If verified, set the status Completed. An innovation is Completed only when the manager marks it so. | RULE-CMP-06 | Proposed |
| 4 | U-PRG-04, U-INN-06, U-PLT-03 | In **one transaction**, save the status Completed, the completion date, and who verified, and store `InnovationCompleted`. | RULE-CMP-07; NFR-REL-007 | Proposed |
| 5 | NE-01(b), NE-09 | The event cancels all planned notifications, pending escalations, and pending retries, each with a log entry and reason. | RULE-CAN-01, RULE-CAN-03, RULE-CAN-04, RULE-ESC-05 | Stated; Proposed |
| 6 | U-PRG-06 | The innovation is closed. | RULE-CMP-05 | Stated |
| 7 | – | If the manager is **not** satisfied, the PDF does not say what happens: return to the employee, with which status, and whether reminders restart. | FR-PRG-009; RULE-CMP-10; RULE-CAN-11; PD-08 | **Pending clarification** |

Reopening a completed or closed innovation and editing a completed innovation are pending (PD-54, PD-22). Whether completion after the target date is reported as late is pending (PD-14).

```mermaid
sequenceDiagram
    autonumber
    actor EMP as Employee
    actor MGR as Manager - role pending
    participant PIPE as Request Pipeline
    participant PRG as Progress Services
    participant RULES as Status Transition Checker
    participant DB as Database
    participant EVT as Event Recorder
    participant NE as Notification Engine
    participant ESC as Escalation
    participant AUD as Audit Log
    EMP->>PIPE: Update progress
    PIPE->>PRG: Progress update use case
    PRG->>RULES: Status allows update
    PRG->>DB: Save update record, last update date, status
    PRG->>EVT: Store ProgressUpdated
    EMP->>PIPE: Submit for review
    PIPE->>PRG: Review submission use case
    PRG->>DB: Save status Submitted for Review
    PRG->>EVT: Store SubmittedForReview
    MGR->>PIPE: Verify and mark Completed
    PIPE->>PRG: Final review use case
    PRG->>RULES: Is Completed allowed
    PRG->>DB: Save Completed, completion date, verifier
    PRG->>EVT: Store InnovationCompleted
    EVT-->>NE: Cancel planned notifications and retries
    EVT-->>ESC: Cancel pending escalations
    EVT-->>AUD: Audit entries
```

### 9.4 Failure Cases

| Failure | Handling |
|---|---|
| Value outside 0 to 100 or not a number | Not saved. Clear message. |
| User is not the assignee | Access denied. Others can view only. |
| Innovation already Completed | Business rule error. No further updates. |
| Save fails | Roll back. The last update date and status stay unchanged. |
| Final review requested by an unauthorised user | Access denied and security log entry. |

---

## 10. Notification Processing

**Module:** MOD-06 (Automated Follow-up Engine). **Requirements:** FR-NTF-001 to 018. **Rules:** RULE-REM-01 to 25, RULE-CAN-01 to 14. **Source:** PDF §5.

The engine works in the background and does not need a logged-in user (RULE-REM-02). The reminder schedule in PDF §5.2 (Day 1 to Day 16) is an **example only**. Real intervals, notification types, channels, and recipients are set by the Super Admin (RULE-REM-03).

### 10.1 Processing Stages

| Stage | Name | Units | Trigger |
|---|---|---|---|
| A | Planning | NE-01(a), NE-02(a) | Events `InnovationAssigned`, `AssignmentChanged`, `DeadlineSet`, `DeadlineExtended` |
| B | Pickup | BG-01, BG-02 | Scheduler run |
| C | Dispatch | BG-03, NE-03, NE-04, NE-05 to NE-07 | A queued due notification |
| D | Recording | NE-10 | Every outcome |
| E | Retry | NE-08 | A failed send |
| F | Delivery status | APP-14 | Provider callback |
| G | Cancellation | NE-01(b) | `InnovationCompleted` and other events |

### 10.2 Stage A – Planning

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | NE-01(a) | Receive the event. Ignore a repeat of an event already handled. | A-93 | Proposed |
| 2 | NE-01(a) | Check that the innovation has **both an assignee and a target date**. No reminders are created for a rejected or unassigned innovation. | RULE-REM-10; RULE-CAN-06 | Proposed |
| 3 | NE-02(a) | Read the applicable reminder rules. Whether rules are the same for all innovations or differ by tower, priority, or innovation is pending. | FR-NTF-009; RULE-REM-18; PD-29 | Pending |
| 4 | NE-01(a) | Work out the due time of each rule step. "Day n" is counted from the assignment date. Weekends and holidays, and the time zone for deadlines, are pending. Times are stored in UTC. | RULE-REM-09, RULE-REM-13; RULE-DLN-15, 16; A-12, A-29; PD-29, PD-16 | Proposed; rest pending |
| 5 | NE-01(a) | Create one **planned notification** per step with the unique key (innovation and rule step), the recipient, the channel, the due time, and the status Planned. | `system_architecture.md` §8.4; NFR-REL-003 | Derived |
| 6 | NE-01(a) | For a changed deadline or assignment, update or replace the planned notifications. The action is a policy point. | RULE-REM-15, RULE-REM-17; PD-12 | Pending |

**Pending clarification:** what to do with a rule step whose due time has already passed, or when the target date is shorter than the rule schedule (PD-72); whether a changed or deactivated rule affects notifications already planned (PD-73); reminder scope for a team assignment (PD-17).

### 10.3 Stages B and C – Pickup and Dispatch

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | BG-01 | Find planned notifications whose due time has come. How often this runs is pending. The proposed target is that sending starts within 5 minutes of the due time for at least 99% of notifications. | NFR-PRF-005; A-18; PD-26 | Proposed |
| 2 | BG-02 | Queue one task per due notification. The queue product is pending. | PD-60 | Pending |
| 3 | BG-03 | A worker takes one task and claims the item. If the worker stops, another worker takes the item later (time-limited claim). | NFR-REL-006; A-101 | Proposed |
| 4 | NE-03 | Run the six pre-send checks (Section 10.4). | RULE-REM-04 | Stated |
| 5 | NE-04(a) | Find the recipient and the contact for the channel. Check consent and contact hours. | RULE-REM-20; NFR-PRV-004 | Pending (PD-16) |
| 6 | NE-04(b) | Build the message with the minimum data. | RULE-REM-11 | Proposed |
| 7 | NE-05 / NE-06 / NE-07 | Send through the adapter of the channel. | FR-NTF-004 to 006 | Stated |
| 8 | NE-10 | Record the result. | FR-NTF-017 | Stated |
| 9 | NE-08 | If the send failed, apply the retry rules (Section 10.7). | FR-NTF-018 | Stated; rules pending |

```mermaid
sequenceDiagram
    autonumber
    participant SCH as Scheduler
    participant Q as Task Queue
    participant W as Worker
    participant CHK as Pre-Send Checker
    participant RES as Recipient and Template
    participant AD as Channel Adapter
    participant PRV as Provider
    participant LOG as Notification Logger
    participant RTY as Retry Manager
    participant DB as Database
    SCH->>DB: Find due planned notifications
    SCH->>Q: Queue each due item
    Q->>W: One item
    W->>DB: Claim the item
    W->>CHK: Run the six checks
    CHK->>DB: Read status, progress date, deadline, requests, assignment, log
    alt Not allowed to send
        CHK-->>W: Skip or cancel with reason
        W->>LOG: Record result and reason
    else Allowed
        W->>RES: Resolve recipient, consent, contact hours, message
        alt Recipient not reachable - rule pending PD-16
            RES-->>W: Not reachable
            W->>LOG: Record skip with reason
        else Reachable
            W->>AD: Send message
            AD->>PRV: Provider request
            PRV-->>AD: Accepted, failed, or unknown
            AD-->>W: Result
            W->>LOG: Record result
            opt Failed
                W->>RTY: Apply retry rules
                RTY->>Q: Queue a retry or mark Failed
            end
        end
    end
```

### 10.4 Stage C – The Six Pre-Send Checks

*Source: PDF §5.3; RULE-REM-04; `system_architecture.md` Section 8.5*

| Check | Data Read | Owner of the Data | Action | Status |
|---|---|---|---|---|
| (a) Is the innovation already completed? | Innovation status | MOD-02 | **Stop.** All pending reminders are cancelled. | Stated (RULE-CAN-01) |
| (b) Has the employee updated progress? | Last update date | MOD-05 | Not defined: send, skip, or delay. | Pending (PD-12; RULE-REM-14) |
| (c) Has the deadline been extended? | Target date and history | SUP-01 | Not defined: recalculate or cancel remaining. | Pending (PD-12; RULE-REM-15) |
| (d) Is an extension request pending? | Extension requests | SUP-01 | Not defined: hold or continue. | Pending (PD-12; RULE-REM-16) |
| (e) Has the manager changed the assignment? | Assignment history | MOD-04 | Not defined: stop for the previous assignee, schedule for the new one. | Pending (PD-12; RULE-REM-17) |
| (f) Has the notification already been sent? | Notification log and planned status | MOD-06 | **Do not send again.** | Stated (RULE-REM-05) |

For checks (b) to (e) the engine keeps a **policy point**. Until PD-12 is decided, the design does not choose an action. The order in which the checks run, and whether the status is read again immediately before the provider call, are pending clarification (PD-76). Check (a) is the safety net for a notification that falls due between completion and the handling of the cancellation event (A-99).

### 10.5 Stage C – Recipient and Message

| Item | Processing | Status |
|---|---|---|
| Recipient of a reminder | The assigned employee (PDF §5.2 example). | Stated (example); team assignment pending (PD-17) |
| Recipient of the manager alert | The manager. Which role is pending. | Pending (PD-06; RULE-REM-25) |
| Contact for the channel | Read from contact data (U-ADM-03). A missing or invalid number or address: skip, use another channel, or alert an administrator. | Pending (FR-NTF-013; PD-16) |
| Consent and contact hours | WhatsApp and phone calls are sent only to recipients who have consented and inside permitted hours. The rules are not defined. | Pending (NFR-PRV-004; PD-16) |
| Message content | Only Innovation ID, title, deadline, and required action. Templates, language, and the call script are pending. | Proposed (RULE-REM-11); content pending (PD-28) |
| WhatsApp business messaging | Business-initiated messages usually need the recipient's opt-in and pre-approved templates. To be confirmed with the provider. | Pending (PD-15) |

### 10.6 Channel Adapters

*Source: `system_architecture.md` Section 8.7*

Each adapter has the same simple interface: **send a message to a recipient** and **return an accepted, failed, or unknown result**. The adapter hides the provider details and applies the provider's limits and time-outs. A failure on one channel does not stop the others (RULE-REM-12; NFR-REL-005).

| Channel | Adapter | Result Handling | Points Pending Clarification |
|---|---|---|---|
| WhatsApp | NE-05 → EXT-01 | Accepted or failed. Delivery status may arrive later through APP-14. | Provider and account (PD-15); template and opt-in rules |
| Email | NE-06 → EXT-02 | Accepted or failed. | Service and sender address (PD-15); bounce handling (PD-62) |
| Phone | NE-07 → EXT-03 | Call placed, and the call result where supported. | Provider (PD-15); script and language (PD-28); unanswered calls (PD-13); contact hours (PD-16) |

### 10.7 Stage E – Retry

| Step | Unit | Action | Status |
|---|---|---|---|
| 1 | NE-10 | Record each attempt. | Stated (FR-NTF-018) |
| 2 | NE-08 | Decide whether another attempt is allowed under the retry rules: number of attempts, interval, use of another channel. | **Pending clarification** (PD-13; RULE-REM-22) |
| 3 | BG-02 | Queue the retry. | Derived |
| 4 | NE-08 | When attempts are used up, set the notification to Failed. What happens when **all channels** fail is pending. | Pending (PD-13) |
| 5 | INF-01 | Report failures to the responsible person. The recipient is pending. | Pending (PD-40) |

If a provider is down, notifications for that channel wait and are retried. The rest of the system keeps working (NFR-AVL-007). Notifications missed while the system is down are handled by a policy point: send late, skip, or reschedule (PD-39).

### 10.8 Stage F – Delivery Status Callback

| Step | Unit | Action | Status |
|---|---|---|---|
| 1 | APP-14 | Receive the call from the provider. | Proposed |
| 2 | APP-14 | Check that the call is genuine (verified callback). The method depends on the provider. | Pending (PD-15) |
| 3 | APP-14 | Find the notification record by its reference and update the delivery status in the log. | Proposed |
| 4 | APP-14 | A call for an unknown reference or a repeated call is logged and ignored. | Proposed |

The level of tracking per channel (accepted, delivered, read, call answered) and email bounce handling are pending (PD-62).

### 10.9 Stage G – Cancellation

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | NE-01(b) | Receive `InnovationCompleted`. | RULE-CAN-01 | Stated |
| 2 | NE-01(b) | Find all planned notifications, pending escalations, and pending retries of the innovation that are **not yet sent**. | RULE-CAN-03, RULE-CAN-05 | Proposed |
| 3 | NE-01(b) | Set each to Cancelled with the reason (for example, innovation completed). | RULE-CAN-04 | Proposed |
| 4 | NE-10 | Record each cancellation. Notifications already sent are not recalled. | RULE-CAN-05; NFR-AUD-004 | Proposed |

**Other cancellation triggers are pending:** reminders after a progress update (PD-12), a deadline extension (PD-12), a changed assignment (PD-12), a user deactivated or changed (PD-48), an assigned innovation put on hold or cancelled (PD-56), manual pause or stop by an authorised user (PD-55), and restart after an unsatisfactory final review or reopening (PD-08, PD-54).

### 10.10 Notification Lifecycle and Log

*Source: `system_architecture.md` Section 8.6; A-97*

```mermaid
stateDiagram-v2
    [*] --> Planned : Assignment with target date
    Planned --> Due : Scheduled time reached
    Planned --> Cancelled : Innovation completed or assignment ended
    Due --> Checking : Picked up by a worker
    Checking --> Sending : Checks allow sending
    Checking --> Skipped : Checks do not allow - rule pending PD-12
    Checking --> Cancelled : Innovation completed
    Sending --> Sent : Provider accepts the message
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

Every notification ends in one final state and one log entry with the reason (NFR-REL-002). The log records the innovation, recipient, channel, notification type, date and time, and outcome (FR-NTF-017). The log remains after completion. The retention period is pending (FR-RPT-011; PD-19).

### 10.11 Repeat Protection and Restart Safety

| Concern | Design Response | Source |
|---|---|---|
| Same notification sent twice | Unique key per planned notification. Check (f) reads the log and the planned status before every send. | NFR-REL-003; RULE-REM-05 |
| Scheduler runs twice | The same due item is claimed by one worker only. The repeat finds it already handled. | A-101 |
| Worker stops during a send | The item is claimed again after the time limit. The unique key and the log prevent a second message when the first was sent. | `system_architecture.md` §10.5 |
| System restart | The schedule is stored in the database and nothing is lost. | NFR-REL-006 |
| Event delivered twice | The consumer ignores the repeat. | A-93 |

### 10.12 Rule Configuration Processing

*Source: FR-NTF-007, FR-NTF-009, FR-ESC-004; NFR-SCL-005*

| Step | Unit | Action | Status |
|---|---|---|---|
| 1 | U-ACL-01 | Allow only the Super Admin to open Reminder Configuration and Notification Configuration. | Stated |
| 2 | NE-02(b) | Create, view, change, or deactivate a reminder or escalation rule. A rule defines the timing, notification type, channel, and recipient. | Stated |
| 3 | NE-02(b) | Validate the rule (Section 14.2). Detailed limits are pending. | Pending |
| 4 | NE-02(b) | Save the rule. The new rule is applied without a software change. Whether it applies to notifications already planned is pending. | Stated; PD-73 |
| 5 | U-AUD-02 | Record the change with old and new values. | Derived (NFR-SEC-013) |

---

## 11. Escalation Processing

**Module:** MOD-07 with SUP-01. **Requirements:** FR-ESC-001 to 010, FR-DLN-004, FR-DLN-005. **Rules:** RULE-ESC-01 to 12, RULE-DLN-04, RULE-DLN-10.

### 11.1 Overdue Detection

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | BG-01 | Start the overdue check on its schedule. How often is pending. The proposed target is that an overdue innovation is marked within 60 minutes. | FR-DLN-004; A-19; PD-26 | Proposed; frequency pending |
| 2 | U-DLN-06 | Find innovations whose target date has passed and that are **not Completed**. The exact cut-off time on the target date and the difference between "delayed" and "overdue" are pending. | FR-DLN-005; RULE-ESC-07; PD-25 | Derived; cut-off pending |
| 3 | U-DLN-06 | Mark each as Overdue once and store `InnovationOverdue`. A repeat run does not publish a second event for the same overdue period. | A-100 | Proposed |
| 4 | U-AUD-01 | Audit entry from the event. | FR-AUD-001 | Derived |

Whether "Overdue" is a stored status or a state worked out from the target date and the status, and which status an innovation returns to after an extension, are pending clarification (PD-78).

### 11.2 Escalation Steps

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | NE-09(a) | Receive `InnovationOverdue`. Ignore a repeat. | A-93 | Proposed |
| 2 | NE-02(a) | Read the escalation rules: timing, recipients, channels. | FR-ESC-004; RULE-ESC-02 | Stated |
| 3 | NE-03 | Run the pre-send checks for the escalation. The action for a pending extension request, an extended deadline, or a changed assignment is pending. | FR-ESC-010; RULE-ESC-05; RULE-ESC-11; PD-12 | Stated (checks apply); action pending |
| 4 | NE-09(b) | Find the **responsible manager** and the employee. **Which role is the responsible manager is pending.** | FR-ESC-002; RULE-ESC-09; PD-06 | Pending |
| 5 | NE-04 | Resolve contacts, consent, and message as in Section 10.5. | FR-NTF-011 to 013 | Stated; details pending |
| 6 | NE-05 to NE-07 | Send the escalation to the employee and the manager (as in the PDF example, Day 16). | FR-ESC-003; RULE-ESC-03 | Stated (example) |
| 7 | NE-09(b), NE-10 | Record the escalation (innovation, recipients, channel, date and time, outcome) and the notification result. | FR-ESC-005; RULE-ESC-04, RULE-ESC-08 | Stated; fields Proposed |
| 8 | NE-08 | Retry failures under the retry rules. | RULE-REM-07; PD-13 | Pending |
| 9 | – | Escalation levels, repetition if the innovation stays overdue, later recipients, expected response, and whether Management is informed. | FR-ESC-007; RULE-ESC-10; PD-27 | **Pending clarification** |

### 11.3 Manager Alert and Overdue Escalation

The **Manager Alert** on the deadline date (Day 15 in the example) is a notification defined by a reminder rule and handled by the Notification module (FR-NTF-010; RULE-ESC-03). The **overdue escalation** (Day 16 in the example) starts from the overdue event and is handled by the Escalation module. Both use the same checks, adapters, retry, and log. The recipient role of the manager alert is pending (PD-06).

### 11.4 Stopping and Visibility

| Situation | Processing | Source | Status |
|---|---|---|---|
| Innovation Completed | Cancel pending escalations and retries with a logged reason. | FR-ESC-006; RULE-CAN-03 | Stated; Proposed |
| Deadline extended | Use the new target date. The innovation stays overdue until completed or extended; its status after extension is pending. | RULE-DLN-09, RULE-DLN-10; PD-78 | Proposed; pending |
| Overdue lists | Show overdue innovations within the user's scope. | FR-ESC-008; RULE-ESC-06 | Stated |
| Escalation history on an innovation | Authorised users see it. Who can see it is pending. | FR-ESC-009; RULE-ESC-12; PD-30 | Derived; pending |

```mermaid
sequenceDiagram
    autonumber
    participant SCH as Scheduler
    participant OD as Overdue Detector
    participant DB as Database
    participant EVT as Event Recorder
    participant ESC as Escalation
    participant RULES as Escalation Rules
    participant CHK as Pre-Send Checker
    participant RES as Recipient and Template
    participant AD as Channel Adapters
    participant LOG as Notification Logger
    SCH->>OD: Run the overdue check
    OD->>DB: Find innovations past target date and not Completed
    OD->>DB: Mark Overdue
    OD->>EVT: Store InnovationOverdue
    EVT-->>ESC: Event delivered
    ESC->>RULES: Read escalation rules
    ESC->>CHK: Run the checks
    alt Not allowed
        CHK-->>ESC: Skip or cancel with reason
        ESC->>LOG: Record result
    else Allowed
        ESC->>DB: Find responsible manager - role pending
        ESC->>RES: Resolve contacts and message
        ESC->>AD: Send to employee and manager
        AD-->>ESC: Result
        ESC->>DB: Record the escalation
        ESC->>LOG: Record the notification result
    end
```

---

## 12. Audit Logging

**Module:** MOD-09. **Requirements:** FR-AUD-001 to 004. **Non-functional:** NFR-AUD-001 to 008, NFR-SEC-013. **Source:** PDF §7.3, §8.2, §9.1 (Audit_Logs).

### 12.1 Content of an Audit Entry

*Source: NFR-AUD-002*

| Item | Description |
|---|---|
| Actor | The user, or "System" for background work. |
| Action | What was done. |
| Affected record | The record the action applies to. |
| Date and time | From one time basis (UTC, A-29) with a synchronised clock (NFR-AUD-005). |
| Result | The outcome of the action. |
| Old and new values | For changes to data. Whether values containing personal data are masked or left out is pending (PD-75). |

### 12.2 Sources of Entries

*The audit scope is not final (PD-31). The table lists the sources the approved documents already name (A-98).*

| Source | Entries Created | Created By |
|---|---|---|
| Event `InnovationSubmitted` | Innovation submitted | U-AUD-01 |
| Events `InnovationApproved`, `InnovationRejected`, `ModificationRequested` | Approval decision | U-AUD-01 |
| Events `InnovationAssigned`, `AssignmentChanged` | Assignment and reassignment | U-AUD-01 |
| Events `DeadlineSet`, `DeadlineExtended`, `ExtensionRequested`, `ExtensionDecided` | Target date and extension changes | U-AUD-01 |
| Events `ProgressUpdated`, `SubmittedForReview`, `InnovationCompleted` | Progress, review, and completion | U-AUD-01 |
| Event `InnovationOverdue` | Overdue marking | U-AUD-01 |
| Event `UserDeactivated` | User deactivation | U-AUD-01 |
| Direct: login success and failure, logout, access denied | Security events | U-AUD-02 |
| Direct: user and role changes, configuration changes (reminder rules, escalation rules, towers, settings) | Administration changes | U-AUD-02 |
| Notification and escalation results | Kept in the notification log and escalation log. Whether they also create audit entries is pending. | NE-10, NE-09 (PD-31) |

### 12.3 Processing Steps

| Step | Unit | Action | Source | Status |
|---|---|---|---|---|
| 1 | Publishing module or request pipeline | An action completes (event stored) or a security or configuration action occurs. | FR-AUD-001 | Stated |
| 2 | U-AUD-01 or U-AUD-02 | Build a complete entry (Section 12.1). | NFR-AUD-002 | Derived |
| 3 | U-AUD-03 | **Append** the entry to the audit store. | FR-AUD-002 | Derived |
| 4 | U-AUD-03 | Reject any request to edit or delete an entry, including from the Super Admin. | GAR-10; NFR-AUD-003 | Derived |
| 5 | U-AUD-04 | Let an authorised user search by user, action, record, and date range. | FR-AUD-003; NFR-AUD-006 | Derived |

**Pending clarification:** whether the entry is written inside the same transaction as the business change or from the stored event after commit, and what happens to the business action if the audit write fails (PD-69); which roles can view the audit log and the retention period (PD-31, PD-19); how the protection against change is enforced technically (`database_design.md`).

```mermaid
flowchart LR
    EV["Domain events from modules"] --> SUB["U-AUD-01 Audit Event Subscriber"]
    SEC["Login, logout, access denied, user, role, and configuration changes"] --> DW["U-AUD-02 Audit Direct Writer"]
    SUB --> BUILD["Build a complete entry"]
    DW --> BUILD
    BUILD --> STORE[("U-AUD-03 Audit Store - append only")]
    STORE --> SEARCH["U-AUD-04 Audit Search Service"]
    SEARCH --> VIEW["Authorised user - roles pending PD-31"]
    EDIT["Edit or delete request"] -.->|"Always refused"| STORE
```

### 12.4 Audit Log and Business History

The audit log is separate from the business history kept by other modules. Business history holds the data of the process. The audit log holds the record of activity.

| Record | Owner | Purpose |
|---|---|---|
| Approval history | MOD-03 | Who decided what, and when |
| Assignment records | MOD-04 | Assignee history |
| Progress updates | MOD-05 | Progress history |
| Notification log | MOD-06 | Every notification attempt, skip, and cancellation |
| Escalation log | MOD-07 | Every escalation |
| Audit log | MOD-09 | Activity record of users and system |

Together they allow the full history of one innovation to be traced from start to end (NFR-AUD-008).

---

## 13. Error Handling

*Source: NFR-REL-001 to 008, NFR-AVL-007, NFR-MNT-007, NFR-SEC-013; `system_architecture.md` Sections 5.4, 5.7, 10.5*

### 13.1 Principles

| Principle | Description | Source |
|---|---|---|
| Clear, safe messages | Users see a clear, non-technical message and **no internal details**. | NFR-REL-008 |
| Full detail in the log | The log holds enough detail for support: time, component, innovation, and correlation ID. Passwords, keys, and secrets are never written to logs. | NFR-MNT-007; NFR-SEC-004, NFR-SEC-009 |
| All or nothing | A multi-step action completes fully or leaves the data unchanged. | NFR-REL-007 |
| No lost events | An event is stored with the data change. | A-71; NFR-REL-002 |
| Channels are independent | A failure of one channel never stops the others. | NFR-REL-005 |
| Outside failures do not stop the system | If a provider is down, the rest of the system keeps working. | NFR-AVL-007 |
| One final result per notification | Sent, failed after retries, skipped, or cancelled, always logged. | NFR-REL-002 |
| Stable error format | Errors have a stable format. The format is defined in `api_specification.md`. | `system_architecture.md` §5.4 |

### 13.2 Error Categories

*The categories are proposed (A-95). The final response format and status codes are defined in `api_specification.md`.*

| Category | Example | User Sees | System Does | Log |
|---|---|---|---|---|
| Validation | Required field empty, progress above 100 | A message for each problem. Entered data is kept. | Saves nothing. | Information |
| Authentication | Missing or expired session, wrong credential | A request to log in again, or a safe failure message (A-94). | Rejects. Counts failed logins (A-25). | Security event (NFR-SEC-013) |
| Authorization | Role lacks the permission, or the record is outside the scope | "You are not allowed to do this." Whether an out-of-scope record shows as "denied" or "not found" is pending. | Rejects. | Security event: access denied |
| Conflict | A second decision on the same submission version, a repeated request | A message that the item was already handled. | Changes nothing and returns the earlier result where one exists. | Information |
| Business rule | Assign an innovation that is not Approved; update a Completed innovation | A message that the action is not possible in the current status. | Changes nothing. | Information |
| Dependency | Database, queue, or provider not available | For a user action: "The service is temporarily unavailable. Please try again." | Rolls back. Background work waits and retries. | Error and alert (PD-40) |
| Unexpected | Any other failure | A generic message with a support reference (correlation ID). | Rolls back. | Error with full detail |

### 13.3 Error Handling by Use Case

| Use Case | Possible Error | Handling |
|---|---|---|
| Login | Wrong credential, blocked account, inactive user | Generic failure message. Count attempts. Log the event. Block after the limit (proposed 5 attempts, 15 minutes). |
| Submission | Missing data, bad attachment, save failure | Section 6.4. |
| Approval | Second decision, wrong Tower Lead, wrong status | Section 7.4. |
| Assignment | Wrong status, assignee not allowed, invalid date, save failure | Section 8.5. |
| Progress | Invalid value, not the assignee, completed innovation | Section 9.4. |
| Extension | Request for an innovation not assigned to the user, decision by unauthorised user | Refuse with a message. Log the event. |
| Dashboard and reports | Slow or failed read | Show a safe message. Do not change data. Long reports may be prepared in the background (pending PD-14, PD-63). |
| Audit search | Unauthorised user | Access denied and security log. |
| Rule configuration | Invalid rule | Validation messages. The old rule stays active. |

### 13.4 Background and Notification Errors

| Scenario | Handling | Source |
|---|---|---|
| A worker stops during a send | The item is claimed again after the time limit. Repeat protection avoids a second message. | `system_architecture.md` §10.5; A-101 |
| The queue is unavailable | Planned notifications stay in the database and are picked up again. | `system_architecture.md` §10.5 |
| The database is unavailable | Jobs wait and retry. An alert is sent. | `system_architecture.md` §10.5 |
| A provider is unavailable | That channel's notifications are retried. Other channels continue. | NFR-REL-005, NFR-AVL-007 |
| The send fails | Retry under the retry rules, then Failed. Rules pending. | NFR-REL-001; PD-13 |
| All channels fail | Not defined. | Pending (PD-13) |
| Recipient has no valid contact | Not defined: skip, use another channel, or alert an administrator. | Pending (FR-NTF-013; PD-16) |
| The system was down at the due time | Not defined: send late, skip, or reschedule. | Pending (PD-39) |
| The same event is delivered twice | The consumer ignores the repeat. | A-93 |
| A provider callback is unknown or repeated | Log and ignore. | Section 10.8 |
| A job keeps failing | Mark it failed and report it. | NFR-REL-001; PD-40 |

### 13.5 Error Handling Flow

```mermaid
flowchart TD
    A["An error occurs"] --> B{"Where?"}
    B -->|"User request"| C{"Which category?"}
    B -->|"Background job"| J{"Which kind?"}

    C -->|"Validation, conflict, business rule"| D["Change nothing and return a clear message"]
    C -->|"Authentication or authorization"| E["Reject, return a safe message, write security log"]
    C -->|"Dependency or unexpected"| F["Roll back the transaction"]
    F --> G["Return a generic message with correlation ID"]
    G --> H["Write full detail to the log and alert where needed"]

    J -->|"Provider or send failure"| K["Record the attempt and apply retry rules - pending PD-13"]
    J -->|"Worker or queue failure"| L["Item is claimed again later; repeat protection applies"]
    J -->|"Database unavailable"| M["Wait, retry, and alert"]
    K --> N{"Attempts left?"}
    N -->|Yes| O["Queue a retry"]
    N -->|No| P["Set Failed, write log, report"]
```

---

## 14. Validation Requirements

*Source: NFR-SEC-010 and the functional requirements named in each row. Validation is **server-side for every request**. Checks on the screen are only a convenience for the user (NFR-SEC-002, NFR-SEC-010).*

### 14.1 Validation Layers

| Layer | Checks | Where |
|---|---|---|
| 1. Request format | Required fields present, types correct, lengths and characters within limits, safe handling of input against common web attacks. | API handler (A-92); limits pending (PD-77) |
| 2. Access | Authenticated, permitted, in scope. | Request pipeline and application service (Section 5.4) |
| 3. Business | Status allows the action, record-level rules, values allowed by the rules. | Domain rules (U-PLT-02 and module rules) |
| 4. Consistency | No conflicting decision, no duplicate request, unique IDs. | Conflict Guard, request key (A-96), ID generator |
| 5. Data constraints | Rules held by the data layer (for example, unique keys). Design in `database_design.md`. | Data layer (pending design) |

### 14.2 Validation by Function

The **Status** column shows whether the check is confirmed or pending.

#### Login and administration

| Function | Check | Source | Status |
|---|---|---|---|
| Login | User name and credential present. | FR-AUTH-001 | Derived |
| Login | Account active and not blocked. | GAR-08; NFR-SEC-005 | Derived; limit Proposed (A-25) |
| Login | Password rules, reset, lockout detail. | FR-AUTH-010 | Pending (PD-20) |
| User administration | The acting user is a Super Admin. A user cannot change their own role. | GAR-07 | Derived |
| User administration | Role is one of the six roles. A tower is given where the role needs one. Several roles per user are not allowed until decided. | FR-AUTH-009; PD-42 | Derived; pending |
| Tower administration | Whether towers can be added, renamed, or deactivated; whether an employee can belong to several towers. | FR-TWR-002, FR-TWR-004 | Pending (PD-10) |

#### Innovation submission and resubmission

| Function | Check | Source | Status |
|---|---|---|---|
| Submission | Title and tower are required. | FR-SUB-002 | Stated |
| Submission | Tower exists. An innovation has one tower. | FR-SUB-005; RULE-SUB-08 | Proposed |
| Submission | Other fields, which are required, and allowed values for Priority and Status. | RULE-SUB-09 | Pending (PD-05) |
| Submission | Maximum length and allowed characters of text fields. | – | Pending (PD-77) |
| Submission | Innovation ID format. | RULE-SUB-03 | Unique: Stated. Format: pending (PD-05) |
| Submission | Submitter and date are set by the system and cannot be changed by the employee. | RULE-SUB-06 | Proposed |
| Submission | Duplicate or similar ideas. | RULE-SUB-14 | Pending (PD-49) |
| Attachment | File types, size, number, scanning, retention. Files are not run by the system. | NFR-SEC-011; RULE-SUB-11 | Pending (PD-09, PD-61) |
| Resubmission | Only the submitter, only from Modification Requested. | FR-SUB-010; RULE-SUB-05 | Stated |
| Edit or withdraw | Who and until which status. | RULE-SUB-12 | Pending (PD-22) |

#### Approval

| Function | Check | Source | Status |
|---|---|---|---|
| Decision | Decision is one of Approve, Reject, Request Modification. | FR-APR-003 | Stated |
| Decision | User is the Tower Lead of the innovation's tower. | FR-APR-004; RULE-APR-01 | Stated |
| Decision | Innovation is awaiting a decision and the version has no decision yet. | FR-APR-010; RULE-APR-07 | Proposed |
| Decision | Comment: optional or required, and who can read it. | FR-APR-008 | Pending (PD-21) |
| Decision | Other roles that may decide; self-approval by a Tower Lead. | RULE-APR-09, RULE-APR-12 | Pending (PD-06, PD-47) |

#### Assignment, target date, and extension

| Function | Check | Source | Status |
|---|---|---|---|
| Assignment | Innovation status is Approved. | RULE-APR-03 | Stated |
| Assignment | User is the Tower Lead of the tower. Other roles are not allowed until decided. | FR-ASN-002 | Proposed; pending (PD-06) |
| Assignment | Assignee is an employee or a team and an active user. | FR-ASN-003; RULE-ASN-05 | Stated; Proposed (active) |
| Assignment | Same tower as the innovation; assignee equals submitter or approver; meaning of a team. | RULE-ASN-09, 10, 11 | Pending (PD-17, PD-47, PD-51) |
| Target date | A target date is present for an assigned innovation. | FR-DLN-001; RULE-DLN-01 | Stated |
| Target date | Valid calendar date. | FR-DLN-002; RULE-DLN-06 | Proposed |
| Target date | Past dates, maximum or default duration, cut-off time, who sets the date. | RULE-DLN-11, 12, 13 | Pending (PD-06, PD-25, PD-52) |
| Extension request | Made by the assignee for an innovation assigned to them. | RULE-DLN-07 | Proposed |
| Extension decision | Who decides, whether a reason is required, how many extensions are allowed. | RULE-DLN-14 | Pending (PD-11) |

#### Progress and completion

| Function | Check | Source | Status |
|---|---|---|---|
| Progress update | A number from 0 to 100. | FR-PRG-005; RULE-PRG-05 | Proposed |
| Progress update | Only the assignee. Innovation not Completed. | FR-PRG-004; RULE-PRG-01 | Stated |
| Progress update | May progress decrease? Comment or attachment required? Update frequency? | RULE-PRG-10, RULE-PRG-11 | Pending (PD-23) |
| Progress update | Who updates for a team assignment. | RULE-PRG-12 | Pending (PD-17) |
| Submit for review | Only the assignee. Whether 100% is required first. | FR-PRG-007 | Stated; rule pending (PD-23) |
| Final review | The authorised manager only. Evidence or criteria required. | FR-PRG-008; RULE-CMP-11 | Role pending (PD-06); criteria pending (PD-53) |
| Final review | Completed only when the manager marks it. | RULE-CMP-06 | Proposed |

#### Notification and escalation configuration

| Function | Check | Source | Status |
|---|---|---|---|
| Rule maintenance | Only the Super Admin. | FR-NTF-007; FR-ESC-004 | Stated |
| Rule maintenance | A rule defines the timing, notification type, channel, and recipient. Notification types follow PDF §5.2 (for example, Assignment Confirmation, Progress Reminder, Manager Alert). | FR-NTF-007, FR-NTF-009 | Stated |
| Rule maintenance | Allowed range of timing, allowed channel and recipient combinations, one rule or several per step, scope by tower or priority. | RULE-REM-18 | Pending (PD-29) |
| Rule maintenance | Rule change affecting notifications already planned. | NFR-SCL-005 | Pending (PD-73) |
| Planned notification | Created only when the innovation has an assignee and a target date. Unique key per innovation and step. | RULE-REM-10; NFR-REL-003 | Proposed |
| Sending | Six pre-send checks. Consent and contact hours for WhatsApp and calls. Valid contact for the channel. | RULE-REM-04; NFR-PRV-004; FR-NTF-013 | Stated; details pending (PD-12, PD-16) |
| Message | Only Innovation ID, title, deadline, and required action. | RULE-REM-11; NFR-PRV-005 | Proposed |
| Provider callback | The call is genuine and refers to a known notification. | `system_architecture.md` §3.2 (APP-14) | Pending (PD-15, PD-62) |

#### Reports, history, and audit search

| Function | Check | Source | Status |
|---|---|---|---|
| Dashboards and reports | Results limited to the user's scope. | FR-RPT-006; FR-RPT-010 | Stated |
| Reports | Filters (tower, period, status), output formats, export. | FR-RPT-007 | Pending (PD-14) |
| Notification history | Filters (innovation, channel, date); who sees what. | FR-RPT-009, FR-RPT-010 | Derived; pending (PD-30) |
| Audit search | Authorised user only. Filter by user, action, record, and date range. | FR-AUD-003; NFR-AUD-006 | Derived; roles pending (PD-31) |

### 14.3 Cross-Cutting Validation Rules

| Rule | Description | Source | Status |
|---|---|---|---|
| Server-side always | Every check that protects data runs on the server, whatever the screen did. | NFR-SEC-002, NFR-SEC-010 | Derived |
| Web attack protection | Input is checked against the reference list of common web application risks. | NFR-SEC-010; A-27 | Proposed |
| Date and time | Dates are valid. Times are stored in UTC and shown in the organisation's time zone. The time zone is pending. | RULE-REM-13; A-29; PD-16 | Proposed; pending |
| Status changes | Only changes allowed by the status model. The model is indicative. | APP-12; PD-05 | Pending |
| Repeat requests | A repeated state-changing request is ignored. | A-96 | Proposed |
| Messages | Each problem is shown with a clear message. Internal details are never shown. | FR-SUB-006; NFR-REL-008 | Derived |

---

## 15. Diagram Catalogue

### 15.1 Diagrams in This Document

| Diagram | Type | Section |
|---|---|---|
| Standard request processing | Flowchart | 3.1 |
| Internal interaction diagram | Flowchart | 4.4 |
| Login sequence | Sequence | 5.2 |
| Session lifecycle | State | 5.3 |
| Authorization flow | Flowchart | 5.4 |
| Innovation submission | Sequence | 6.2 |
| Approval | Sequence | 7.3 |
| Assignment | Sequence | 8.2 |
| Progress, review, and completion | Sequence | 9.3 |
| Notification dispatch | Sequence | 10.3 |
| Notification lifecycle | State | 10.10 |
| Overdue detection and escalation | Sequence | 11.4 |
| Audit logging flow | Flowchart | 12.3 |
| Error handling flow | Flowchart | 13.5 |
| Innovation status lifecycle by module | State | 15.2 |

The component diagram for the whole system is in `high_level_design.md` Section 14. The Mermaid files for the repository (`diagrams/*.mmd`) are prepared in the workflow and diagram stage (PDF §10).

### 15.2 Innovation Status Lifecycle and the Responsible Unit

*The status names and several transitions are indicative (PD-05, PD-78). Transitions marked "pending" depend on open decisions. The lifecycle follows `business_rules.md` Section 10.3.*

```mermaid
stateDiagram-v2
    state "Modification Requested" as ModReq
    state "In Progress" as InProgress
    state "Submitted for Review" as InReview
    [*] --> Submitted : Employee submits - MOD-02
    Submitted --> Approved : Tower Lead approves - MOD-03
    Submitted --> ModReq : Tower Lead requests modification - MOD-03
    Submitted --> Rejected : Tower Lead rejects - MOD-03
    ModReq --> Submitted : Employee resubmits - MOD-02
    Approved --> Assigned : Assigned with a target date - MOD-04
    Assigned --> InProgress : First progress update - MOD-05
    InProgress --> InReview : Employee submits completed work - MOD-05
    InReview --> Completed : Manager verifies - MOD-05
    InReview --> InProgress : Not satisfactory - pending PD-08
    Assigned --> Overdue : Target date passes - SUP-01
    InProgress --> Overdue : Target date passes - SUP-01
    Overdue --> InProgress : Deadline extended - pending PD-78
    Overdue --> InReview : Employee submits completed work - MOD-05
    Completed --> [*]
    Rejected --> [*] : Next step pending PD-07
```

---

## 16. Assumptions

These are proposals in this document. Each needs confirmation, change, or removal. Numbering continues from `high_level_design.md` (A-89).

| ID | Assumption | Related |
|---|---|---|
| A-90 | The unit IDs (U-xxx-nn) name **logical documentation units**, not classes, files, or services. The layer "J" (job or event handler) is added to the five internal layers of `system_architecture.md` §5.2. Naming and packaging are decided at implementation. | PD-65 |
| A-91 | Every user request follows the same processing steps in the same order: session, permission, format, repeat check, scope, business rules, one transaction, event, response. | `system_architecture.md` §5.4, §5.7 |
| A-92 | Validation is done in layers: format checks in the API handler and business checks in the application service and domain rules. | `system_architecture.md` §5.2 |
| A-93 | Events are stored with the data change, delivered **at least once** after the commit, and every consumer ignores a repeated event. | A-71; `system_architecture.md` §10.5 |
| A-94 | A failed login shows a generic message that does not say whether the user name or the credential was wrong. | NFR-SEC-005; PD-74 |
| A-95 | Errors are grouped into seven categories (validation, authentication, authorization, conflict, business rule, dependency, unexpected). The response format and status codes are defined in `api_specification.md`. | A-67; NFR-REL-008 |
| A-96 | A state-changing request carries a key so that a repeat of the same request is ignored. The mechanism and lifetime of the key are decided in `api_specification.md`. | `system_architecture.md` §5.4 |
| A-97 | A planned notification uses the states of the lifecycle in `system_architecture.md` §8.6: Planned, Due, Checking, Sending, Sent, Delivered, Retrying, Failed, Skipped, Cancelled. | NFR-REL-002 |
| A-98 | Until the audit scope is decided (PD-31), audit entries are created for the sources listed in Section 12.2. | PD-31 |
| A-99 | Pre-send check (a) reads the status at send time, so a notification that falls due between completion and the handling of the cancellation event is not sent. | RULE-CAN-01; NFR-REL-004 |
| A-100 | The overdue job marks an innovation Overdue once per overdue period and publishes `InnovationOverdue` once for it. | RULE-DLN-10; PD-78 |
| A-101 | A worker claims a due notification for a limited time, so that the item is taken again if the worker stops. | `system_architecture.md` §10.4 |

---

## 17. Pending Decisions and Open Questions

### 17.1 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-69 | Is the audit entry written in the same transaction as the business change, or from the stored event after the commit? What happens to the business action if the audit write fails? | Affects consistency and completeness of the audit log (NFR-AUD-004). | `database_design.md` | Open |
| PD-70 | Are the planned notifications created inside the assignment transaction, or after the commit through the event? | NFR-REL-007 names "assignment with scheduling" as all-or-nothing, while A-71 uses events. | `database_design.md`, `api_specification.md` | Open |
| PD-71 | Which event is published when an employee resubmits after a modification request? | The event list has no event for resubmission. | `api_specification.md` | Open |
| PD-72 | What happens when a reminder step is already due at assignment, or the target date is shorter than the reminder schedule? | Affects planning and the first notifications. | `business_rules.md` revision | Open |
| PD-73 | Does a changed or deactivated reminder rule affect notifications already planned, or only new assignments? | NFR-SCL-005 requires rule changes without software change but is silent on existing plans. | `business_rules.md` revision | Open |
| PD-74 | What does a user see for a record outside their scope ("access denied" or "not found") and for a blocked account? | Affects security behaviour and screens. | `api_specification.md` | Open |
| PD-75 | Are old and new values containing personal data (for example, contact details) masked or left out of audit entries? | Balances NFR-AUD-002 with NFR-PRV-003. | `database_design.md` | Open |
| PD-76 | In which order are the six pre-send checks run, and is the status read again just before the provider call? | Affects correctness of cancellation and duplicate protection. | `notification_workflow.md` | Open |
| PD-77 | What are the maximum lengths and allowed characters of text fields (title, description, comments)? | Needed for validation and database design (extends PD-05). | `database_design.md` | Open |
| PD-78 | Is "Overdue" a stored status or a state worked out from the target date and status, and which status does an innovation return to after an extension? | Affects the status model, dashboards, and the overdue job (extends PD-25). | `database_design.md` | Open |

### 17.2 Earlier Decisions That Affect This Design

| ID | Topic | Affects |
|---|---|---|
| PD-03 | Closed: ASP.NET Core Web API using C# is confirmed. | Stack alignment across all sections. |
| PD-05 | Fields, statuses, ID format | Sections 6, 14, 15 |
| PD-06 | Manager role mapping | Sections 7 to 11, 14 |
| PD-07, PD-08 | After rejection; after an unsatisfactory final review | Sections 6.3, 7, 9.3, 10.9 |
| PD-09, PD-61 | Attachment rules and storage | Sections 4.3, 6, 14 |
| PD-10 | Tower selection, several towers per employee | Sections 6, 14 |
| PD-11 | Extension process | Sections 8.4, 10, 11 |
| PD-12 | Action for each pre-send check | Sections 8, 9, 10, 11 |
| PD-13 | Retry rules | Sections 10.7, 11, 13 |
| PD-14, PD-63 | Reports and summary tables | Sections 13, 14 |
| PD-15, PD-16 | Providers, consent, contact hours, time zone | Sections 10, 14 |
| PD-17 | Team assignments | Sections 8, 9, 10 |
| PD-19, PD-31 | Retention and audit scope | Section 12 |
| PD-20 | Authentication rules, token mechanism | Section 5 |
| PD-21, PD-22, PD-23 | Comments, edit and withdraw, progress content | Sections 6, 7, 9, 14 |
| PD-25, PD-26 | Overdue definition and job frequency | Sections 10, 11 |
| PD-27, PD-29, PD-39 | Escalation levels, rule scope, missed notifications | Sections 10, 11 |
| PD-28 | Notification content and events | Sections 7, 9, 10 |
| PD-30 | Visibility of histories | Sections 11, 12 |
| PD-32, PD-41, PD-42 to PD-48 | Tower Lead cases, screens, roles, conflict of interest, role changes | Sections 5, 7, 8 |
| PD-40 | Alerts and support | Sections 10, 13 |
| PD-49, PD-50, PD-51, PD-52, PD-53, PD-54, PD-55, PD-56 | Duplicates, review time limit, assignee tower, default duration, completion evidence, reopening, pause, hold | Sections 6 to 10, 14 |
| PD-58 | In-application AI feature | Not in this design. No unit uses AI. |
| PD-60 | Queue product | Sections 3, 10 |
| PD-62 | Delivery tracking | Section 10.8 |
| PD-64 | Employee data source | Sections 5, 10 |
| PD-65 | Module grouping accepted | Section 1 |

---

## Appendix A: Traceability

### A.1 Requested Content to Sections

| Requested Item | Section |
|---|---|
| 1. Detailed module breakdown | 1 |
| 2. Responsibilities of each module | 2 |
| 3. Main processing steps | 3 |
| 4. Internal component interactions | 4 |
| 5. Authentication and authorization flow | 5 |
| 6. Innovation submission processing | 6 |
| 7. Approval processing | 7 |
| 8. Assignment processing | 8 |
| 9. Progress update processing | 9 |
| 10. Notification processing | 10 |
| 11. Escalation processing | 11 |
| 12. Audit logging | 12 |
| 13. Error handling | 13 |
| 14. Validation requirements | 14 |
| 15. Mermaid diagrams | Throughout; catalogue in 15 |

### A.2 Sections to Requirements and Rules

| Section | Modules | Functional Requirements | Business Rules | Non-Functional |
|---|---|---|---|---|
| 5 | MOD-01 | FR-AUTH-001 to 010 | GAR-01 to 11 | NFR-SEC-001 to 006, 013 |
| 6 | MOD-02 | FR-SUB-001 to 011 | RULE-SUB-01 to 15 | NFR-SEC-011, NFR-REL-007 |
| 7 | MOD-03 | FR-APR-001 to 010 | RULE-APR-01 to 14 | NFR-REL-007, NFR-AUD-004 |
| 8 | MOD-04, SUP-01 | FR-ASN-001 to 008, FR-DLN-001 to 008 | RULE-ASN-01 to 12, RULE-DLN-01 to 16 | NFR-REL-007 |
| 9 | MOD-05 | FR-PRG-001 to 011 | RULE-PRG-01 to 12, RULE-CMP-01 to 15 | NFR-REL-004, NFR-REL-007 |
| 10 | MOD-06 | FR-NTF-001 to 018 | RULE-REM-01 to 25, RULE-CAN-01 to 14 | NFR-REL-001 to 006, NFR-PRF-005, NFR-PRV-004, 005 |
| 11 | MOD-07 | FR-ESC-001 to 010, FR-DLN-004, 005 | RULE-ESC-01 to 12 | NFR-PRF-006 |
| 12 | MOD-09 | FR-AUD-001 to 004 | GAR-09, GAR-10 | NFR-AUD-001 to 008, NFR-SEC-013 |
| 13 | All | – | – | NFR-REL-001 to 009, NFR-AVL-007, NFR-MNT-007 |
| 14 | All | FR-SUB-006, FR-PRG-005 and others | Rules named in each row | NFR-SEC-010, NFR-SEC-011 |

### A.3 Match with the Project PDF

| PDF Reference | Content | Where Covered |
|---|---|---|
| §4 Steps 1 to 3 | Submission, review, approval | Sections 6, 7 |
| §4 Steps 4 and 5 | Assignment and deadline | Section 8 |
| §4 Step 6 | Progress monitoring | Section 9.1 |
| §4 Steps 7 and 8 | Automated follow-up and escalation | Sections 10, 11 |
| §4 Steps 9 and 10 | Completion and final review | Sections 9.2, 9.3 |
| §5.1 to §5.4 | Channels, schedule example, checks, concepts | Section 10 |
| §7.3 | Non-functional requirements | Sections 5, 12, 13, 14 |
| §10.2 | Sequence diagram examples | Sections 5 to 11 |

---

## Appendix B: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The units and steps match `system_architecture.md` and `high_level_design.md`.
- [ ] Each **Proposed** element (A-90 to A-101) is confirmed, changed, or removed.
- [ ] Each new **Pending** decision (PD-69 to PD-78) has an owner and a plan.
- [ ] No business rule has been invented. Open rules are marked pending clarification.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md` | Stage 1 | Drafts (approval pending) |
| `system_architecture.md` | Stage 2 | Draft v0.1 for review |
| `high_level_design.md` | Stage 2 | Draft v0.1 for review |
| `low_level_design.md` (this document) | Stage 2 | Draft v0.1 for review |
| `technology_stack.md` | Stage 2 | Not started (waits for instructor confirmation of the backend) |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
