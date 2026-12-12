# Non-Functional Requirements Document (NFRD)

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `non_functional_requirements.md`
**Location in repository:** `docs/01_Requirements/non_functional_requirements.md`
**Stage:** Stage 1 – Requirement Analysis
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project"
**Parent documents:** `business_requirements.md` (v0.3), `functional_requirements.md` (v0.1)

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
- [1. Security](#1-security)
- [2. Performance](#2-performance)
- [3. Scalability](#3-scalability)
- [4. Reliability](#4-reliability)
- [5. Availability](#5-availability)
- [6. Maintainability](#6-maintainability)
- [7. Auditability](#7-auditability)
- [8. Data Privacy](#8-data-privacy)
- [9. Assumptions and Proposed Targets](#9-assumptions-and-proposed-targets)
- [10. Pending Decisions and Open Questions](#10-pending-decisions-and-open-questions)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Requirement Count Summary](#appendix-b-requirement-count-summary)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

Non-functional requirements describe **how well** the system must work, not what it does. This document covers the eight quality attributes listed in PDF §7.3: Security, Performance, Scalability, Reliability, Availability, Maintainability, Auditability, and Data Privacy.

This document does **not** select a backend technology or describe the design. The backend technology is confirmed as ASP.NET Core Web API using C#. Every requirement is written so that it can be met with any technology that the instructor confirms. It contains no source code.

### What the PDF Provides

PDF §7.3 gives only the names of the eight quality attributes. It does **not** give any target values, such as response times, availability percentages, user numbers, or retention periods. A few specific needs appear elsewhere in the PDF, for example background operation and retry (§5.4), role-based access (§3.2), audit logs (§9.1), logging, monitoring, backup, and recovery (§13), and protection of enterprise data (§21 Rule 8).

For this reason:

- Requirements that the PDF states are marked **Stated**.
- Requirements that are needed to deliver a business or functional requirement are marked **Derived**.
- Where a measurable target is useful but not given, this document shows a **Proposed** value. A proposed value is an **assumption (A-xx)**. It is **not a confirmed target** and must be agreed before it is used for design or testing.
- Where a decision is missing, the requirement is marked **Pending** and refers to a decision (PD-xx).

### How Requirements Are Written

| Column | Meaning |
|---|---|
| **ID** | Unique ID in the format `NFR-<ATTRIBUTE>-<NUMBER>`. |
| **Requirement** | The quality the system must have. |
| **Acceptance Criteria** | How the requirement is checked. Measurable criteria are given wherever possible, with the verification method. |
| **Basis** | The business requirement (BR), functional requirement (FR), and PDF section that support it. |
| **Type** | Stated, Derived, Proposed, or Pending (see below). |

| Type | Meaning |
|---|---|
| **Stated** | The need is stated in the project PDF. |
| **Derived** | The need follows from a business or functional requirement. Please confirm it. |
| **Proposed** | A target value is suggested by the analyst. It is an assumption listed in [Section 9](#9-assumptions-and-proposed-targets). It is not confirmed. |
| **Pending** | A decision is needed. The criteria are partial or depend on the decision. |

### Attribute Codes

| Section | Attribute | Code |
|---|---|---|
| 1 | Security | `SEC` |
| 2 | Performance | `PRF` |
| 3 | Scalability | `SCL` |
| 4 | Reliability | `REL` |
| 5 | Availability | `AVL` |
| 6 | Maintainability | `MNT` |
| 7 | Auditability | `AUD` |
| 8 | Data Privacy | `PRV` |

### Quality Attributes Not Covered

The PDF does not list usability, accessibility, browser and device support, or language support as quality attributes. They are **not** covered in this document. See PD-38.

### Identifiers Used from Other Documents

| Identifier | Defined In | Meaning |
|---|---|---|
| BR-xxx | `business_requirements.md` | Business requirement |
| FR-xxx-nnn | `functional_requirements.md` | Functional requirement |
| A-01 to A-14, PD-01 to PD-32 | BRD and FRD | Existing assumptions and pending decisions |
| A-15 onward, PD-33 onward | This document | New assumptions and pending decisions |

---

## 1. Security

**Purpose:** Protect the system and its data from unauthorised access, misuse, and attack.
**Source:** PDF §3.2, §7.3, §11 (API Authentication and Authorization), §13 (Security Testing), §21 Rule 8; BRD BR-030; FRD FR-AUTH-001 to 010.

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-SEC-001 | Every user must be identified before using any function that is not public. | 100% of application screens and interface calls, except the login function, reject unauthenticated requests. Verification: security test that calls each function without logging in. | BR-030; FR-AUTH-001; PDF §11 | Derived |
| NFR-SEC-002 | Role-based access must be enforced by the system on every request, not only by hiding menu items. | 100% of functions return an access-denied result when called by a role that is not permitted. No user can read or change another tower's data unless the role allows it. Verification: role-by-function test matrix based on `user_roles_and_permissions.md`, including direct calls that bypass the screen. | BR-030; FR-AUTH-003, FR-AUTH-004; PDF §3.2 | Stated |
| NFR-SEC-003 | Access must follow the principle of least privilege. | Each role has only the permissions listed for it in `user_roles_and_permissions.md`. Review finds no permission that is not linked to a role responsibility in PDF §3.1. Verification: permission review before release. | BR-030; PDF §3.1–3.2 | Derived |
| NFR-SEC-004 | Passwords or other credentials must be stored and handled securely. | No password or credential is stored in readable form. Credentials are not shown in logs, messages, or error screens. Password rules follow the approved authentication rules. Verification: design review, database inspection, and log inspection. | FR-AUTH-010; PDF §7.3 | Derived; Pending (PD-20) |
| NFR-SEC-005 | The system must protect against repeated failed logins. | After the proposed limit of failed attempts, the account or source is temporarily blocked and the event is logged. Proposed: 5 failed attempts, 15-minute block (A-25). Verification: test with repeated invalid logins. | FR-AUTH-010; PDF §7.3 | Proposed (A-25); Pending (PD-20) |
| NFR-SEC-006 | User sessions must end after inactivity and on logout. | After the proposed inactivity period, the next request requires a new login. Logout ends the session at once. Proposed: 30 minutes (A-24). Verification: session test with a timer. | FR-AUTH-010; PDF §7.3 | Proposed (A-24); Pending (PD-20) |
| NFR-SEC-007 | All data sent between users and the system, and between the system and external services, must be encrypted in transit. | 100% of connections to the application and to WhatsApp, email, and telephony services use encrypted channels. Plain, unencrypted access is refused. Verification: configuration review and network test. | PDF §5.1, §8.2, §21 Rule 8 | Derived |
| NFR-SEC-008 | Sensitive stored data must be protected at rest. | Credentials, service keys, and personal contact data (phone numbers, email addresses) are stored in protected form, as required by the data classification (PD-37) and the organisation's policy (PD-19). Verification: database and storage inspection. | PDF §21 Rule 8; FR-NTF-012 | Derived; Pending (PD-37) |
| NFR-SEC-009 | Secrets such as API keys and service credentials must be kept out of source code and documents. | A scan of the repository and documentation finds no secrets. Secrets are supplied through environment configuration or a secret store. Verification: automated secret scan before each release. | PDF §13 (Environment Variables), §21 Rule 8 | Stated |
| NFR-SEC-010 | The system must validate all input and protect against common web attacks. | The system is tested against the proposed reference list of common web application risks (A-27) with no open critical or high findings before release. Verification: security testing and vulnerability scan. | PDF §13 (Security Testing) | Proposed (A-27) |
| NFR-SEC-011 | Uploaded attachments must be controlled. | Only the file types and sizes approved in PD-09 are accepted. Uploaded files are not run by the system and are checked for harmful content before they are made available to other users. Verification: upload tests with allowed, disallowed, and test-malicious files. | FR-SUB-008; PDF §9.1 (Attachments) | Derived; Pending (PD-09) |
| NFR-SEC-012 | The connections to external services must be secured. | Each external service (WhatsApp, email, telephony) uses a separate credential with only the permissions the system needs. Credentials can be replaced without changing application functions. Verification: configuration review and a credential replacement test. | PDF §5.1, §8.2; BR-033 | Derived |
| NFR-SEC-013 | Security-relevant events must be recorded. | The following events are logged with user, time, and result: login success and failure, logout, access denied, role or user changes, and configuration changes. Verification: trigger each event and check the log. | FR-AUD-001; PDF §7.3 | Derived; Pending (PD-31) |
| NFR-SEC-014 | Security testing must be done before release. | A security test report exists, covering authentication, role-based access, and the items in NFR-SEC-010. No critical or high finding remains open at release. | PDF §13 (Security Testing) | Stated |

---

## 2. Performance

**Purpose:** Make sure the system responds quickly enough for daily use and performs background work on time.
**Source:** PDF §5.4, §7.3, §13 (Performance Testing); BRD BR-016, BR-027, BR-035; FRD FR-DLN-004, FR-DSH-009, FR-NTF-008.

> **Important:** The PDF gives no response-time or load targets. All values below are **proposed assumptions** (A-15 to A-19). They are measured under the **illustrative planning baseline** in A-15, which must be replaced by real volumes (PD-18, PD-35).

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-PRF-001 | Standard screens and actions must respond quickly. | At least 95% of standard requests (login, open a list, open a record, submit a form, update progress) complete within the proposed time of 3 seconds under the baseline load (A-15, A-16). Verification: performance test with the baseline number of users. | PDF §13 (Performance Testing) | Proposed (A-16); Pending (PD-35) |
| NFR-PRF-002 | The management dashboard must load quickly. | At least 95% of dashboard loads complete within the proposed time of 5 seconds under the baseline data volume (A-17). Verification: performance test with the baseline data volume. | BR-029; FR-DSH-001 to 010 | Proposed (A-17); Pending (PD-35) |
| NFR-PRF-003 | Standard reports must be produced in a reasonable time. | At least 95% of standard reports (FR-RPT-001 to 005) are produced within the proposed time of 30 seconds under the baseline data volume (A-17). Verification: report generation test. | BR-027, BR-028; FR-RPT-001 to 005 | Proposed (A-17); Pending (PD-14) |
| NFR-PRF-004 | The system must support the expected number of users at the same time. | The performance targets above are met with the baseline number of concurrent users (A-15). Verification: load test that ramps up to the baseline and holds it. | PDF §7.3 | Proposed (A-15); Pending (PD-18) |
| NFR-PRF-005 | Scheduled notifications must be sent close to their scheduled time. | At least 99% of due notifications start sending within the proposed 5 minutes of their scheduled time under the baseline notification volume (A-18). Verification: test that schedules a batch of notifications and compares scheduled and actual times from the notification log. | BR-037; FR-NTF-008, FR-NTF-017 | Proposed (A-18); Pending (PD-26) |
| NFR-PRF-006 | Overdue innovations must be identified promptly. | An innovation that passes its target completion date without completion is marked Overdue within the proposed 60 minutes of the cut-off time (A-19). The cut-off time is defined in PD-25. Verification: test with innovations at the deadline boundary. | BR-016, BR-028; FR-DLN-004, FR-DLN-005 | Proposed (A-19); Pending (PD-25, PD-26) |
| NFR-PRF-007 | Background work must not slow down the user screens. | The response-time targets in NFR-PRF-001 are still met while the baseline notification volume is being sent at the same time. Verification: combined load test. | BR-035; FR-NTF-003; PDF §5.4 | Derived |
| NFR-PRF-008 | Performance must be tested before release. | A performance test report exists, covering NFR-PRF-001 to 007, with results compared to the agreed targets. | PDF §13 (Performance Testing) | Stated |

---

## 3. Scalability

**Purpose:** Allow the system to grow in users, data, and notifications without redesign.
**Source:** PDF §1.1 (large IT organisation), §7.3, §8.1 (Service-Based Architecture, Background Processing); BRD BR-005, BR-036; FRD FR-TWR-002, FR-NTF-007.

> The PDF describes "a large IT organization" with many towers but gives no numbers. See PD-18.

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-SCL-001 | The system must handle growth in the number of users. | The system meets the performance targets (NFR-PRF-001 to 004) at the proposed growth factor of 5 times the baseline users, by adding capacity only and without changing application functions (A-20). Verification: load test at 5 times the baseline, and design review of how capacity is added. | PDF §7.3 | Proposed (A-20); Pending (PD-18) |
| NFR-SCL-002 | The system must handle growth in the number of innovation records and history data. | At 5 times the baseline records (A-15, A-20), the response-time targets for lists, dashboards, and reports still hold. Verification: test with generated data at the increased volume. | PDF §7.3; BR-027 | Proposed (A-20); Pending (PD-18) |
| NFR-SCL-003 | The notification capacity must be increasable. | The notification engine can process 5 times the baseline notifications per day (A-20) by increasing the processing capacity, without changing reminder rules or application functions. Verification: test that sends the increased volume and checks NFR-PRF-005. | BR-033, BR-035; PDF §5.4, §8.1 | Proposed (A-20); Pending (PD-18) |
| NFR-SCL-004 | New towers must be added without changing the system. | An authorised administrator adds a new tower (if permitted by PD-10) and the system uses it for submission, review, dashboards, and reports with no software change. Verification: add a test tower and run a full innovation through the workflow. | BR-006; FR-TWR-002; PDF §1.1 | Derived; Pending (PD-10) |
| NFR-SCL-005 | Reminder and escalation rules must be changeable without software changes. | An administrator changes a rule and the new rule is applied to later reminders with no new software release. Verification: change a test rule and observe the next scheduled notification. | BR-036; FR-NTF-007, FR-ESC-004; PDF §5.2 | Stated |
| NFR-SCL-006 | Old data must be manageable as the data grows. | A rule exists for archiving or removing old data in line with the approved retention period, and the system continues to meet the response-time targets after the rule is applied. Verification: retention test at the end of the retention period. | PDF §7.3; BR-031 | Derived; Pending (PD-19) |

---

## 4. Reliability

**Purpose:** Make sure the system does the right thing consistently, including when parts fail.
**Source:** PDF §5.3, §5.4, §7.3, §13; BRD BR-023, BR-038 to BR-041; FRD FR-NTF-014 to 018.

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-REL-001 | The system must retry failed notifications. | A failed notification is retried according to the approved retry rules (number of attempts and interval, PD-13), and every attempt is recorded. Verification: simulate failure of each channel and check the attempts in the notification log. | BR-041; FR-NTF-018; PDF §5.4 | Stated; Pending (PD-13) |
| NFR-REL-002 | No due notification may be lost. | For 100% of due notifications, the notification log shows one final result: sent, failed after retries, or cancelled with a reason. Verification: scheduled-batch test that reconciles the schedule against the log. | BR-040; FR-NTF-017; PDF §5.4 | Derived |
| NFR-REL-003 | The same notification must not be sent twice by mistake. | In tests that include repeated scheduler runs and restarts, 0 duplicate notifications are sent for the same innovation, rule, and recipient, except for approved retries. Verification: repeat-run and restart tests. | BR-038; FR-NTF-016; PDF §5.3 (check f) | Stated |
| NFR-REL-004 | Completed innovations must receive no further reminders. | After an innovation is marked Completed, 0 reminders or escalations are sent for it. Verification: complete an innovation with reminders scheduled and check the log. | BR-023, BR-039; FR-NTF-015; PDF §5.3 | Stated |
| NFR-REL-005 | A failure in one channel must not stop the others. | When one channel (WhatsApp, email, or phone call) is unavailable, notifications on the other channels continue to be sent on time. Verification: disable one channel at a time during a test run. | BR-033; PDF §5.1 | Derived |
| NFR-REL-006 | Scheduled work must survive a restart. | After the notification engine or the system is restarted, no scheduled notification is lost or sent twice. How missed notifications are handled after downtime is decided in PD-39. Verification: restart test during a scheduled batch. | BR-035; FR-NTF-003; PDF §5.4 | Derived; Pending (PD-39) |
| NFR-REL-007 | Data must stay consistent when an action fails. | If a multi-step action fails (for example, approval with history, or assignment with scheduling), the data is left either fully updated or unchanged. Verification: fault-injection tests on approval, assignment, and completion. | FR-APR-009, FR-ASN-005, FR-PRG-008 | Derived |
| NFR-REL-008 | The system must give clear messages when an error occurs. | Users see a clear, non-technical message and no internal details. Errors are logged with enough detail for support. Verification: error-path tests and log review. | PDF §13 (Logging and Monitoring) | Derived |
| NFR-REL-009 | Notification timing must be consistent. | All scheduled times use one defined time basis. Proposed: timestamps stored in UTC and shown in the organisation's time zone (A-29). Verification: test across date boundaries and time zones. | PDF §5.2; FR-NTF-008 | Proposed (A-29); Pending (PD-16) |

---

## 5. Availability

**Purpose:** Make sure the system can be used and the notification engine keeps running when needed.
**Source:** PDF §5.4, §7.3, §13 (Logging and Monitoring, Backup and Recovery); BRD BR-035.

> The PDF gives no availability, backup, or recovery targets. The values below are **proposed assumptions** (A-21 to A-23).

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-AVL-001 | The system must be available for use. | Measured availability of the user-facing application is at least the proposed 99.5% per calendar month, excluding planned maintenance (A-21). Verification: availability monitoring report over a full month. | PDF §7.3 | Proposed (A-21); Pending (PD-34) |
| NFR-AVL-002 | Planned maintenance must be controlled. | Planned maintenance is announced to users in advance and done in an agreed window (PD-34). Verification: maintenance procedure review. | PDF §7.3 | Derived; Pending (PD-34) |
| NFR-AVL-003 | The notification engine must keep working even when users cannot log in. | When the user-facing application is stopped for a test, scheduled notifications continue to be sent within the target in NFR-PRF-005. Verification: stop the user interface and run a scheduled batch. | BR-035; FR-NTF-003; PDF §5.4 | Stated |
| NFR-AVL-004 | Data must be backed up. | Backups run at least daily and cover the innovation data, history, notification logs, audit logs, and configuration (A-23). Verification: backup job report. | PDF §13 (Backup and Recovery) | Proposed (A-23); Pending (PD-36) |
| NFR-AVL-005 | The system must be recoverable after a failure. | In a recovery test, the system is restored with no more than the proposed 24 hours of data loss (recovery point) and within the proposed 8 hours (recovery time) (A-22). A restore test is run at least once every 3 months (A-23). Verification: restore test report. | PDF §13 (Backup and Recovery) | Proposed (A-22, A-23); Pending (PD-34) |
| NFR-AVL-006 | The system must be monitored. | Availability of the application, the notification engine, and each external service connection is monitored, and an alert goes to the responsible person when one fails (who is decided in PD-40). Verification: simulate each failure and check that the alert arrives. | PDF §13 (Logging and Monitoring) | Stated; Pending (PD-40) |
| NFR-AVL-007 | The system must continue to work when an external service is down. | When WhatsApp, email, or telephony is unavailable, the rest of the system (submission, approval, assignment, progress, dashboards) continues to work, and the affected notifications are retried (NFR-REL-001). Verification: block each external service during a functional test. | BR-033; PDF §5.1, §8.2 | Derived |

---

## 6. Maintainability

**Purpose:** Make the system easy to understand, change, test, and support.
**Source:** PDF §6, §8, §13, §14, §21 (Rules 2, 4, 6, 7); BRD C-03, C-04.

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-MNT-001 | The system must have a modular structure. | The design separates presentation, application services, data, and external integrations as described in PDF §8.2. A change in one module (for example, reporting) does not require a change in unrelated modules. Verification: design review and a dependency review between modules. | PDF §8.1–8.2 | Stated |
| NFR-MNT-002 | External services must be replaceable. | Business logic does not depend on a specific WhatsApp, email, or telephony provider. Replacing a provider changes only the integration module. Verification: design review and a test with a substitute (simulated) provider. | PDF §8.2 (Layer 4); BR-033 | Derived; Pending (PD-15) |
| NFR-MNT-003 | Configuration must be kept outside the code. | Environment-specific values (database settings, service credentials, scheduler settings) are changed by configuration only, with no code change. Verification: deploy the same release to two environments with different configuration. | PDF §13 (Application Configuration, Environment Variables) | Stated |
| NFR-MNT-004 | All project documentation must be kept in the repository and kept current. | Requirements, architecture, database, workflow, API, UI, test, and deployment documents are in the repository in Markdown, in the folder structure of PDF §16. A change to a requirement or design updates the matching document in the same change. Verification: repository review at each phase end. | PDF §14, §16, §21 Rules 2, 4 | Stated |
| NFR-MNT-005 | All work must be under version control. | All documents and (later) source files are stored in Git with a change history. Verification: repository inspection. | PDF §21 Rule 7; §17 | Stated |
| NFR-MNT-006 | The system must be testable. | Each functional requirement has at least one test case linked to its ID. Core business logic (approval, assignment, deadline, pre-send checks, escalation) is covered by automated tests, with the proposed coverage of at least 70% of that logic (A-26). Verification: traceability review and a coverage report. | PDF §13; §21 Rule 6 | Proposed (A-26) |
| NFR-MNT-007 | The system must be supportable through logs. | Application and notification engine logs have enough detail (time, component, innovation ID, error) for support staff to find the cause of a failure without access to the source code. Verification: investigation exercise using only the logs. | PDF §13 (Logging and Monitoring) | Stated |
| NFR-MNT-008 | The deployment must be repeatable. | A written deployment guide allows a person who is new to the project to deploy the system to a clean environment, with the same result each time. Verification: deployment from the guide by a second person. | PDF §13, §16 (deployment_guide.md) | Stated |
| NFR-MNT-009 | Third-party components must be managed. | A list of third-party components and versions is kept. Known serious vulnerabilities are reviewed before each release. Verification: component list and vulnerability scan report. | PDF §13 (Security Testing) | Derived |
| NFR-MNT-010 | AI-generated content must be reviewed. | Every requirement, design, and code item produced with AI assistance is reviewed and approved by the student before it is accepted. Verification: approval records for each document. | PDF §6.2; §21 Rule 3; BRD C-04 | Stated |

---

## 7. Auditability

**Purpose:** Make it possible to find out who did what, when, and why.
**Source:** PDF §7.3, §9.1 (Approval_History, Notification_Logs, Escalation_Logs, Audit_Logs), §18; BRD BR-010, BR-025, BR-031, BR-032, BR-040; FRD FR-AUD-001 to 003.

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-AUD-001 | Important actions must be recorded in the audit log. | For each action type in the approved audit scope (PD-31), 100% of tests produce an audit entry. The proposed minimum scope is login events, submission, approval decisions, assignment and reassignment, deadline changes, progress updates, completion, escalation, and configuration changes. Verification: perform each action and check the log. | BR-032; FR-AUD-001; PDF §9.1 (Audit_Logs) | Stated; Pending (PD-31) |
| NFR-AUD-002 | Each audit entry must be complete. | Each entry contains the actor (user or system), the action, the affected record, the date and time, and the result. For changes to data, the entry also shows the old and new values. Verification: field check on a sample of entries for each action type. | BR-032; FR-AUD-001 | Derived |
| NFR-AUD-003 | Audit records must not be changed by users. | No screen or function allows a user, including Super Admin, to edit or delete audit entries. Verification: attempt to change or delete entries through every available function. | FR-AUD-002; PDF §7.3 | Derived |
| NFR-AUD-004 | Approval, notification, and escalation records must be complete. | 100% of approval decisions, notifications, and escalations produce a record in their history (FR-APR-009, FR-NTF-017, FR-ESC-005). Verification: reconcile test actions with the records. | BR-010, BR-025, BR-040; PDF §9.1 | Stated |
| NFR-AUD-005 | Date and time in records must be reliable. | All records use the same time basis (A-29) and the system clock is synchronised to a trusted source. Verification: compare the timestamps of test actions with a reference clock. | PDF §7.3 | Proposed (A-29) |
| NFR-AUD-006 | Authorised users must be able to find audit information. | An authorised user can search or filter the audit log by user, action, record, and date range, and get the result for the baseline data volume within the response-time target in A-17. Verification: search tests. | FR-AUD-003; PDF §7.3 | Derived; Pending (PD-30) |
| NFR-AUD-007 | Audit information must be kept for the required period. | Audit logs, approval history, notification history, and escalation history are kept for the approved retention period (PD-19, PD-31) and are available for review during that time. Verification: retention test. | FR-RPT-011; FR-AUD-003 | Pending (PD-19, PD-31) |
| NFR-AUD-008 | The history of a single innovation must be traceable from start to end. | For any innovation, an authorised user can see its full history: submission, decisions, assignments, deadline changes, progress updates, notifications, and escalations, in time order. Verification: trace a test innovation through the full workflow. | BR-010, BR-025, BR-031; FR-APR-009, FR-DLN-007, FR-PRG-003 | Derived |

---

## 8. Data Privacy

**Purpose:** Protect personal and confidential information of employees and the organisation.
**Source:** PDF §5.1, §7.3, §21 Rule 8; BRD C-05, PD-16, PD-19; FRD FR-NTF-012, FR-NTF-013, FR-RPT-010.

> The PDF names Data Privacy but does not say which laws or organisational policies apply, or where the data may be stored. These items are pending (PD-19, PD-33). The requirements below are written so that they can be matched to the confirmed rules.

**Personal and confidential data handled by the system (from the PDF):** employee names and roles, tower, WhatsApp number, phone number, email address, innovation content, attachments, progress updates, notification history, and audit logs.

| ID | Requirement | Acceptance Criteria | Basis | Type |
|---|---|---|---|---|
| NFR-PRV-001 | The system must collect only the personal data it needs. | Each personal data item stored by the system is linked to a stated purpose (for example, the phone number is used only for notifications). Data without a purpose is not collected. Verification: data inventory review against the database design. | PDF §21 Rule 8 | Derived |
| NFR-PRV-002 | Personal data must be visible only to users who need it. | Employee contact details are visible only to the roles approved in `user_roles_and_permissions.md`. Verification: role-based visibility test on each screen, report, and export. | BR-030; FR-RPT-010; PDF §3.2 | Derived; Pending (PD-30) |
| NFR-PRV-003 | Contact details must be partly hidden where full values are not needed. | Phone numbers and email addresses are shown in a masked form in lists, logs, and notification history, except where an approved role needs the full value. Verification: screen and log inspection. | FR-NTF-017, FR-RPT-008 | Derived |
| NFR-PRV-004 | Consent and permitted contact hours must be respected. | Notifications by WhatsApp and phone call are sent only to recipients who have the required consent, and only within the approved contact hours and time zone. Verification: test with recipients with and without consent and with times outside contact hours. | FR-NTF-012; PDF §5.1 | Pending (PD-16) |
| NFR-PRV-005 | Notification messages must contain only the necessary information. | Messages sent through external channels contain only the minimum information needed to act: the Innovation ID, the title, the deadline, and the required action (A-28). Confidential detail such as the full idea description is not sent. Verification: review of message templates and a sample of sent messages. | FR-NTF-011; PDF §21 Rule 8 | Proposed (A-28); Pending (PD-28, PD-37) |
| NFR-PRV-006 | The system must classify the confidentiality of innovation data. | A confidentiality level is defined for innovation content and attachments, and the access and protection rules follow it. Verification: classification record and access test. | PDF §21 Rule 8 | Pending (PD-37) |
| NFR-PRV-007 | Personal data must be kept only for the approved period and then removed or anonymised. | When the retention period ends (PD-19), the system removes or anonymises the personal data, and the removal is recorded. Verification: retention test with expired test data. | PDF §7.3 | Pending (PD-19) |
| NFR-PRV-008 | Requests to see, correct, or delete personal data must be supported. | The organisation can find all personal data of one employee and correct or delete it, as far as the applicable rules require and as far as audit needs allow. Verification: test with a sample employee record. | PDF §7.3 | Pending (PD-19, PD-33) |
| NFR-PRV-009 | External service providers must handle data under agreed terms. | For each provider that receives personal data (WhatsApp, email, telephony), the provider, the data sent, and the location of processing are recorded and approved before go-live. Verification: provider approval record. | PDF §5.1, §8.2, §21 Rule 8 | Pending (PD-15, PD-33) |
| NFR-PRV-010 | Real personal data must not be used in development and test. | Non-production environments use test data only. A check before each test cycle finds no real employee contact details or real confidential innovation content. Verification: data check on test environments. | PDF §21 Rule 8 | Derived |
| NFR-PRV-011 | Confidential company information must not be shared with external AI tools without authorisation. | During the project, no confidential company information, employee record, credential, API key, or sensitive business document is uploaded to an external AI tool without explicit organisational authorisation. Verification: project review checklist. | PDF §21 Rule 8; BRD C-05 | Stated |

---

## 9. Assumptions and Proposed Targets

These assumptions extend A-01 to A-14. They are **not confirmed**. Every numerical value is a **proposal for discussion**, not a target agreed with the organisation. Please confirm, change, or remove each one.

| ID | Assumption / Proposed Target | Reason | Used In | Related |
|---|---|---|---|---|
| A-15 | **Illustrative planning baseline for tests:** 1,000 registered users; 100 users at the same time; 10,000 innovation records; 5,000 notifications per day at peak. | The PDF gives no volumes. A baseline is needed to write measurable test criteria. Replace with real data. | NFR-PRF-001 to 007, NFR-SCL-001 to 003 | PD-18 |
| A-16 | Standard screens and actions respond within 3 seconds for 95% of requests. | A common planning value for business applications. Not from the PDF. | NFR-PRF-001 | PD-35 |
| A-17 | Dashboard loads within 5 seconds and standard reports are produced within 30 seconds, for 95% of requests. | Dashboards and reports read more data than standard screens. Not from the PDF. | NFR-PRF-002, NFR-PRF-003, NFR-AUD-006 | PD-35 |
| A-18 | At least 99% of due notifications start sending within 5 minutes of their scheduled time. | Reminders are planned by day, so a short delay does not affect the business. Not from the PDF. | NFR-PRF-005 | PD-26 |
| A-19 | Overdue status is set within 60 minutes of the cut-off time. | Escalation depends on a timely overdue status. Not from the PDF. | NFR-PRF-006 | PD-25, PD-26 |
| A-20 | The system must grow to 5 times the baseline by adding capacity only. | A growth margin for a large organisation. Not from the PDF. | NFR-SCL-001 to 003 | PD-18 |
| A-21 | Availability of the user-facing application is 99.5% per calendar month, excluding planned maintenance. | The PDF names availability but gives no target. | NFR-AVL-001 | PD-34 |
| A-22 | Recovery point is at most 24 hours of data loss, and recovery time is at most 8 hours. | Matches a daily backup (A-23). Not from the PDF. | NFR-AVL-005 | PD-34 |
| A-23 | Backups run at least daily. A restore test is run at least once every 3 months. | The PDF requires backup and recovery preparation (§13) but gives no schedule. | NFR-AVL-004, NFR-AVL-005 | PD-34, PD-36 |
| A-24 | Sessions end after 30 minutes of inactivity. | Common practice for business applications. Not from the PDF. | NFR-SEC-006 | PD-20 |
| A-25 | An account or source is blocked for 15 minutes after 5 failed login attempts. | Common practice. Not from the PDF. | NFR-SEC-005 | PD-20 |
| A-26 | Automated tests cover at least 70% of the core business logic. | A commonly used planning level. Not from the PDF. | NFR-MNT-006 | — |
| A-27 | A recognised list of common web application security risks (for example, the OWASP Top 10) is used as the reference for security testing. | The PDF requires security testing but names no reference. | NFR-SEC-010, NFR-SEC-014 | PD-33 |
| A-28 | Notification messages carry only the Innovation ID, title, deadline, and required action. | Reduces the personal and confidential data sent to external services. | NFR-PRV-005 | PD-28, PD-37 |
| A-29 | All timestamps are stored in UTC and shown in the organisation's time zone. | Avoids date errors across time zones. The organisation's time zone is not stated in the PDF. | NFR-REL-009, NFR-AUD-005 | PD-16 |
| A-30 | The eight quality attributes named in PDF §7.3 are the complete scope of this document. | The PDF lists exactly these eight attributes. | Scope | PD-38 |

---

## 10. Pending Decisions and Open Questions

PD-01 to PD-32 are defined in the BRD and FRD. The decisions used most in this document are listed in 10.1. The **new** decisions PD-33 to PD-40 are in 10.2.

### 10.1 Decisions from Earlier Documents Used Here

| ID | Topic | Used In |
|---|---|---|
| PD-09 | Attachment rules | NFR-SEC-011 |
| PD-10 | Tower changes | NFR-SCL-004 |
| PD-13 | Retry rules | NFR-REL-001 |
| PD-14 | Report content and frequency | NFR-PRF-003 |
| PD-15 | External service providers | NFR-MNT-002, NFR-PRV-009 |
| PD-16 | Contact details, consent, contact hours, time zone | NFR-PRV-004, NFR-REL-009 |
| PD-18 | Number of users, innovations, and notifications | NFR-PRF-004, NFR-SCL-001 to 003 |
| PD-19 | Data retention, security, and compliance rules | NFR-SEC-008, NFR-SCL-006, NFR-AUD-007, NFR-PRV-007, 008 |
| PD-20 | Authentication rules | NFR-SEC-004 to 006 |
| PD-25 | Definition of Overdue and cut-off time | NFR-PRF-006 |
| PD-26 | Monitoring frequency | NFR-PRF-005, 006 |
| PD-28 | Notification content | NFR-PRV-005 |
| PD-30 | Visibility by role | NFR-AUD-006, NFR-PRV-002 |
| PD-31 | Audit log scope and retention | NFR-SEC-013, NFR-AUD-001, 007 |

### 10.2 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-33 | Which data protection laws and organisational policies apply (for example, the organisation's own policy and the law of the country where it operates; for an organisation in India, the Digital Personal Data Protection Act, 2023 should be checked)? May personal data be processed outside the country? | Defines privacy requirements, provider choice, and data location (NFR-PRV-008, 009; NFR-SEC-010). | Architecture stage | Open |
| PD-34 | When must the system be available (business hours or 24 hours)? What downtime, maintenance window, recovery time, and data-loss limit are acceptable? | Replaces the proposed values A-21 and A-22. | Architecture and deployment stage | Open |
| PD-35 | What response times are acceptable, and when is the peak use (for example, month-end or the reminder time of day)? | Replaces the proposed values A-16 and A-17. | `test_plan.md` | Open |
| PD-36 | Where will the system be hosted (organisation's own data centre or a cloud service), and which environments are needed (development, test, production)? | Affects backup, availability, security, and deployment. The PDF proposes containers for deployment (§17), but the technology is not final. | Architecture stage | Open |
| PD-37 | How confidential are innovation ideas and attachments? Are there levels (for example, public, internal, confidential)? | Defines protection, access, and what can be sent in notifications. | `business_rules.md` | Open |
| PD-38 | Are usability, accessibility, browser and device support, and language support in scope? | The PDF does not list them. They are not covered in this document. | NFRD approval | Open |
| PD-39 | If the system is down at a scheduled time, what happens to the missed notifications (send late, skip, or reschedule)? | Defines recovery behaviour of the notification engine (NFR-REL-006). | `business_rules.md` | Open |
| PD-40 | Who is alerted when the application, the notification engine, or an external service fails, and who supports and maintains the system after go-live? | Defines monitoring and support (NFR-AVL-006). | Deployment stage | Open |

---

## Appendix A: Traceability

This table shows which business and functional requirements each quality attribute supports.

| Attribute | Supports Business Requirements | Supports Functional Requirements | PDF Sections |
|---|---|---|---|
| Security (SEC) | BR-030, BR-033 | FR-AUTH-001 to 010, FR-SUB-008, FR-NTF-012, FR-AUD-001 | §3.2, §5.1, §11, §13, §21 |
| Performance (PRF) | BR-016, BR-027, BR-028, BR-029, BR-035, BR-037 | FR-DLN-004, 005, FR-DSH-001 to 010, FR-RPT-001 to 005, FR-NTF-003, 008 | §5.4, §7.3, §13 |
| Scalability (SCL) | BR-005, BR-006, BR-031, BR-033, BR-036 | FR-TWR-002, FR-NTF-007, FR-ESC-004 | §1.1, §5.2, §7.3, §8.1 |
| Reliability (REL) | BR-023, BR-038, BR-039, BR-040, BR-041 | FR-NTF-014 to 018, FR-APR-009, FR-ASN-005, FR-PRG-008 | §5.3, §5.4, §7.3 |
| Availability (AVL) | BR-033, BR-035 | FR-NTF-003 | §5.4, §7.3, §13 |
| Maintainability (MNT) | BR-033, BRD C-03, C-04 | FR-AUD-004 | §6, §8, §13, §14, §16, §21 |
| Auditability (AUD) | BR-010, BR-025, BR-031, BR-032, BR-040 | FR-AUD-001 to 003, FR-APR-009, FR-ESC-005, FR-NTF-017, FR-RPT-011 | §7.3, §9.1, §18 |
| Data Privacy (PRV) | BR-030, BR-033, BRD C-05 | FR-NTF-011, 012, 013, FR-RPT-008, 010 | §5.1, §7.3, §21 |

---

## Appendix B: Requirement Count Summary

| Attribute | Code | Total | Stated | Derived | Proposed (assumption) | With a pending decision |
|---|---|---|---|---|---|---|
| 1. Security | SEC | 14 | 3 | 8 | 3 | 6 |
| 2. Performance | PRF | 8 | 1 | 1 | 6 | 6 |
| 3. Scalability | SCL | 6 | 1 | 2 | 3 | 5 |
| 4. Reliability | REL | 9 | 3 | 5 | 1 | 3 |
| 5. Availability | AVL | 7 | 2 | 2 | 3 | 5 |
| 6. Maintainability | MNT | 10 | 7 | 2 | 1 | 1 |
| 7. Auditability | AUD | 8 | 2 | 4 | 1 | 3 |
| 8. Data Privacy | PRV | 11 | 1 | 4 | 1 | 7 |
| **Total** | | **73** | **20** | **28** | **19** | **36** |

> A requirement can have more than one type, for example Stated with a Pending detail, so the type columns do not add up to the total. Requirements with the type **Proposed** use a target value that is an assumption (A-15 to A-30), not a confirmed target.

---

## Appendix C: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] Each requirement is supported by the project PDF or by a business or functional requirement.
- [ ] Every proposed target (A-15 to A-30) is confirmed, changed, or removed. None is treated as confirmed.
- [ ] Requirements marked **Derived** are confirmed or removed.
- [ ] Pending decisions PD-33 to PD-40 have an owner and a plan.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md` | Stage 1 | Draft v0.3 (approval pending) |
| `functional_requirements.md` | Stage 1 | Draft v0.1 (approval pending) |
| `non_functional_requirements.md` (this document) | Stage 1 | Draft v0.1 for review |
| `user_roles_and_permissions.md` | Stage 1 | Not started |
| `business_rules.md` | Stage 1 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
