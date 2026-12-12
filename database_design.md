# Database Design

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `database_design.md`
**Location in repository:** `docs/03_Database/database_design.md`
**Stage:** Stage 3 – Database Design
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Confirmed database:** Microsoft SQL Server. Entity Framework Core is the confirmed ORM. Exact server version and edition remain to be selected.
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§9, §9.1, §5, §12)
**Parent documents:** Stage 1 requirement documents (`business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md`), `system_architecture.md`, `technology_stack.md`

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
- [1. Database Overview](#1-database-overview)
- [2. Proposed Database Tables](#2-proposed-database-tables)
- [3. Primary Keys](#3-primary-keys)
- [4. Foreign Keys](#4-foreign-keys)
- [5. Required Fields and Constraints](#5-required-fields-and-constraints)
- [6. User and Role Data](#6-user-and-role-data)
- [7. Innovation Submission Data](#7-innovation-submission-data)
- [8. Approval and Assignment Data](#8-approval-and-assignment-data)
- [9. Progress Tracking and Deadline Data](#9-progress-tracking-and-deadline-data)
- [10. Notification Data](#10-notification-data)
- [11. Escalation Records](#11-escalation-records)
- [12. Audit Logs and System Data](#12-audit-logs-and-system-data)
- [13. Dashboard and Reporting Data Requirements](#13-dashboard-and-reporting-data-requirements)
- [14. Data Security, Privacy, and Retention](#14-data-security-privacy-and-retention)
- [15. Data Volume (Illustrative)](#15-data-volume-illustrative)
- [16. Entity Relationship Diagrams](#16-entity-relationship-diagrams)
- [17. Assumptions](#17-assumptions)
- [18. Pending Clarifications](#18-pending-clarifications)
- [Appendix A: Traceability from Functional Modules to Tables](#appendix-a-traceability-from-functional-modules-to-tables)
- [Appendix B: Coverage of the PDF Table List](#appendix-b-coverage-of-the-pdf-table-list)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

This document describes **what data the system stores and how it is organised**. For every table it gives the purpose, the important columns and data types, the primary key, the foreign keys, and the required fields and constraints. It is the base for `database_relationships.md`, `database_schema.sql`, and `er_diagram.mmd` (PDF §9.2).

### What This Document Does Not Contain

- **No SQL scripts.** The schema script (`database_schema.sql`) is a later step and will be written only after this design is approved.
- **No source code.**
- Constraint expressions such as `CHECK (ProgressPercent BETWEEN 0 AND 100)` are written as short descriptions of the rule. They are **not** executable scripts.
- The backend is confirmed as ASP.NET Core Web API using C#; the database access layer uses Entity Framework Core.

### Database Platform

**CONFIRMED:** Microsoft SQL Server. Entity Framework Core is the selected ORM. The database remains relational and must use SQL Server-compatible types, keys, constraints and indexes.

Microsoft SQL Server is the **CONFIRMED** database platform and Entity Framework Core is the **CONFIRMED** ORM. The exact SQL Server version and edition are not yet selected (PD-68). The data types in this document follow SQL Server.

### Labels

| Label | Meaning |
|---|---|
| **PDF §9.1** | The table is in the table list of the project PDF. |
| **Proposed** | The table is not in the PDF list. It is proposed here because an approved requirement needs it. It is an assumption and needs approval. |
| **Pending (PD-xx)** | The design is partial because a requirement is unclear. The clarification is listed in [Section 18](#18-pending-clarifications). |

Where a column or rule depends on an unclear requirement, the text says **pending** and names the decision. Nothing is guessed silently.

### Identifiers Used from Other Documents

| Identifier | Meaning |
|---|---|
| BR, FR, NFR, RULE, PRM, GAR | Requirement, rule, permission, and access-rule IDs from the Stage 1 documents |
| APP-xx, NE-xx, DAT-xx | Component IDs from `system_architecture.md` |
| A-01 to A-90, PD-01 to PD-73 | Existing assumptions and pending decisions |
| A-91 onward, PD-74 onward | New in this document |

---

## 1. Database Overview

### 1.1 Purpose and Scope

The database is the **system of record** for the AI Innovation Tracking & Automated Follow-up Management System (A-68 in `system_architecture.md`). It stores the users and roles, the towers, the innovation records and their history, the approval and assignment data, progress and deadline data, the reminder rules and the stored notification schedule, the notification history, the escalation records, and the audit logs. Only the backend services access it. The frontend and the external providers never do.

The database has **33 tables**: 12 from the PDF list (§9.1) and 21 proposed additions. It has 313 columns and 84 foreign keys.

### 1.2 What the Database Must Support

| Need | Source | Main Tables |
|---|---|---|
| Employee submissions with a unique Innovation ID, tower, and attachments | BR-001 to BR-005 | Innovations, Attachments, Towers |
| Role-based access with tower and record scope | BR-030; PDF §3.2 | Roles, Permissions, Role_Permissions, Employees |
| Review decisions with history | BR-008 to BR-011 | Approval_History, Innovation_Status_History |
| Assignment to an employee or team, and changes | BR-012, BR-013 | Innovation_Assignments, Teams, Team_Members |
| Target dates, extensions, and deadline history | BR-014 to BR-017 | Innovations, Innovation_Deadline_History, Extension_Requests |
| Progress tracking and final review | BR-018 to BR-023 | Innovation_Updates, Final_Reviews |
| Configurable reminder and escalation rules | BR-036; PDF §5.2 | Reminder_Rules, Reminder_Rule_Steps, Reminder_Rule_Step_Channels, Notification_Templates |
| A stored schedule that survives restarts, with no lost or duplicate notifications | NFR-REL-002, NFR-REL-003, NFR-REL-006 | Planned_Notifications, Domain_Event_Outbox |
| Notification history and escalation records | BR-025, BR-031, BR-040 | Notification_Logs, Escalation_Logs |
| Audit logs | BR-032; NFR-AUD-001 to 008 | Audit_Logs |
| Dashboards and reports | BR-027 to BR-029 | See Section 13 |
| Privacy of employee data | NFR-PRV-001 to 011 | Employee_Contact_Channels, Employees |

### 1.3 Design Principles and Conventions

| Topic | Convention | Reference |
|---|---|---|
| Table names | The 12 tables of the PDF keep their PDF names (for example `Innovation_Assignments`). New tables use the same style: words with initial capitals, joined by underscores. | A-91 |
| Column names | PascalCase (for example `TargetCompletionDate`). Key columns end in `Id`. | A-91 |
| Primary keys | A generated whole-number key for each table. BIGINT for the high-volume log tables, INT for other tables. The readable Innovation ID (for example INV-1001) is a separate unique column, `InnovationCode`. | A-92 |
| Date and time | All date-times are DATETIME2 in **UTC**. Dates without a time use DATE. The application shows them in the organisation's time zone. | A-93, A-29 |
| Text | NVARCHAR (Unicode), so that names and text in any language can be stored. | A-94, PD-78 |
| Deleting data | Business data is **never deleted** by the application. Rows are set inactive or given a status. All foreign keys use NO ACTION. Removal happens only through an approved retention job. | A-95, PD-19 |
| History and logs | History and log tables are **append-only**. The application account has no right to change or delete their rows. | A-96, NFR-AUD-003 |
| Current state and history | Innovations keeps the **current** status, target date, progress, and overdue marker. Each change is also written to a history table in the same transaction. | A-97 |
| Concurrent changes | A ROWVERSION column on Innovations, Employees, and Planned_Notifications stops two users from changing the same row at once (FR-APR-010). | A-107 |
| Allowed values | Stable lists use CHECK constraints. Lists that can change (statuses, priorities, channels, notification types) use lookup tables. | Section 5 |
| Audit columns | Configuration tables have CreatedAt, UpdatedAt, and UpdatedByEmployeeId. Changes to configuration are also audited (GAR-09). | FR-AUD-001 |
| Personal data | Contact values are protected at rest and masked when shown. Notification history stores masked values. | NFR-SEC-008, NFR-PRV-003 |

### 1.4 Data Domains

| Domain | Tables | From PDF §9.1 | Proposed or Pending | Columns |
|---|---|---|---|---|
| 6. User and Role Data | 7 | 3 | 4 | 64 |
| 7. Innovation Submission Data | 5 | 2 | 3 | 49 |
| 8. Approval and Assignment Data | 5 | 2 | 3 | 37 |
| 9. Progress Tracking and Deadline Data | 4 | 1 | 3 | 38 |
| 10. Notification Data | 8 | 2 | 6 | 82 |
| 11. Escalation Records | 1 | 1 | 0 | 13 |
| 12. Audit Logs and System Data | 3 | 1 | 2 | 30 |
| **Total** | **33** | **12** | **21** | **313** |

### 1.5 Where Each Table Is Described

Sections 6 to 12 describe the tables by domain, in the order of your design list: user and role data, innovation submission data, approval and assignment data, progress tracking data, notification history, escalation records, and audit logs. Section 13 describes the data needed by dashboards and reports.

---

## 2. Proposed Database Tables

### 2.1 Table Catalogue

The catalogue shows every table with its domain, source, owning component, and purpose. The owning component is the only component that changes the table (`system_architecture.md` Section 6.3).

| # | Table | Domain | Source | Owner | Purpose | Details |
|---|---|---|---|---|---|---|
| 1 | `Towers` | User and Role Data | PDF §9.1 | APP-04 | Holds the IT towers used to organise innovations and to route reviews. | [6.1](#61-towers) |
| 2 | `Roles` | User and Role Data | PDF §9.1 | APP-04 | Holds the six user roles. | [6.2](#62-roles) |
| 3 | `Permissions` | User and Role Data | Proposed (A-99) | APP-03 | Holds the permissions (PRM-xxx) from the role-permission matrix, so that the matrix is reference data and not written into screens (A-76). | [6.3](#63-permissions) |
| 4 | `Role_Permissions` | User and Role Data | Proposed (A-99) | APP-03 | Links each role to the permissions it is **granted**, with the data scope. | [6.4](#64-role_permissions) |
| 5 | `Employees` | User and Role Data | PDF §9.1 | APP-04 | Holds employee and user master data: identity, role, tower, and active status. | [6.5](#65-employees) |
| 6 | `User_Credentials` | User and Role Data | Proposed; Pending (PD-20) | APP-02 | Holds login security data for users that the system authenticates itself. | [6.6](#66-user_credentials) |
| 7 | `Employee_Contact_Channels` | User and Role Data | Proposed; Pending (PD-16) | APP-04 | Holds the WhatsApp and phone numbers of employees, with the consent status for each. | [6.7](#67-employee_contact_channels) |
| 8 | `Innovation_Statuses` | Innovation Submission Data | Proposed; Pending (PD-05) | APP-12 | Lookup of innovation statuses. | [7.1](#71-innovation_statuses) |
| 9 | `Priorities` | Innovation Submission Data | Proposed; Pending (PD-05) | APP-05 | Lookup of priority values. | [7.2](#72-priorities) |
| 10 | `Innovations` | Innovation Submission Data | PDF §9.1 | APP-05 | The main record of each innovation idea. | [7.3](#73-innovations) |
| 11 | `Innovation_Status_History` | Innovation Submission Data | Proposed (A-97) | APP-05 | Keeps every status change of an innovation, so that the full history can be shown and reports can look back in time. | [7.4](#74-innovation_status_history) |
| 12 | `Attachments` | Innovation Submission Data | PDF §9.1 | APP-05 | Holds the details of supporting documents attached to an innovation. | [7.5](#75-attachments) |
| 13 | `Approval_History` | Approval and Assignment Data | PDF §9.1 | APP-06 | Records every decision of a Tower Lead on a submission: approve, reject, or request modification. | [8.1](#81-approval_history) |
| 14 | `Innovation_Assignments` | Approval and Assignment Data | PDF §9.1 | APP-07 | Records who an innovation is assigned to. | [8.2](#82-innovation_assignments) |
| 15 | `Teams` | Approval and Assignment Data | Proposed; Pending (PD-17) | APP-07 | Holds teams that an innovation can be assigned to. | [8.3](#83-teams) |
| 16 | `Team_Members` | Approval and Assignment Data | Proposed; Pending (PD-17) | APP-07 | Links employees to teams. | [8.4](#84-team_members) |
| 17 | `Innovation_Project_Managers` | Approval and Assignment Data | Proposed; Pending (PD-46) | APP-04 | Links an innovation to the Project Manager who monitors it. | [8.5](#85-innovation_project_managers) |
| 18 | `Innovation_Updates` | Progress Tracking and Deadline Data | PDF §9.1 | APP-09 | Records every progress update made by the assignee. | [9.1](#91-innovation_updates) |
| 19 | `Final_Reviews` | Progress Tracking and Deadline Data | Proposed; Pending (PD-08, PD-53) | APP-09 | Records each submission of completed work and the manager's final review. | [9.2](#92-final_reviews) |
| 20 | `Innovation_Deadline_History` | Progress Tracking and Deadline Data | Proposed | APP-08 | Keeps every target date that was set or changed, with the reason, so that the previous date is never lost (FR-DLN-007). | [9.3](#93-innovation_deadline_history) |
| 21 | `Extension_Requests` | Progress Tracking and Deadline Data | Proposed; Pending (PD-11) | APP-08 | Holds requests to extend a deadline and their decisions. | [9.4](#94-extension_requests) |
| 22 | `Notification_Channels` | Notification Data | Proposed | APP-04 | Lookup of the three notification channels. | [10.1](#101-notification_channels) |
| 23 | `Notification_Types` | Notification Data | Proposed; Pending (PD-28) | APP-04 | Lookup of notification types. | [10.2](#102-notification_types) |
| 24 | `Reminder_Rules` | Notification Data | PDF §9.1 | NE-02 | Holds the reminder and escalation rule sets that the administrator configures. | [10.3](#103-reminder_rules) |
| 25 | `Reminder_Rule_Steps` | Notification Data | Proposed (A-100) | NE-02 | Holds the steps of a rule set: when each notification is sent, what type it is, and who receives it. | [10.4](#104-reminder_rule_steps) |
| 26 | `Reminder_Rule_Step_Channels` | Notification Data | Proposed | NE-02 | Links a step to one or more channels, because a step can use more than one channel (for example WhatsApp and Email on Day 14). | [10.5](#105-reminder_rule_step_channels) |
| 27 | `Notification_Templates` | Notification Data | Proposed; Pending (PD-28) | NE-04 | Holds the message text for each notification type, channel, and language. | [10.6](#106-notification_templates) |
| 28 | `Planned_Notifications` | Notification Data | Proposed (A-70) | NE-01 | Holds the schedule: one row for each step, channel, and recipient of an assigned innovation. | [10.7](#107-planned_notifications) |
| 29 | `Notification_Logs` | Notification Data | PDF §9.1 | NE-10 | The notification history. | [10.8](#108-notification_logs) |
| 30 | `Escalation_Logs` | Escalation Records | PDF §9.1 | NE-09 | Records each escalation of an overdue innovation. | [11.1](#111-escalation_logs) |
| 31 | `Audit_Logs` | Audit Logs and System Data | PDF §9.1 | APP-11 | A trusted record of system activity: who did what, when, and to which record. | [12.1](#121-audit_logs) |
| 32 | `Domain_Event_Outbox` | Audit Logs and System Data | Proposed (A-71) | APP-13 | Holds domain events that were saved together with a data change and wait to be passed on to the Notification Engine and other consumers, so that no event is lost. | [12.2](#122-domain_event_outbox) |
| 33 | `System_Settings` | Audit Logs and System Data | Proposed; Pending (PD-28) | APP-04 | Holds non-secret system settings that the Super Admin manages. | [12.3](#123-system_settings) |

### 2.2 Tables Added to the PDF List

All 12 tables of PDF §9.1 are included (see Appendix B). The tables below are **additions**. Each is needed by an approved requirement and is marked Proposed or Pending.

| Added Table | Why It Is Needed |
|---|---|
| `Permissions` | The role-permission matrix is kept as reference data (A-76). |
| `Role_Permissions` | Links roles to granted permissions with a data scope (BR-030, GAR-01). |
| `User_Credentials` | Login security data, if the system authenticates users itself (FR-AUTH-010; PD-20). |
| `Employee_Contact_Channels` | WhatsApp and phone contacts and consent (FR-NTF-012, FR-NTF-013; PD-16). |
| `Innovation_Statuses` | Status list that is not fixed yet (PD-05). |
| `Priorities` | Priority values that are not fixed yet (PD-05). |
| `Innovation_Status_History` | History of status changes (NFR-AUD-008; reporting over time). |
| `Teams` | Assignment to a team (BR-012; PD-17). |
| `Team_Members` | Members of a team (PD-17). |
| `Innovation_Project_Managers` | Scope "assigned" for the Project Manager (PD-46). |
| `Final_Reviews` | Submission for review and the manager's final review (BR-021, BR-022). |
| `Innovation_Deadline_History` | Previous target dates must not be lost (FR-DLN-007). |
| `Extension_Requests` | Extension requests and decisions (BR-017; PD-11). |
| `Notification_Channels` | The three channels as reference data (BR-033). |
| `Notification_Types` | Notification types as reference data (PDF §5.2). |
| `Reminder_Rule_Steps` | A rule set has several steps (PDF §5.2 sample schedule). |
| `Reminder_Rule_Step_Channels` | A step can use more than one channel (Day 14: WhatsApp + Email). |
| `Notification_Templates` | Message text per type, channel, and language (PD-28). |
| `Planned_Notifications` | The stored schedule (A-70; NFR-REL-002, NFR-REL-006). |
| `Domain_Event_Outbox` | Reliable event publishing (A-71; NFR-REL-002). |
| `System_Settings` | System Settings screen (PDF §12). |

---

### 2.3 PDF Baseline Tables and Additional Tables

The original PDF §9.1 proposes these 12 baseline tables:

`Employees`, `Towers`, `Roles`, `Innovations`, `Innovation_Assignments`, `Innovation_Updates`, `Approval_History`, `Reminder_Rules`, `Notification_Logs`, `Escalation_Logs`, `Attachments`, and `Audit_Logs`.

These remain the baseline. Additional tables in this design are not automatically approved simply because they appear in a detailed model. Keep an additional table only where it supports a confirmed requirement or a clearly identified derived design need. Mark tables that depend on an unapproved process or technical decision as **PROPOSED** or **PENDING**. In particular, tables for deadline-extension workflow, final-review resubmission, teams, planned notification scheduling, notification templates, role-permission mapping, provider channels, and event/outbox processing require confirmation of the related business rules or implementation design before they are treated as final.

The additional tables must be reviewed together with `database_relationships.md`; no relationship may refer to a table or key that is absent from `database_design.md`.

## 3. Primary Keys

| Table | Primary Key | Data Type | Strategy |
|---|---|---|---|
| `Towers` | TowerId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Roles` | RoleId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Permissions` | PermissionId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Role_Permissions` | RoleId, PermissionId | INT, INT | Composite key (link table) |
| `Employees` | EmployeeId | INT | Surrogate key, generated automatically (IDENTITY) |
| `User_Credentials` | EmployeeId | INT | Shared key: the key is also the foreign key (one row per parent) |
| `Employee_Contact_Channels` | ContactChannelId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Innovation_Statuses` | StatusId | SMALLINT | Surrogate key, generated automatically (IDENTITY) |
| `Priorities` | PriorityId | TINYINT | Surrogate key, generated automatically (IDENTITY) |
| `Innovations` | InnovationId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Innovation_Status_History` | StatusHistoryId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Attachments` | AttachmentId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Approval_History` | ApprovalHistoryId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Innovation_Assignments` | AssignmentId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Teams` | TeamId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Team_Members` | TeamId, EmployeeId | INT, INT | Composite key (link table) |
| `Innovation_Project_Managers` | InnovationId, ProjectManagerEmployeeId | INT, INT | Composite key (link table) |
| `Innovation_Updates` | UpdateId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Final_Reviews` | FinalReviewId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Innovation_Deadline_History` | DeadlineHistoryId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Extension_Requests` | ExtensionRequestId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Notification_Channels` | ChannelId | TINYINT | Surrogate key, generated automatically (IDENTITY) |
| `Notification_Types` | NotificationTypeId | SMALLINT | Surrogate key, generated automatically (IDENTITY) |
| `Reminder_Rules` | ReminderRuleId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Reminder_Rule_Steps` | RuleStepId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Reminder_Rule_Step_Channels` | RuleStepId, ChannelId | INT, TINYINT | Composite key (link table) |
| `Notification_Templates` | TemplateId | INT | Surrogate key, generated automatically (IDENTITY) |
| `Planned_Notifications` | PlannedNotificationId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Notification_Logs` | NotificationLogId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Escalation_Logs` | EscalationLogId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Audit_Logs` | AuditLogId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `Domain_Event_Outbox` | EventId | BIGINT | Surrogate key, generated automatically (IDENTITY). High-volume table, so BIGINT |
| `System_Settings` | SettingKey | NVARCHAR(100) | Natural key (setting name) |

---

## 4. Foreign Keys

All foreign keys are listed below. **On delete** is NO ACTION for all of them, because business data and history are never deleted by the application (A-95). A purge, if required, is done by a retention job in a safe order (PD-19).

| # | Child Table | Column | Parent Table | Parent Column | Required | On Delete |
|---|---|---|---|---|---|---|
| 1 | `Towers` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 2 | `Role_Permissions` | RoleId | `Roles` | RoleId | Yes | NO ACTION |
| 3 | `Role_Permissions` | PermissionId | `Permissions` | PermissionId | Yes | NO ACTION |
| 4 | `Role_Permissions` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 5 | `Employees` | RoleId | `Roles` | RoleId | Yes | NO ACTION |
| 6 | `Employees` | TowerId | `Towers` | TowerId | No | NO ACTION |
| 7 | `Employees` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 8 | `User_Credentials` | EmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 9 | `Employee_Contact_Channels` | EmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 10 | `Employee_Contact_Channels` | ChannelId | `Notification_Channels` | ChannelId | Yes | NO ACTION |
| 11 | `Employee_Contact_Channels` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 12 | `Innovations` | TowerId | `Towers` | TowerId | Yes | NO ACTION |
| 13 | `Innovations` | SubmittedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 14 | `Innovations` | PriorityId | `Priorities` | PriorityId | No | NO ACTION |
| 15 | `Innovations` | StatusId | `Innovation_Statuses` | StatusId | Yes | NO ACTION |
| 16 | `Innovations` | VerifiedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 17 | `Innovations` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 18 | `Innovation_Status_History` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 19 | `Innovation_Status_History` | FromStatusId | `Innovation_Statuses` | StatusId | No | NO ACTION |
| 20 | `Innovation_Status_History` | ToStatusId | `Innovation_Statuses` | StatusId | Yes | NO ACTION |
| 21 | `Innovation_Status_History` | ChangedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 22 | `Attachments` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 23 | `Attachments` | UploadedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 24 | `Approval_History` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 25 | `Approval_History` | DecidedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 26 | `Approval_History` | DecidedByRoleId | `Roles` | RoleId | Yes | NO ACTION |
| 27 | `Innovation_Assignments` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 28 | `Innovation_Assignments` | AssigneeEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 29 | `Innovation_Assignments` | AssigneeTeamId | `Teams` | TeamId | No | NO ACTION |
| 30 | `Innovation_Assignments` | AssignedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 31 | `Innovation_Assignments` | AssignedByRoleId | `Roles` | RoleId | Yes | NO ACTION |
| 32 | `Innovation_Assignments` | PreviousAssignmentId | `Innovation_Assignments` | AssignmentId | No | NO ACTION |
| 33 | `Teams` | TowerId | `Towers` | TowerId | No | NO ACTION |
| 34 | `Teams` | LeadEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 35 | `Teams` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 36 | `Team_Members` | TeamId | `Teams` | TeamId | Yes | NO ACTION |
| 37 | `Team_Members` | EmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 38 | `Innovation_Project_Managers` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 39 | `Innovation_Project_Managers` | ProjectManagerEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 40 | `Innovation_Project_Managers` | LinkedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 41 | `Innovation_Updates` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 42 | `Innovation_Updates` | AssignmentId | `Innovation_Assignments` | AssignmentId | No | NO ACTION |
| 43 | `Innovation_Updates` | UpdatedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 44 | `Final_Reviews` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 45 | `Final_Reviews` | SubmittedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 46 | `Final_Reviews` | ReviewedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 47 | `Final_Reviews` | ReviewedByRoleId | `Roles` | RoleId | No | NO ACTION |
| 48 | `Innovation_Deadline_History` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 49 | `Innovation_Deadline_History` | ExtensionRequestId | `Extension_Requests` | ExtensionRequestId | No | NO ACTION |
| 50 | `Innovation_Deadline_History` | ChangedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 51 | `Extension_Requests` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 52 | `Extension_Requests` | RequestedByEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 53 | `Extension_Requests` | DecidedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 54 | `Reminder_Rules` | TowerId | `Towers` | TowerId | No | NO ACTION |
| 55 | `Reminder_Rules` | PriorityId | `Priorities` | PriorityId | No | NO ACTION |
| 56 | `Reminder_Rules` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 57 | `Reminder_Rule_Steps` | ReminderRuleId | `Reminder_Rules` | ReminderRuleId | Yes | NO ACTION |
| 58 | `Reminder_Rule_Steps` | NotificationTypeId | `Notification_Types` | NotificationTypeId | Yes | NO ACTION |
| 59 | `Reminder_Rule_Step_Channels` | RuleStepId | `Reminder_Rule_Steps` | RuleStepId | Yes | NO ACTION |
| 60 | `Reminder_Rule_Step_Channels` | ChannelId | `Notification_Channels` | ChannelId | Yes | NO ACTION |
| 61 | `Notification_Templates` | NotificationTypeId | `Notification_Types` | NotificationTypeId | Yes | NO ACTION |
| 62 | `Notification_Templates` | ChannelId | `Notification_Channels` | ChannelId | Yes | NO ACTION |
| 63 | `Notification_Templates` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 64 | `Planned_Notifications` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 65 | `Planned_Notifications` | AssignmentId | `Innovation_Assignments` | AssignmentId | Yes | NO ACTION |
| 66 | `Planned_Notifications` | RuleStepId | `Reminder_Rule_Steps` | RuleStepId | Yes | NO ACTION |
| 67 | `Planned_Notifications` | ChannelId | `Notification_Channels` | ChannelId | Yes | NO ACTION |
| 68 | `Planned_Notifications` | RecipientEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 69 | `Notification_Logs` | PlannedNotificationId | `Planned_Notifications` | PlannedNotificationId | No | NO ACTION |
| 70 | `Notification_Logs` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 71 | `Notification_Logs` | RecipientEmployeeId | `Employees` | EmployeeId | Yes | NO ACTION |
| 72 | `Notification_Logs` | ChannelId | `Notification_Channels` | ChannelId | Yes | NO ACTION |
| 73 | `Notification_Logs` | NotificationTypeId | `Notification_Types` | NotificationTypeId | Yes | NO ACTION |
| 74 | `Notification_Logs` | TemplateId | `Notification_Templates` | TemplateId | No | NO ACTION |
| 75 | `Notification_Logs` | EscalationLogId | `Escalation_Logs` | EscalationLogId | No | NO ACTION |
| 76 | `Escalation_Logs` | InnovationId | `Innovations` | InnovationId | Yes | NO ACTION |
| 77 | `Escalation_Logs` | AssignmentId | `Innovation_Assignments` | AssignmentId | No | NO ACTION |
| 78 | `Escalation_Logs` | RuleStepId | `Reminder_Rule_Steps` | RuleStepId | No | NO ACTION |
| 79 | `Escalation_Logs` | ResponsibleManagerEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 80 | `Escalation_Logs` | AssigneeEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 81 | `Audit_Logs` | ActorEmployeeId | `Employees` | EmployeeId | No | NO ACTION |
| 82 | `Audit_Logs` | ActorRoleId | `Roles` | RoleId | No | NO ACTION |
| 83 | `Audit_Logs` | InnovationId | `Innovations` | InnovationId | No | NO ACTION |
| 84 | `System_Settings` | UpdatedByEmployeeId | `Employees` | EmployeeId | No | NO ACTION |

---

## 5. Required Fields and Constraints

### 5.1 General Rules

| Rule | Description |
|---|---|
| Required fields | Every column marked **Required = Yes** is NOT NULL. Each table section lists its required columns. |
| Defaults | Defaults are shown with the column (for example IsActive is 1, ProgressPercent is 0). |
| Unique values | Business identifiers are unique (for example InnovationCode, WorkEmail, TowerCode). Unique constraints and unique indexes are listed per table. |
| Allowed values | Stable code lists are protected by CHECK constraints (for example Decision, AssigneeType, ScopeCode). Changeable lists use lookup tables. |
| Number ranges | Progress is 0 to 100. Counts such as AttemptCount cannot be negative. |
| Either-or columns | Where only one of two columns may be filled, a CHECK constraint enforces it (for example the assignee is an employee or a team). |
| One current row | A filtered unique index allows only one current assignment per innovation, and at most one pending extension request per innovation (the second is pending, PD-11). |
| One decision per version | A unique constraint on InnovationId and SubmissionVersion in Approval_History allows only one decision per submission version (FR-APR-010). |
| Business rules across rows | Rules that need other rows or the current status (for example, a target date is required before In Progress, or only approved innovations can be assigned) are enforced by the services and the rules module (APP-12), not by table constraints. |
| Text length | Text columns have a maximum length. Long free text (for example the description) uses NVARCHAR(MAX). |
| Time | Times are UTC (A-93). The target completion date is a date only. The cut-off time on that date is pending (PD-25). |
| No secrets | Passwords are stored only as hashes. Keys, tokens, and provider credentials are never stored in the database (NFR-SEC-004, NFR-SEC-009). |

### 5.2 Constraint Summary by Table

| Table | Constraints (summary) |
|---|---|
| `Towers` | UNIQUE: TowerCode, TowerName |
| `Roles` | UNIQUE: RoleCode, RoleName |
| `Permissions` | UNIQUE: PermissionCode |
| `Role_Permissions` | CHECK (ScopeCode IN ('ALL','OWN_TOWER','OWN','ASSIGNED')); CHECK (BasisType IN ('STATED','DERIVED')) |
| `Employees` | UNIQUE: EmployeeNumber, WorkEmail; CHECK (IsActive = 1 OR DeactivatedAt IS NOT NULL) |
| `User_Credentials` | Keys only |
| `Employee_Contact_Channels` | CHECK (ConsentStatus IN ('GRANTED','WITHDRAWN','NOT_RECORDED')); Filtered unique index: one primary active contact per employee and channel |
| `Innovation_Statuses` | UNIQUE: StatusCode |
| `Priorities` | UNIQUE: PriorityCode |
| `Innovations` | UNIQUE: InnovationCode; CHECK (ProgressPercent BETWEEN 0 AND 100); CHECK (SubmissionVersion >= 1); Service rules (not table constraints): target date required before In Progress; CompletedAt only for the Completed status; TowerId is fixed after submission unless a rule allows a change. |
| `Innovation_Status_History` | Keys only |
| `Attachments` | CHECK (FileSizeBytes > 0); Maximum size and allowed types are set by the attachment rules (pending, PD-09) |
| `Approval_History` | CHECK (Decision IN ('APPROVED','REJECTED','MODIFICATION_REQUESTED')) |
| `Innovation_Assignments` | CHECK (AssigneeType IN ('EMPLOYEE','TEAM')); CHECK ((AssigneeType = 'EMPLOYEE' AND AssigneeEmployeeId IS NOT NULL AND AssigneeTeamId IS NULL) OR (AssigneeType = 'TEAM' AND AssigneeTeamId IS NOT NULL AND AssigneeEmployeeId IS NULL)); CHECK ((IsCurrent = 1 AND EndedAt IS NULL) OR (IsCurrent = 0 AND EndedAt IS NOT NULL)); Filtered unique index on InnovationId where IsCurrent = 1: only one current assignment per innovation (A-108) |
| `Teams` | Keys only |
| `Team_Members` | Keys only |
| `Innovation_Project_Managers` | Keys only |
| `Innovation_Updates` | CHECK (ProgressPercent BETWEEN 0 AND 100) |
| `Final_Reviews` | CHECK (Outcome IS NULL OR Outcome IN ('VERIFIED','NOT_SATISFACTORY')); CHECK ((ReviewedAt IS NULL AND Outcome IS NULL) OR (ReviewedAt IS NOT NULL AND Outcome IS NOT NULL)) |
| `Innovation_Deadline_History` | CHECK (ChangeType IN ('INITIAL','EXTENSION','ADJUSTMENT')) |
| `Extension_Requests` | CHECK (Status IN ('PENDING','APPROVED','REJECTED','WITHDRAWN')); CHECK (RequestedTargetDate > CurrentTargetDate); Filtered unique index: one PENDING request per innovation (pending, PD-11) |
| `Notification_Channels` | UNIQUE: ChannelCode |
| `Notification_Types` | UNIQUE: TypeCode; CHECK (Category IN ('CONFIRMATION','REMINDER','MANAGER_ALERT','ESCALATION','OTHER')) |
| `Reminder_Rules` | UNIQUE: RuleName; CHECK (ScopeType IN ('GLOBAL','TOWER','PRIORITY')); CHECK ((ScopeType = 'TOWER' AND TowerId IS NOT NULL) OR (ScopeType = 'PRIORITY' AND PriorityId IS NOT NULL) OR ScopeType = 'GLOBAL') |
| `Reminder_Rule_Steps` | CHECK (OffsetBasis IN ('FROM_ASSIGNMENT','BEFORE_DEADLINE','AFTER_DEADLINE')); CHECK (StepKind IN ('REMINDER','MANAGER_ALERT','ESCALATION')); CHECK (RecipientType IN ('ASSIGNEE','MANAGER','ASSIGNEE_AND_MANAGER')); CHECK (DayOffset >= 0) |
| `Reminder_Rule_Step_Channels` | Keys only |
| `Notification_Templates` | Keys only |
| `Planned_Notifications` | UNIQUE: UniqueKey; CHECK (Status IN ('PLANNED','DUE','CHECKING','SENDING','RETRYING','SENT','DELIVERED','FAILED','SKIPPED','CANCELLED')); CHECK (AttemptCount >= 0) |
| `Notification_Logs` | CHECK (Outcome IN ('ACCEPTED','DELIVERED','FAILED','SKIPPED','CANCELLED')); CHECK (AttemptNumber >= 1) |
| `Escalation_Logs` | CHECK (Outcome IN ('TRIGGERED','NOTIFIED','FAILED','CANCELLED')); CHECK (DaysOverdue >= 0) |
| `Audit_Logs` | CHECK (ActorType IN ('USER','SYSTEM')); CHECK (Result IN ('SUCCESS','DENIED','FAILURE')); CHECK ((ActorType = 'USER' AND ActorEmployeeId IS NOT NULL) OR ActorType = 'SYSTEM') |
| `Domain_Event_Outbox` | Keys only |
| `System_Settings` | Keys only |

---

## 6. User and Role Data

This section describes who the users are, what role and tower each has, how permissions are held, and the personal contact data used for notifications. *Source: PDF §3, §9.1, §12; BRD BR-030; FRD FR-AUTH, FR-TWR; `user_roles_and_permissions.md`.*

**How it fits together.** An employee has one role and, for the Employee and Tower Lead roles, one tower (A-98). The role is linked to the permissions it is granted through Role_Permissions, with a scope (all, own tower, own, or assigned). Login security data is kept apart in User_Credentials. WhatsApp and phone numbers, with consent, are kept in Employee_Contact_Channels. A Tower Lead is an employee with the Tower Lead role and a tower (A-106).

### 6.1 Towers

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-04 |
| Related requirements | BR-005, BR-006; FR-TWR-001, FR-TWR-002 |
| Columns | 8 |

**Purpose.** Holds the IT towers used to organise innovations and to route reviews. The initial seven towers come from PDF §1.1.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| TowerId | INT | Yes | PK | Surrogate key. |
| TowerCode | NVARCHAR(20) | Yes | UQ | Short stable code (for example QA). Unique. |
| TowerName | NVARCHAR(100) | Yes | UQ | Tower name (for example Quality Assurance). Unique. |
| Description | NVARCHAR(250) | No |  | Optional description. |
| IsActive | BIT | Yes |  | Inactive towers are not offered for new submissions. Existing innovations keep their tower. Default: 1. |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Date and time of the last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |

**Primary key:** TowerId

**Foreign keys**

- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): TowerId, TowerCode, TowerName, IsActive, CreatedAt.
- UNIQUE (TowerCode)
- UNIQUE (TowerName)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Initial towers: Application Development, Quality Assurance, DevOps, Data Engineering, Infrastructure Management, Cyber Security, AI and Automation (PDF §1.1, A-02).
- Towers are never deleted. They are set inactive (A-95).
- Whether administrators can add, rename, or deactivate towers, and what happens to existing records, is pending (PD-10).

### 6.2 Roles

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-04 |
| Related requirements | BR-030; FR-AUTH-002; PDF §3.1 |
| Columns | 7 |

**Purpose.** Holds the six user roles. The set is fixed (A-76).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| RoleId | INT | Yes | PK | Surrogate key. |
| RoleCode | NVARCHAR(30) | Yes | UQ | Stable code: SUPER_ADMIN, INNOVATION_MANAGER, TOWER_LEAD, EMPLOYEE, PROJECT_MANAGER, MANAGEMENT. Unique. |
| RoleName | NVARCHAR(60) | Yes | UQ | Display name. Unique. |
| Description | NVARCHAR(250) | No |  | Responsibility of the role (PDF §3.1). |
| IsActive | BIT | Yes |  | Role is in use. Default: 1. |
| CreatedAt | DATETIME2(0) | Yes |  | Created (UTC). |
| UpdatedAt | DATETIME2(0) | No |  | Last change (UTC). |

**Primary key:** RoleId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): RoleId, RoleCode, RoleName, IsActive, CreatedAt.
- UNIQUE (RoleCode)
- UNIQUE (RoleName)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Exactly six rows are expected. New roles are not part of the approved design.

### 6.3 Permissions

| Item | Detail |
|---|---|
| Source | Proposed (A-99) |
| Owning component | APP-03 |
| Related requirements | BR-030; FR-AUTH-003; `user_roles_and_permissions.md` |
| Columns | 6 |

**Purpose.** Holds the permissions (PRM-xxx) from the role-permission matrix, so that the matrix is reference data and not written into screens (A-76).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| PermissionId | INT | Yes | PK | Surrogate key. |
| PermissionCode | NVARCHAR(20) | Yes | UQ | Permission ID from the matrix, for example PRM-APR-03. Unique. |
| ModuleCode | NVARCHAR(10) | Yes |  | Module code: AUTH, SUB, TWR, APR, ASN, DLN, PRG, NTF, ESC, DSH, RPT, AUD. |
| ActionDescription | NVARCHAR(250) | Yes |  | What the permission allows, in the words of the matrix. |
| IsActive | BIT | Yes |  | Permission is in use. Default: 1. |
| CreatedAt | DATETIME2(0) | Yes |  | Created (UTC). |

**Primary key:** PermissionId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): PermissionId, PermissionCode, ModuleCode, ActionDescription, IsActive, CreatedAt.
- UNIQUE (PermissionCode)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- 48 permissions are defined in `user_roles_and_permissions.md`.

### 6.4 Role_Permissions

| Item | Detail |
|---|---|
| Source | Proposed (A-99) |
| Owning component | APP-03 |
| Related requirements | BR-030; FR-AUTH-003; GAR-01 |
| Columns | 7 |

**Purpose.** Links each role to the permissions it is **granted**, with the data scope. A permission with no row is denied (deny by default, GAR-01).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| RoleId | INT | Yes | PK, FK → Roles.RoleId | Role that receives the permission. |
| PermissionId | INT | Yes | PK, FK → Permissions.PermissionId | Permission that is granted. |
| ScopeCode | NVARCHAR(15) | Yes |  | Data scope: ALL, OWN_TOWER, OWN, or ASSIGNED. Default: 'ALL'. |
| BasisType | NVARCHAR(10) | Yes |  | STATED (in the PDF) or DERIVED (needs confirmation). Matches the † mark in the matrix. |
| CreatedAt | DATETIME2(0) | Yes |  | Created (UTC). |
| UpdatedAt | DATETIME2(0) | No |  | Last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. |

**Primary key:** RoleId, PermissionId (composite)

**Foreign keys**

- RoleId → Roles.RoleId (required)
- PermissionId → Permissions.PermissionId (required)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): RoleId, PermissionId, ScopeCode, BasisType, CreatedAt.
- CHECK (ScopeCode IN ('ALL','OWN_TOWER','OWN','ASSIGNED'))
- CHECK (BasisType IN ('STATED','DERIVED'))

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Matrix cells marked "?" (pending) have **no row** until the decision is made (A-99).
- Changes to this table are audited (GAR-09).

### 6.5 Employees

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-04 |
| Related requirements | BR-030; FR-AUTH-009, FR-TWR-004, FR-TWR-005 |
| Columns | 13 |

**Purpose.** Holds employee and user master data: identity, role, tower, and active status. A Tower Lead is an employee with the Tower Lead role and a tower (A-106).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| EmployeeId | INT | Yes | PK | Surrogate key. |
| EmployeeNumber | NVARCHAR(30) | No | UQ | Organisation employee number, if one exists. Unique when present. |
| FullName | NVARCHAR(150) | Yes |  | Full name. Personal data. |
| WorkEmail | NVARCHAR(256) | Yes | UQ | Work email address. Unique. Used to identify the user and as the email channel contact. Personal data. |
| JobTitle | NVARCHAR(100) | No |  | Job title. |
| RoleId | INT | Yes | FK → Roles.RoleId | The assigned role (one role per user, A-98). |
| TowerId | INT | No | FK → Towers.TowerId | The employee's tower. Required for the Employee and Tower Lead roles, and may be empty for other roles (checked by the service). |
| IsActive | BIT | Yes |  | A deactivated user cannot log in (GAR-08). Default: 1. |
| DeactivatedAt | DATETIME2(0) | No |  | When the user was deactivated (UTC). |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Date and time of the last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |
| RowVersion | ROWVERSION | Yes |  | Version marker for safe concurrent updates. |

**Primary key:** EmployeeId

**Foreign keys**

- RoleId → Roles.RoleId (required)
- TowerId → Towers.TowerId (optional)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): EmployeeId, FullName, WorkEmail, RoleId, IsActive, CreatedAt, RowVersion.
- UNIQUE (WorkEmail)
- UNIQUE (EmployeeNumber) where EmployeeNumber is not null (filtered)
- CHECK (IsActive = 1 OR DeactivatedAt IS NOT NULL)

**Indexes (proposed)**

- (RoleId, TowerId, IsActive) for finding Tower Leads and role members
- (TowerId, IsActive)

**Notes and pending clarification**

- One role and one tower per employee is assumed (A-98). If several roles are allowed (PD-42) or several towers (PD-10), a link table replaces the RoleId or TowerId column.
- The source of employee data (manual, file import, or directory) and the employee number are pending (PD-64, PD-74).
- What happens to open work when a user is deactivated, changes tower, or leaves is pending (PD-48).
- Case sensitivity and collation for emails are pending (PD-78).

### 6.6 User_Credentials

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-20) |
| Owning component | APP-02 |
| Related requirements | FR-AUTH-001, FR-AUTH-010; NFR-SEC-004, NFR-SEC-005 |
| Columns | 10 |

**Purpose.** Holds login security data for users that the system authenticates itself. It is kept apart from Employees so that credential data can be protected separately. **This table does not exist if the organisation uses company login only** (A-77, PD-20).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| EmployeeId | INT | Yes | PK, FK → Employees.EmployeeId | The employee. One row per employee (one-to-one). |
| PasswordHash | NVARCHAR(255) | Yes |  | Salted hash of the password. Never the password itself. |
| PasswordAlgorithm | NVARCHAR(30) | Yes |  | Name and settings of the hashing method, so it can be upgraded. |
| PasswordChangedAt | DATETIME2(0) | Yes |  | When the password was last changed (UTC). |
| MustChangePassword | BIT | Yes |  | Forces a change at the next login. Default: 0. |
| FailedAttemptCount | TINYINT | Yes |  | Failed logins since the last success. Supports the lock rule (proposed 5 attempts, A-25). Default: 0. |
| LockedUntilUtc | DATETIME2(0) | No |  | Account is blocked until this time (proposed 15 minutes, A-25). |
| LastLoginAt | DATETIME2(0) | No |  | Last successful login (UTC). |
| CreatedAt | DATETIME2(0) | Yes |  | Created (UTC). |
| UpdatedAt | DATETIME2(0) | No |  | Last change (UTC). |

**Primary key:** EmployeeId

**Foreign keys**

- EmployeeId → Employees.EmployeeId (required)

**Required fields and constraints**

- Required (NOT NULL): EmployeeId, PasswordHash, PasswordAlgorithm, PasswordChangedAt, MustChangePassword, FailedAttemptCount, CreatedAt.

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Password rules, reset, and lockout are pending (PD-20).
- If tokens need to be cancelled before they expire (for example when a user is deactivated), another table for refresh tokens or a deny list may be needed. This is not designed yet (PD-69).
- Restrict read access to this table to the Authentication Service only (NFR-SEC-003).

### 6.7 Employee_Contact_Channels

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-16) |
| Owning component | APP-04 |
| Related requirements | FR-NTF-012, FR-NTF-013; NFR-PRV-002, NFR-PRV-003, NFR-PRV-004 |
| Columns | 13 |

**Purpose.** Holds the WhatsApp and phone numbers of employees, with the consent status for each. Email uses Employees.WorkEmail unless another address is stored here.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| ContactChannelId | INT | Yes | PK | Surrogate key. |
| EmployeeId | INT | Yes | FK → Employees.EmployeeId | Owner of the contact. |
| ChannelId | TINYINT | Yes | FK → Notification_Channels.ChannelId | Channel (WhatsApp, Email, or Phone). |
| ContactValue | NVARCHAR(256) | Yes |  | Phone number (agreed international format) or email address. **Personal data. Protected at rest and masked when shown.** |
| IsPrimary | BIT | Yes |  | Preferred contact for the channel. Default: 1. |
| IsVerified | BIT | Yes |  | Contact was checked. Default: 0. |
| ConsentStatus | NVARCHAR(15) | Yes |  | GRANTED, WITHDRAWN, or NOT_RECORDED. Default: 'NOT_RECORDED'. |
| ConsentRecordedAt | DATETIME2(0) | No |  | When consent was recorded (UTC). |
| ConsentSource | NVARCHAR(100) | No |  | How consent was given (for example form or administrator entry). |
| IsActive | BIT | Yes |  | Contact is in use. Default: 1. |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Date and time of the last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |

**Primary key:** ContactChannelId

**Foreign keys**

- EmployeeId → Employees.EmployeeId (required)
- ChannelId → Notification_Channels.ChannelId (required)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): ContactChannelId, EmployeeId, ChannelId, ContactValue, IsPrimary, IsVerified, ConsentStatus, IsActive, CreatedAt.
- UNIQUE (EmployeeId, ChannelId, ContactValue)
- CHECK (ConsentStatus IN ('GRANTED','WITHDRAWN','NOT_RECORDED'))
- Filtered unique index: one primary active contact per employee and channel

**Indexes (proposed)**

- (EmployeeId, ChannelId, IsActive)

**Notes and pending clarification**

- Source of contact data, consent rules, allowed contact hours, time zone, and the action for missing contacts are pending (PD-16, PD-64).
- If contact hours are stored per employee, columns for time window and time zone will be added (PD-16).
- WhatsApp business messaging usually needs the recipient's opt-in (see `technology_stack.md`). The consent columns support this.

---

## 7. Innovation Submission Data

This section describes the innovation record and what is stored when an employee submits an idea. *Source: PDF §2, §4 Steps 1–2, §9.1; BRD BR-001 to BR-005; FRD Section 2; `business_rules.md` RULE-SUB.*

**How it fits together.** Innovations holds the submitted details and the current state. Every status change is also written to Innovation_Status_History. Attachments holds the details of uploaded files. Statuses and priorities are lookup tables because their final values are not decided (PD-05).

### 7.1 Innovation_Statuses

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-05) |
| Owning component | APP-12 |
| Related requirements | FR-PRG-002; Common Definitions in FRD |
| Columns | 6 |

**Purpose.** Lookup of innovation statuses. The final list and allowed changes are not decided.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| StatusId | SMALLINT | Yes | PK | Surrogate key. |
| StatusCode | NVARCHAR(30) | Yes | UQ | Stable code. Unique. |
| StatusName | NVARCHAR(60) | Yes |  | Display name. |
| IsFinal | BIT | Yes |  | True for statuses that end the life of the innovation (for example Completed, Rejected). Default: 0. |
| SortOrder | SMALLINT | Yes |  | Order for display and reports. |
| IsActive | BIT | Yes |  | Status is in use. Default: 1. |

**Primary key:** StatusId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): StatusId, StatusCode, StatusName, IsFinal, SortOrder, IsActive.
- UNIQUE (StatusCode)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Indicative values (A-10): SUBMITTED, MODIFICATION_REQUESTED, REJECTED, APPROVED, ASSIGNED, IN_PROGRESS, SUBMITTED_FOR_REVIEW, COMPLETED. The PDF shows only "In Progress" (§2) and uses Approved, Completed, Pending, and Overdue as dashboard terms (§12).
- Overdue is stored as a marker on Innovations, not as a status, until PD-05 and PD-25 decide (A-101).
- Allowed status changes are business rules (APP-12). If they must be configurable, a status-transition table will be added (PD-05).

### 7.2 Priorities

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-05) |
| Owning component | APP-05 |
| Related requirements | PDF §2 (Priority: High) |
| Columns | 5 |

**Purpose.** Lookup of priority values. Only "High" appears in the PDF sample.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| PriorityId | TINYINT | Yes | PK | Surrogate key. |
| PriorityCode | NVARCHAR(20) | Yes | UQ | Stable code. Unique. |
| PriorityName | NVARCHAR(40) | Yes |  | Display name. |
| SortOrder | TINYINT | Yes |  | Order for display. |
| IsActive | BIT | Yes |  | Priority is in use. Default: 1. |

**Primary key:** PriorityId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): PriorityId, PriorityCode, PriorityName, SortOrder, IsActive.
- UNIQUE (PriorityCode)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- The allowed values, who sets the priority, and whether priority affects deadlines or reminders are pending (PD-05, PD-29, PD-52).

### 7.3 Innovations

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-05 |
| Related requirements | BR-001 to BR-005, BR-014, BR-015, BR-020; FR-SUB-001 to FR-SUB-011, FR-DLN-001, FR-PRG-002 |
| Columns | 20 |

**Purpose.** The main record of each innovation idea. It holds the submitted details and the **current state** (status, target date, progress, overdue marker). The history of each change is kept in the history tables (A-97).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| InnovationId | INT | Yes | PK | Surrogate key. |
| InnovationCode | NVARCHAR(20) | Yes | UQ | Business Innovation ID shown to users (sample INV-1001). Unique. Generated by the system. Format is pending (PD-05). |
| Title | NVARCHAR(200) | Yes |  | Innovation title (PDF §2). |
| Description | NVARCHAR(MAX) | No |  | Description of the idea. Not in the PDF sample record, so it is optional until decided (PD-05). |
| TowerId | INT | Yes | FK → Towers.TowerId | Tower of the innovation. |
| SubmittedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | Employee who submitted the idea. Set by the system. |
| SubmittedAt | DATETIME2(0) | Yes |  | Date and time of the first submission (UTC). The Submission Date is taken from this value. |
| SubmissionVersion | INT | Yes |  | Counts submissions after modification requests. Starts at 1. Used to allow one decision per version (FR-APR-010). Default: 1. |
| PriorityId | TINYINT | No | FK → Priorities.PriorityId | Priority. Who sets it is pending (PD-05). |
| StatusId | SMALLINT | Yes | FK → Innovation_Statuses.StatusId | Current status. |
| TargetCompletionDate | DATE | No |  | Current target completion date. Empty until set (Step 5). Required before the innovation can be In Progress (RULE-DLN-01). Date only; the cut-off time is pending (PD-25). |
| ProgressPercent | TINYINT | Yes |  | Current progress, 0 to 100 (PDF §2). A copy of the latest update. Default: 0. |
| LastProgressUpdateAt | DATETIME2(0) | No |  | Time of the latest progress update (UTC). Used by the pre-send check (b). |
| OverdueSinceUtc | DATETIME2(0) | No |  | When the innovation became overdue. Empty when not overdue (A-101). Set by the overdue job. |
| SubmittedForReviewAt | DATETIME2(0) | No |  | When the employee submitted the completed work (UTC). |
| CompletedAt | DATETIME2(0) | No |  | When the manager marked it Completed (UTC). |
| VerifiedByEmployeeId | INT | No | FK → Employees.EmployeeId | Manager who verified the implementation. |
| UpdatedAt | DATETIME2(0) | No |  | Last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |
| RowVersion | ROWVERSION | Yes |  | Version marker. Stops two users from changing the same record at once (FR-APR-010). |

**Primary key:** InnovationId

**Foreign keys**

- TowerId → Towers.TowerId (required)
- SubmittedByEmployeeId → Employees.EmployeeId (required)
- PriorityId → Priorities.PriorityId (optional)
- StatusId → Innovation_Statuses.StatusId (required)
- VerifiedByEmployeeId → Employees.EmployeeId (optional)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): InnovationId, InnovationCode, Title, TowerId, SubmittedByEmployeeId, SubmittedAt, SubmissionVersion, StatusId, ProgressPercent, RowVersion.
- UNIQUE (InnovationCode)
- CHECK (ProgressPercent BETWEEN 0 AND 100)
- CHECK (SubmissionVersion >= 1)
- Service rules (not table constraints): target date required before In Progress; CompletedAt only for the Completed status; TowerId is fixed after submission unless a rule allows a change.

**Indexes (proposed)**

- (TowerId, StatusId) for the tower views and dashboards
- (SubmittedByEmployeeId, StatusId) for My Innovations
- (TargetCompletionDate) including StatusId for deadline monitoring
- (OverdueSinceUtc) filtered to rows where it is not null
- (SubmittedAt) for reports by period

**Notes and pending clarification**

- Assignee, priority, and deadline in the PDF sample record (§2) are held here or in related tables. The assignee is read from the current row in Innovation_Assignments.
- Status, target date, progress, last update, and overdue marker are current-state copies kept in step with the history tables in the same transaction (A-97).
- Required fields, the allowed values, extra fields (for example expected benefit), and the ID format are pending (PD-05).
- Whether the tower or the title can be edited after submission is pending (PD-22).
- Whether Overdue is a status or a marker is pending (PD-05, PD-25).

### 7.4 Innovation_Status_History

| Item | Detail |
|---|---|
| Source | Proposed (A-97) |
| Owning component | APP-05 |
| Related requirements | FR-APR-009; NFR-AUD-008; RULE-SUB, RULE-APR |
| Columns | 7 |

**Purpose.** Keeps every status change of an innovation, so that the full history can be shown and reports can look back in time.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| StatusHistoryId | BIGINT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| FromStatusId | SMALLINT | No | FK → Innovation_Statuses.StatusId | Previous status. Empty for the first entry. |
| ToStatusId | SMALLINT | Yes | FK → Innovation_Statuses.StatusId | New status. |
| ChangedAt | DATETIME2(0) | Yes |  | Time of the change (UTC). |
| ChangedByEmployeeId | INT | No | FK → Employees.EmployeeId | User who caused the change. Empty when the System did. |
| ChangeReason | NVARCHAR(500) | No |  | Short reason or source event (for example InnovationCompleted). |

**Primary key:** StatusHistoryId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- FromStatusId → Innovation_Statuses.StatusId (optional)
- ToStatusId → Innovation_Statuses.StatusId (required)
- ChangedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): StatusHistoryId, InnovationId, ToStatusId, ChangedAt.

**Indexes (proposed)**

- (InnovationId, ChangedAt)

**Notes and pending clarification**

- Append-only (A-96).

### 7.5 Attachments

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-05 |
| Related requirements | BR-004; FR-SUB-008; NFR-SEC-011 |
| Columns | 11 |

**Purpose.** Holds the details of supporting documents attached to an innovation. The file itself is kept in attachment storage (A-69).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| AttachmentId | INT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| FileName | NVARCHAR(260) | Yes |  | Original file name. |
| ContentType | NVARCHAR(100) | Yes |  | File type. |
| FileSizeBytes | BIGINT | Yes |  | Size in bytes. |
| StorageLocation | NVARCHAR(500) | Yes |  | Reference to the stored file in attachment storage (DAT-02). |
| ContentHash | NVARCHAR(64) | No |  | Hash of the file for integrity checks. |
| ScanStatus | NVARCHAR(15) | No |  | Result of the harmful-content check, if one is used (PD-61). |
| UploadedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | Uploader. |
| UploadedAt | DATETIME2(0) | Yes |  | Upload time (UTC). |
| IsDeleted | BIT | Yes |  | File was removed from view. The row is kept (A-95). Default: 0. |

**Primary key:** AttachmentId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- UploadedByEmployeeId → Employees.EmployeeId (required)

**Required fields and constraints**

- Required (NOT NULL): AttachmentId, InnovationId, FileName, ContentType, FileSizeBytes, StorageLocation, UploadedByEmployeeId, UploadedAt, IsDeleted.
- CHECK (FileSizeBytes > 0)
- Maximum size and allowed types are set by the attachment rules (pending, PD-09)

**Indexes (proposed)**

- (InnovationId)

**Notes and pending clarification**

- Attachment rules, storage location, and scanning are pending (PD-09, PD-61).
- Whether the confidentiality level of attachments is recorded is pending (PD-37).

---

## 8. Approval and Assignment Data

This section describes the data for the review decision, the assignment, teams, and the Project Manager link. *Source: PDF §4 Steps 2–4, §9.1; BRD BR-008 to BR-013; FRD Sections 4 and 5; `business_rules.md` RULE-APR, RULE-ASN.*

**How it fits together.** Each decision of a Tower Lead is one row in Approval_History, tied to the submission version. Each assignment is one row in Innovation_Assignments. A change creates a new row, and only one row per innovation is current. An assignment is to one employee or to one team. A Project Manager is linked to an innovation through Innovation_Project_Managers (pending, PD-46).

### 8.1 Approval_History

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-06 |
| Related requirements | BR-009, BR-010; FR-APR-003, FR-APR-008, FR-APR-009, FR-APR-010 |
| Columns | 8 |

**Purpose.** Records every decision of a Tower Lead on a submission: approve, reject, or request modification.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| ApprovalHistoryId | BIGINT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| SubmissionVersion | INT | Yes |  | The submission version that was decided (copies Innovations.SubmissionVersion). |
| Decision | NVARCHAR(25) | Yes |  | APPROVED, REJECTED, or MODIFICATION_REQUESTED. |
| DecidedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | Decision maker. |
| DecidedByRoleId | INT | Yes | FK → Roles.RoleId | Role used for the decision (GAR-11). Needed because the manager role is pending (PD-06). |
| DecidedAt | DATETIME2(0) | Yes |  | Time of the decision (UTC). |
| Comment | NVARCHAR(1000) | No |  | Reason or comment. Optional or required is pending (PD-21). |

**Primary key:** ApprovalHistoryId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- DecidedByEmployeeId → Employees.EmployeeId (required)
- DecidedByRoleId → Roles.RoleId (required)

**Required fields and constraints**

- Required (NOT NULL): ApprovalHistoryId, InnovationId, SubmissionVersion, Decision, DecidedByEmployeeId, DecidedByRoleId, DecidedAt.
- UNIQUE (InnovationId, SubmissionVersion): one decision per submission version (FR-APR-010)
- CHECK (Decision IN ('APPROVED','REJECTED','MODIFICATION_REQUESTED'))

**Indexes (proposed)**

- (InnovationId, DecidedAt)
- (DecidedByEmployeeId, DecidedAt)

**Notes and pending clarification**

- Append-only (A-96).
- Which roles may decide (PD-06), whether a comment is required (PD-21), what follows a rejection (PD-07), and conflict-of-interest rules (PD-47) are pending.

### 8.2 Innovation_Assignments

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-07 |
| Related requirements | BR-012, BR-013; FR-ASN-001 to FR-ASN-008 |
| Columns | 12 |

**Purpose.** Records who an innovation is assigned to. Each assignment or change creates a row. Exactly one row per innovation is current.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| AssignmentId | INT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| AssigneeType | NVARCHAR(10) | Yes |  | EMPLOYEE or TEAM (PDF §4 Step 4). |
| AssigneeEmployeeId | INT | No | FK → Employees.EmployeeId | The assigned employee. Filled when the type is EMPLOYEE. |
| AssigneeTeamId | INT | No | FK → Teams.TeamId | The assigned team. Filled when the type is TEAM (PD-17). |
| AssignedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | User who assigned. |
| AssignedByRoleId | INT | Yes | FK → Roles.RoleId | Role used for the assignment (GAR-11). |
| AssignedAt | DATETIME2(0) | Yes |  | Time of the assignment (UTC). Start of the reminder day count (A-12). |
| IsCurrent | BIT | Yes |  | True for the active assignment. Default: 1. |
| EndedAt | DATETIME2(0) | No |  | When the assignment ended (UTC). |
| EndReason | NVARCHAR(30) | No |  | REASSIGNED, COMPLETED, CANCELLED, or USER_DEACTIVATED (the last is pending, PD-48). |
| PreviousAssignmentId | INT | No | FK → Innovation_Assignments.AssignmentId | The assignment that this one replaced. |

**Primary key:** AssignmentId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- AssigneeEmployeeId → Employees.EmployeeId (optional)
- AssigneeTeamId → Teams.TeamId (optional)
- AssignedByEmployeeId → Employees.EmployeeId (required)
- AssignedByRoleId → Roles.RoleId (required)
- PreviousAssignmentId → Innovation_Assignments.AssignmentId (optional)

**Required fields and constraints**

- Required (NOT NULL): AssignmentId, InnovationId, AssigneeType, AssignedByEmployeeId, AssignedByRoleId, AssignedAt, IsCurrent.
- CHECK (AssigneeType IN ('EMPLOYEE','TEAM'))
- CHECK ((AssigneeType = 'EMPLOYEE' AND AssigneeEmployeeId IS NOT NULL AND AssigneeTeamId IS NULL) OR (AssigneeType = 'TEAM' AND AssigneeTeamId IS NOT NULL AND AssigneeEmployeeId IS NULL))
- CHECK ((IsCurrent = 1 AND EndedAt IS NULL) OR (IsCurrent = 0 AND EndedAt IS NOT NULL))
- Filtered unique index on InnovationId where IsCurrent = 1: only one current assignment per innovation (A-108)

**Indexes (proposed)**

- (AssigneeEmployeeId, IsCurrent)
- (AssigneeTeamId, IsCurrent)
- (InnovationId, AssignedAt)

**Notes and pending clarification**

- Rows are never changed except to close them (IsCurrent, EndedAt, EndReason). A change creates a new row (RULE-ASN).
- Which roles may assign or change an assignment is pending (PD-06). Whether the assignee must belong to the same tower (PD-51) and conflict-of-interest rules (PD-47) are pending.
- How team assignments work is pending (PD-17).

### 8.3 Teams

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-17) |
| Owning component | APP-07 |
| Related requirements | FR-ASN-003, FR-ASN-008 |
| Columns | 8 |

**Purpose.** Holds teams that an innovation can be assigned to. The PDF allows assignment to "an employee or team" but does not define a team.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| TeamId | INT | Yes | PK | Surrogate key. |
| TeamName | NVARCHAR(150) | Yes |  | Team name. |
| TowerId | INT | No | FK → Towers.TowerId | Tower of the team, if teams belong to a tower. |
| LeadEmployeeId | INT | No | FK → Employees.EmployeeId | Accountable lead of the team, if one is required (PD-17). |
| IsActive | BIT | Yes |  | Team is in use. Default: 1. |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Date and time of the last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |

**Primary key:** TeamId

**Foreign keys**

- TowerId → Towers.TowerId (optional)
- LeadEmployeeId → Employees.EmployeeId (optional)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): TeamId, TeamName, IsActive, CreatedAt.
- UNIQUE (TowerId, TeamName)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Pending: who creates teams, whether a team belongs to a tower, who is accountable, who updates progress, and who receives reminders (PD-17).

### 8.4 Team_Members

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-17) |
| Owning component | APP-07 |
| Related requirements | FR-ASN-008 |
| Columns | 5 |

**Purpose.** Links employees to teams.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| TeamId | INT | Yes | PK, FK → Teams.TeamId | The team. |
| EmployeeId | INT | Yes | PK, FK → Employees.EmployeeId | The member. |
| JoinedAt | DATETIME2(0) | Yes |  | When the member joined (UTC). |
| LeftAt | DATETIME2(0) | No |  | When the member left (UTC). |
| IsActive | BIT | Yes |  | Membership is current. Default: 1. |

**Primary key:** TeamId, EmployeeId (composite)

**Foreign keys**

- TeamId → Teams.TeamId (required)
- EmployeeId → Employees.EmployeeId (required)

**Required fields and constraints**

- Required (NOT NULL): TeamId, EmployeeId, JoinedAt, IsActive.

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Pending with PD-17.

### 8.5 Innovation_Project_Managers

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-46) |
| Owning component | APP-04 |
| Related requirements | BR-016; FR-PRG-011; PRM scope "assigned" for the Project Manager |
| Columns | 4 |

**Purpose.** Links an innovation to the Project Manager who monitors it. The PDF has no Project Manager field, so this is a minimal design to support the "assigned" scope (A-33).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| InnovationId | INT | Yes | PK, FK → Innovations.InnovationId | The innovation. |
| ProjectManagerEmployeeId | INT | Yes | PK, FK → Employees.EmployeeId | The Project Manager. |
| LinkedAt | DATETIME2(0) | Yes |  | When the link was made (UTC). |
| LinkedByEmployeeId | INT | No | FK → Employees.EmployeeId | User who made the link. |

**Primary key:** InnovationId, ProjectManagerEmployeeId (composite)

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- ProjectManagerEmployeeId → Employees.EmployeeId (required)
- LinkedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): InnovationId, ProjectManagerEmployeeId, LinkedAt.

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- How an innovation is linked to a Project Manager (per innovation, per tower, or per project), and whether several managers can be linked, is pending (PD-46). This table may change or be replaced.

---

## 9. Progress Tracking and Deadline Data

This section describes the data for progress updates, the final review, target dates, and extension requests. *Source: PDF §2, §4 Steps 5–10, §5.3, §9.1; BRD BR-014 to BR-023; FRD Sections 6 and 7; `business_rules.md` RULE-DLN, RULE-PRG, RULE-CMP.*

**How it fits together.** Every progress update is one row in Innovation_Updates. The employee submits completed work, and the manager's review is one row in Final_Reviews. The target date is held on Innovations. Every change is kept in Innovation_Deadline_History, and extension requests are held in Extension_Requests.

### 9.1 Innovation_Updates

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-09 |
| Related requirements | BR-018, BR-019; FR-PRG-001, FR-PRG-003, FR-PRG-005, FR-PRG-006 |
| Columns | 7 |

**Purpose.** Records every progress update made by the assignee. Earlier updates are never overwritten (RULE-PRG).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| UpdateId | BIGINT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| AssignmentId | INT | No | FK → Innovation_Assignments.AssignmentId | The assignment that was current when the update was made. |
| UpdatedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | Employee who made the update. |
| UpdatedAt | DATETIME2(0) | Yes |  | Time of the update (UTC). |
| ProgressPercent | TINYINT | Yes |  | Progress after the update, 0 to 100. |
| Comment | NVARCHAR(1000) | No |  | Comment. Whether it is allowed or required is pending (PD-23). |

**Primary key:** UpdateId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- AssignmentId → Innovation_Assignments.AssignmentId (optional)
- UpdatedByEmployeeId → Employees.EmployeeId (required)

**Required fields and constraints**

- Required (NOT NULL): UpdateId, InnovationId, UpdatedByEmployeeId, UpdatedAt, ProgressPercent.
- CHECK (ProgressPercent BETWEEN 0 AND 100)

**Indexes (proposed)**

- (InnovationId, UpdatedAt)

**Notes and pending clarification**

- Append-only (A-96). Innovations.ProgressPercent and LastProgressUpdateAt are updated in the same transaction (A-97).
- Update fields, expected frequency, whether progress can decrease, and who updates for a team are pending (PD-23, PD-17).

### 9.2 Final_Reviews

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-08, PD-53) |
| Owning component | APP-09 |
| Related requirements | BR-021, BR-022; FR-PRG-007, FR-PRG-008, FR-PRG-009 |
| Columns | 11 |

**Purpose.** Records each submission of completed work and the manager's final review. One innovation can have more than one review if a review is not satisfactory (PD-08).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| FinalReviewId | INT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| ReviewCycle | INT | Yes |  | 1 for the first submission for review, and so on. |
| SubmittedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | Employee who submitted the completed work. |
| SubmittedForReviewAt | DATETIME2(0) | Yes |  | Time of submission (UTC). |
| ReviewedByEmployeeId | INT | No | FK → Employees.EmployeeId | Manager who reviewed. |
| ReviewedByRoleId | INT | No | FK → Roles.RoleId | Role used for the review. The reviewing role is pending (PD-06). |
| ReviewedAt | DATETIME2(0) | No |  | Time of the review (UTC). |
| Outcome | NVARCHAR(20) | No |  | VERIFIED or NOT_SATISFACTORY. The second value is pending (PD-08). |
| ReviewComment | NVARCHAR(1000) | No |  | Manager's comment. |
| EvidenceNote | NVARCHAR(1000) | No |  | Evidence or result description. Whether required is pending (PD-53). |

**Primary key:** FinalReviewId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- SubmittedByEmployeeId → Employees.EmployeeId (required)
- ReviewedByEmployeeId → Employees.EmployeeId (optional)
- ReviewedByRoleId → Roles.RoleId (optional)

**Required fields and constraints**

- Required (NOT NULL): FinalReviewId, InnovationId, ReviewCycle, SubmittedByEmployeeId, SubmittedForReviewAt.
- UNIQUE (InnovationId, ReviewCycle)
- CHECK (Outcome IS NULL OR Outcome IN ('VERIFIED','NOT_SATISFACTORY'))
- CHECK ((ReviewedAt IS NULL AND Outcome IS NULL) OR (ReviewedAt IS NOT NULL AND Outcome IS NOT NULL))

**Indexes (proposed)**

- (InnovationId, ReviewCycle)
- (ReviewedByEmployeeId, ReviewedAt)

**Notes and pending clarification**

- The reviewing role (PD-06), the action after an unsatisfactory review (PD-08), required evidence (PD-53), and reopening (PD-54) are pending.

### 9.3 Innovation_Deadline_History

| Item | Detail |
|---|---|
| Source | Proposed |
| Owning component | APP-08 |
| Related requirements | BR-014, BR-015, BR-017; FR-DLN-001, FR-DLN-007, FR-DLN-008 |
| Columns | 9 |

**Purpose.** Keeps every target date that was set or changed, with the reason, so that the previous date is never lost (FR-DLN-007).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| DeadlineHistoryId | BIGINT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| PreviousTargetDate | DATE | No |  | Date before the change. Empty for the first date. |
| NewTargetDate | DATE | Yes |  | New target date. |
| ChangeType | NVARCHAR(15) | Yes |  | INITIAL, EXTENSION, or ADJUSTMENT. |
| ExtensionRequestId | INT | No | FK → Extension_Requests.ExtensionRequestId | Extension request that caused the change, if any. |
| ChangedByEmployeeId | INT | No | FK → Employees.EmployeeId | User who set or changed the date. |
| ChangedAt | DATETIME2(0) | Yes |  | Time of the change (UTC). |
| Reason | NVARCHAR(500) | No |  | Reason. |

**Primary key:** DeadlineHistoryId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- ExtensionRequestId → Extension_Requests.ExtensionRequestId (optional)
- ChangedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): DeadlineHistoryId, InnovationId, NewTargetDate, ChangeType, ChangedAt.
- CHECK (ChangeType IN ('INITIAL','EXTENSION','ADJUSTMENT'))

**Indexes (proposed)**

- (InnovationId, ChangedAt)

**Notes and pending clarification**

- Append-only (A-96). Who sets the date is pending (PD-06). Date rules (past dates, maximum duration, cut-off time) are pending (PD-25, PD-52).

### 9.4 Extension_Requests

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-11) |
| Owning component | APP-08 |
| Related requirements | BR-017; FR-DLN-006, FR-DLN-007; PDF §5.3 (checks c, d) |
| Columns | 11 |

**Purpose.** Holds requests to extend a deadline and their decisions. The notification engine reads it to check whether an extension request is pending (check d).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| ExtensionRequestId | INT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| RequestedByEmployeeId | INT | Yes | FK → Employees.EmployeeId | Employee who requested. |
| RequestedAt | DATETIME2(0) | Yes |  | Time of the request (UTC). |
| CurrentTargetDate | DATE | Yes |  | Target date when the request was made. |
| RequestedTargetDate | DATE | Yes |  | The date asked for. |
| Reason | NVARCHAR(1000) | No |  | Reason. Whether required is pending (PD-11). |
| Status | NVARCHAR(15) | Yes |  | PENDING, APPROVED, REJECTED, or WITHDRAWN. Default: 'PENDING'. |
| DecidedByEmployeeId | INT | No | FK → Employees.EmployeeId | User who decided. |
| DecidedAt | DATETIME2(0) | No |  | Time of the decision (UTC). |
| DecisionComment | NVARCHAR(1000) | No |  | Comment of the decider. |

**Primary key:** ExtensionRequestId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- RequestedByEmployeeId → Employees.EmployeeId (required)
- DecidedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): ExtensionRequestId, InnovationId, RequestedByEmployeeId, RequestedAt, CurrentTargetDate, RequestedTargetDate, Status.
- CHECK (Status IN ('PENDING','APPROVED','REJECTED','WITHDRAWN'))
- CHECK (RequestedTargetDate > CurrentTargetDate)
- Filtered unique index: one PENDING request per innovation (pending, PD-11)

**Indexes (proposed)**

- (InnovationId, Status)

**Notes and pending clarification**

- The process, the deciding role, whether a reason is required, and the number of extensions allowed are pending (PD-11, PD-06).

---

## 10. Notification Data

This section describes the data of the Notification Engine: the lookups, the configurable rules, the message templates, the stored schedule, and the notification history. *Source: PDF §5, §9.1, §12; BRD BR-031, BR-033 to BR-041; FRD Section 8; `business_rules.md` RULE-REM, RULE-CAN; `system_architecture.md` Section 8.*

**How it fits together.** The administrator configures rule sets (Reminder_Rules) with steps (Reminder_Rule_Steps) and channels (Reminder_Rule_Step_Channels). Message text is in Notification_Templates. When an innovation is assigned, the engine creates one row in Planned_Notifications for each step, channel, and recipient. The scheduler finds the due rows. Each attempt, skip, or cancellation is written to Notification_Logs, which is the notification history.

```text
Reminder_Rules -> Reminder_Rule_Steps -> Reminder_Rule_Step_Channels
                          |
                          v
Innovation assigned -> Planned_Notifications -> (send or skip) -> Notification_Logs
                                                      |
                                                      +-> Escalation_Logs (for escalation steps)
```

### 10.1 Notification_Channels

| Item | Detail |
|---|---|
| Source | Proposed |
| Owning component | APP-04 |
| Related requirements | BR-033; FR-NTF-001 |
| Columns | 4 |

**Purpose.** Lookup of the three notification channels.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| ChannelId | TINYINT | Yes | PK | Surrogate key. |
| ChannelCode | NVARCHAR(15) | Yes | UQ | WHATSAPP, EMAIL, or PHONE. Unique. |
| ChannelName | NVARCHAR(40) | Yes |  | Display name. |
| IsActive | BIT | Yes |  | Channel is in use. Default: 1. |

**Primary key:** ChannelId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): ChannelId, ChannelCode, ChannelName, IsActive.
- UNIQUE (ChannelCode)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Three rows (PDF §5.1).

### 10.2 Notification_Types

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-28) |
| Owning component | APP-04 |
| Related requirements | FR-NTF-009; PDF §5.2 |
| Columns | 5 |

**Purpose.** Lookup of notification types. The initial types come from the PDF sample schedule.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| NotificationTypeId | SMALLINT | Yes | PK | Surrogate key. |
| TypeCode | NVARCHAR(40) | Yes | UQ | Stable code. Unique. |
| TypeName | NVARCHAR(80) | Yes |  | Display name. |
| Category | NVARCHAR(20) | Yes |  | CONFIRMATION, REMINDER, MANAGER_ALERT, ESCALATION, or OTHER. |
| IsActive | BIT | Yes |  | Type is in use. Default: 1. |

**Primary key:** NotificationTypeId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): NotificationTypeId, TypeCode, TypeName, Category, IsActive.
- UNIQUE (TypeCode)
- CHECK (Category IN ('CONFIRMATION','REMINDER','MANAGER_ALERT','ESCALATION','OTHER'))

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Initial types (PDF §5.2): Assignment Confirmation, Progress Reminder, Follow-up Reminder, Progress Update Request, Formal Reminder, Personal Follow-up, Final Reminder, Deadline Notification, Overdue Escalation.
- Extra events that send notifications (for example approval decisions) are pending (PD-28).

### 10.3 Reminder_Rules

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | NE-02 |
| Related requirements | BR-036, BR-037; FR-NTF-007, FR-NTF-009; RULE-REM-03 |
| Columns | 12 |

**Purpose.** Holds the reminder and escalation rule sets that the administrator configures. A rule set groups the steps of a schedule.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| ReminderRuleId | INT | Yes | PK | Surrogate key. |
| RuleName | NVARCHAR(150) | Yes | UQ | Name of the rule set. Unique. |
| Description | NVARCHAR(500) | No |  | Description. |
| ScopeType | NVARCHAR(15) | Yes |  | GLOBAL, TOWER, or PRIORITY. Whether scopes other than GLOBAL exist is pending (PD-29). Default: 'GLOBAL'. |
| TowerId | INT | No | FK → Towers.TowerId | Tower, when the scope is TOWER. |
| PriorityId | TINYINT | No | FK → Priorities.PriorityId | Priority, when the scope is PRIORITY. |
| IsActive | BIT | Yes |  | Rule set is in use. Default: 1. |
| ValidFrom | DATE | No |  | First day the rule set applies. |
| ValidTo | DATE | No |  | Last day the rule set applies. |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Date and time of the last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |

**Primary key:** ReminderRuleId

**Foreign keys**

- TowerId → Towers.TowerId (optional)
- PriorityId → Priorities.PriorityId (optional)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): ReminderRuleId, RuleName, ScopeType, IsActive, CreatedAt.
- UNIQUE (RuleName)
- CHECK (ScopeType IN ('GLOBAL','TOWER','PRIORITY'))
- CHECK ((ScopeType = 'TOWER' AND TowerId IS NOT NULL) OR (ScopeType = 'PRIORITY' AND PriorityId IS NOT NULL) OR ScopeType = 'GLOBAL')

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Escalation steps are kept in this structure as steps of kind ESCALATION, not in a separate rules table (A-100, PD-27).
- How the rule set is chosen for an innovation when several match, and how weekends and holidays are treated, are pending (PD-29). A holiday calendar table may be needed.
- Changes are audited (GAR-09).

### 10.4 Reminder_Rule_Steps

| Item | Detail |
|---|---|
| Source | Proposed (A-100) |
| Owning component | NE-02 |
| Related requirements | BR-036; FR-NTF-007, FR-NTF-009, FR-NTF-010, FR-ESC-003, FR-ESC-004 |
| Columns | 10 |

**Purpose.** Holds the steps of a rule set: when each notification is sent, what type it is, and who receives it. The sample schedule (Day 1, 3, 5, ...) is an example of such steps.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| RuleStepId | INT | Yes | PK | Surrogate key. |
| ReminderRuleId | INT | Yes | FK → Reminder_Rules.ReminderRuleId | The rule set. |
| StepNumber | SMALLINT | Yes |  | Order of the step in the rule set. |
| OffsetBasis | NVARCHAR(20) | Yes |  | FROM_ASSIGNMENT, BEFORE_DEADLINE, or AFTER_DEADLINE. The PDF sample counts from the assignment (A-12, PD-29). Default: 'FROM_ASSIGNMENT'. |
| DayOffset | SMALLINT | Yes |  | Number of days from the basis. |
| NotificationTypeId | SMALLINT | Yes | FK → Notification_Types.NotificationTypeId | Notification type. |
| StepKind | NVARCHAR(15) | Yes |  | REMINDER, MANAGER_ALERT, or ESCALATION. |
| RecipientType | NVARCHAR(25) | Yes |  | ASSIGNEE, MANAGER, or ASSIGNEE_AND_MANAGER. Which role is the manager is pending (PD-06). |
| EscalationLevel | TINYINT | No |  | Level for an ESCALATION step. Whether levels exist is pending (PD-27). |
| IsActive | BIT | Yes |  | Step is in use. Default: 1. |

**Primary key:** RuleStepId

**Foreign keys**

- ReminderRuleId → Reminder_Rules.ReminderRuleId (required)
- NotificationTypeId → Notification_Types.NotificationTypeId (required)

**Required fields and constraints**

- Required (NOT NULL): RuleStepId, ReminderRuleId, StepNumber, OffsetBasis, DayOffset, NotificationTypeId, StepKind, RecipientType, IsActive.
- UNIQUE (ReminderRuleId, StepNumber)
- CHECK (OffsetBasis IN ('FROM_ASSIGNMENT','BEFORE_DEADLINE','AFTER_DEADLINE'))
- CHECK (StepKind IN ('REMINDER','MANAGER_ALERT','ESCALATION'))
- CHECK (RecipientType IN ('ASSIGNEE','MANAGER','ASSIGNEE_AND_MANAGER'))
- CHECK (DayOffset >= 0)

**Indexes (proposed)**

- (ReminderRuleId, StepNumber)

**Notes and pending clarification**

- The sample schedule (PDF §5.2) is an example only (RULE-REM-03). These rows are what the administrator configures.
- Repeating escalation and later recipients are pending (PD-27).

### 10.5 Reminder_Rule_Step_Channels

| Item | Detail |
|---|---|
| Source | Proposed |
| Owning component | NE-02 |
| Related requirements | FR-NTF-001; PDF §5.2 (Day 14: WhatsApp + Email) |
| Columns | 2 |

**Purpose.** Links a step to one or more channels, because a step can use more than one channel (for example WhatsApp and Email on Day 14).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| RuleStepId | INT | Yes | PK, FK → Reminder_Rule_Steps.RuleStepId | The step. |
| ChannelId | TINYINT | Yes | PK, FK → Notification_Channels.ChannelId | A channel used by the step. |

**Primary key:** RuleStepId, ChannelId (composite)

**Foreign keys**

- RuleStepId → Reminder_Rule_Steps.RuleStepId (required)
- ChannelId → Notification_Channels.ChannelId (required)

**Required fields and constraints**

- Required (NOT NULL): RuleStepId, ChannelId.

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- One planned notification is created for each channel (A-102).

### 10.6 Notification_Templates

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-28) |
| Owning component | NE-04 |
| Related requirements | FR-NTF-011; NFR-PRV-005 |
| Columns | 12 |

**Purpose.** Holds the message text for each notification type, channel, and language. Messages contain only the minimum data (A-28).

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| TemplateId | INT | Yes | PK | Surrogate key. |
| NotificationTypeId | SMALLINT | Yes | FK → Notification_Types.NotificationTypeId | Notification type. |
| ChannelId | TINYINT | Yes | FK → Notification_Channels.ChannelId | Channel. |
| LanguageCode | NVARCHAR(10) | Yes |  | Language of the text (for example en). |
| Subject | NVARCHAR(200) | No |  | Subject line. Used for email. |
| BodyText | NVARCHAR(2000) | Yes |  | Text with placeholders for the Innovation ID, title, deadline, and required action. |
| ExternalTemplateName | NVARCHAR(100) | No |  | Name of the approved WhatsApp template, if the channel needs one. |
| ExternalApprovalStatus | NVARCHAR(15) | No |  | Approval state of the external template. |
| IsActive | BIT | Yes |  | Template is in use. Default: 1. |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Date and time of the last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | Employee who made the last change. Null when the System made it. |

**Primary key:** TemplateId

**Foreign keys**

- NotificationTypeId → Notification_Types.NotificationTypeId (required)
- ChannelId → Notification_Channels.ChannelId (required)
- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): TemplateId, NotificationTypeId, ChannelId, LanguageCode, BodyText, IsActive, CreatedAt.
- UNIQUE (NotificationTypeId, ChannelId, LanguageCode)

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- Wording, languages, the phone call script, and approval handling are pending (PD-28, PD-65, PD-04).
- Template text must not include contact numbers or other personal data of third parties.

### 10.7 Planned_Notifications

| Item | Detail |
|---|---|
| Source | Proposed (A-70) |
| Owning component | NE-01 |
| Related requirements | BR-035, BR-037, BR-038; FR-NTF-008, FR-NTF-014 to 016; NFR-REL-002, NFR-REL-003, NFR-REL-006 |
| Columns | 17 |

**Purpose.** Holds the schedule: one row for each step, channel, and recipient of an assigned innovation. The scheduler finds due rows here. The row also carries the state of the notification during sending.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| PlannedNotificationId | BIGINT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| AssignmentId | INT | Yes | FK → Innovation_Assignments.AssignmentId | The assignment that the schedule belongs to. |
| RuleStepId | INT | Yes | FK → Reminder_Rule_Steps.RuleStepId | The rule step that created this row. |
| ChannelId | TINYINT | Yes | FK → Notification_Channels.ChannelId | Channel. |
| RecipientEmployeeId | INT | Yes | FK → Employees.EmployeeId | Recipient. |
| DueAtUtc | DATETIME2(0) | Yes |  | When the notification is due (UTC). |
| Status | NVARCHAR(15) | Yes |  | PLANNED, DUE, CHECKING, SENDING, RETRYING, SENT, DELIVERED, FAILED, SKIPPED, or CANCELLED (see the lifecycle in `system_architecture.md` Section 8.6). Default: 'PLANNED'. |
| StatusReason | NVARCHAR(100) | No |  | Reason for SKIPPED, CANCELLED, or FAILED (for example INNOVATION_COMPLETED). |
| AttemptCount | TINYINT | Yes |  | Send attempts so far. Default: 0. |
| NextAttemptAtUtc | DATETIME2(0) | No |  | Time of the next retry (UTC). |
| LeasedBy | NVARCHAR(100) | No |  | Worker that has taken the row. Makes sure only one worker handles it. |
| LeaseUntilUtc | DATETIME2(0) | No |  | The lease ends at this time (UTC). |
| UniqueKey | NVARCHAR(200) | Yes | UQ | Key built from the assignment, step, channel, and recipient. Prevents duplicates. |
| CreatedAt | DATETIME2(0) | Yes |  | Date and time the row was created (UTC). Default: current UTC time. |
| UpdatedAt | DATETIME2(0) | No |  | Last change (UTC). |
| RowVersion | ROWVERSION | Yes |  | Version marker for safe concurrent updates. |

**Primary key:** PlannedNotificationId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- AssignmentId → Innovation_Assignments.AssignmentId (required)
- RuleStepId → Reminder_Rule_Steps.RuleStepId (required)
- ChannelId → Notification_Channels.ChannelId (required)
- RecipientEmployeeId → Employees.EmployeeId (required)

**Required fields and constraints**

- Required (NOT NULL): PlannedNotificationId, InnovationId, AssignmentId, RuleStepId, ChannelId, RecipientEmployeeId, DueAtUtc, Status, AttemptCount, UniqueKey, CreatedAt, RowVersion.
- UNIQUE (UniqueKey)
- CHECK (Status IN ('PLANNED','DUE','CHECKING','SENDING','RETRYING','SENT','DELIVERED','FAILED','SKIPPED','CANCELLED'))
- CHECK (AttemptCount >= 0)

**Indexes (proposed)**

- (Status, DueAtUtc) filtered to open statuses, for the due-notification pickup
- (InnovationId, Status) for cancellation when an innovation is completed
- (AssignmentId)

**Notes and pending clarification**

- Created when an innovation has an assignee and a target date (RULE-REM, RULE-CAN). Cancelled, never deleted, when it is no longer needed (RULE-CAN-01).
- Which check results lead to SKIPPED or CANCELLED is pending (PD-12). Retry rules (PD-13), missed notifications after downtime (PD-39), and day counting (PD-29) are pending.
- Rows for completed innovations are removed or archived under the retention rule (PD-19).

### 10.8 Notification_Logs

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | NE-10 |
| Related requirements | BR-031, BR-040; FR-NTF-017, FR-RPT-008, FR-RPT-009; NFR-AUD-004 |
| Columns | 20 |

**Purpose.** The notification history. One row for every attempt, skip, or cancellation, with the outcome and the reason.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| NotificationLogId | BIGINT | Yes | PK | Surrogate key. |
| PlannedNotificationId | BIGINT | No | FK → Planned_Notifications.PlannedNotificationId | The planned notification. Empty for notifications not created from the schedule. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| RecipientEmployeeId | INT | Yes | FK → Employees.EmployeeId | Recipient. |
| ChannelId | TINYINT | Yes | FK → Notification_Channels.ChannelId | Channel. |
| NotificationTypeId | SMALLINT | Yes | FK → Notification_Types.NotificationTypeId | Notification type. |
| TemplateId | INT | No | FK → Notification_Templates.TemplateId | Template used. |
| EscalationLogId | BIGINT | No | FK → Escalation_Logs.EscalationLogId | Escalation that this notification belongs to, if any. |
| AttemptNumber | TINYINT | Yes |  | 1 for the first attempt, and so on. |
| Outcome | NVARCHAR(15) | Yes |  | ACCEPTED, DELIVERED, FAILED, SKIPPED, or CANCELLED. |
| ReasonCode | NVARCHAR(50) | No |  | Reason for SKIPPED, CANCELLED, or FAILED (for example INNOVATION_COMPLETED, ALREADY_SENT, NO_CONSENT, CONTACT_MISSING, RETRIES_EXHAUSTED). |
| RecipientContactMasked | NVARCHAR(100) | No |  | Masked contact value, never the full number or address (NFR-PRV-003). |
| ProviderName | NVARCHAR(50) | No |  | Provider that handled the message. |
| ProviderMessageId | NVARCHAR(200) | No |  | Identifier returned by the provider. Links delivery status callbacks. |
| ProviderStatus | NVARCHAR(50) | No |  | Latest provider status (for example answered or not answered for a call). |
| ProviderStatusAtUtc | DATETIME2(0) | No |  | Time of the latest provider status (UTC). |
| ErrorCode | NVARCHAR(50) | No |  | Provider or system error code. |
| ErrorMessage | NVARCHAR(500) | No |  | Short error text. Never contains secrets. |
| AttemptedAtUtc | DATETIME2(0) | Yes |  | Time of the attempt (UTC). |
| CreatedAt | DATETIME2(0) | Yes |  | Time the row was written (UTC). |

**Primary key:** NotificationLogId

**Foreign keys**

- PlannedNotificationId → Planned_Notifications.PlannedNotificationId (optional)
- InnovationId → Innovations.InnovationId (required)
- RecipientEmployeeId → Employees.EmployeeId (required)
- ChannelId → Notification_Channels.ChannelId (required)
- NotificationTypeId → Notification_Types.NotificationTypeId (required)
- TemplateId → Notification_Templates.TemplateId (optional)
- EscalationLogId → Escalation_Logs.EscalationLogId (optional)

**Required fields and constraints**

- Required (NOT NULL): NotificationLogId, InnovationId, RecipientEmployeeId, ChannelId, NotificationTypeId, AttemptNumber, Outcome, AttemptedAtUtc, CreatedAt.
- CHECK (Outcome IN ('ACCEPTED','DELIVERED','FAILED','SKIPPED','CANCELLED'))
- CHECK (AttemptNumber >= 1)

**Indexes (proposed)**

- (InnovationId, AttemptedAtUtc)
- (RecipientEmployeeId, AttemptedAtUtc)
- (ProviderMessageId)
- (PlannedNotificationId, AttemptNumber)

**Notes and pending clarification**

- Append-only (A-96). Delivery status updates are written as new rows or as updates to the provider status columns of the attempt row, to be decided with PD-62.
- The full message text is not stored. The template and key values are enough to show what was sent (A-103). Whether the full text is stored is pending (PD-75).
- Who can see the history is pending (PD-30).

---

## 11. Escalation Records

This section describes the record of escalations. *Source: PDF §4 Step 8, §5.2, §9.1; BRD BR-024 to BR-026, BR-028; FRD Section 9; `business_rules.md` RULE-ESC.*

**How it fits together.** Escalation steps are configured as steps of kind ESCALATION in the reminder rule structure (A-100). When an innovation is overdue, the Escalation Manager writes one row to Escalation_Logs. The notifications sent for that escalation are rows in Notification_Logs that point to the escalation.

### 11.1 Escalation_Logs

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | NE-09 |
| Related requirements | BR-024, BR-025; FR-ESC-001 to FR-ESC-010 |
| Columns | 13 |

**Purpose.** Records each escalation of an overdue innovation. The notifications sent for the escalation are linked from Notification_Logs.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| EscalationLogId | BIGINT | Yes | PK | Surrogate key. |
| InnovationId | INT | Yes | FK → Innovations.InnovationId | The innovation. |
| AssignmentId | INT | No | FK → Innovation_Assignments.AssignmentId | The assignment that was current. |
| RuleStepId | INT | No | FK → Reminder_Rule_Steps.RuleStepId | The escalation step that triggered it. |
| EscalationLevel | TINYINT | No |  | Level of the escalation. Pending (PD-27). |
| TriggeredAtUtc | DATETIME2(0) | Yes |  | Time the escalation started (UTC). |
| TargetDateAtTrigger | DATE | Yes |  | Target date at that time. |
| DaysOverdue | SMALLINT | Yes |  | Days past the target date at that time. |
| ResponsibleManagerEmployeeId | INT | No | FK → Employees.EmployeeId | The responsible manager who was notified. Which role this is, is pending (PD-06). |
| AssigneeEmployeeId | INT | No | FK → Employees.EmployeeId | The employee who was assigned at that time. |
| Outcome | NVARCHAR(15) | Yes |  | TRIGGERED, NOTIFIED, FAILED, or CANCELLED. |
| CancelReason | NVARCHAR(100) | No |  | Reason when CANCELLED (for example INNOVATION_COMPLETED). |
| CreatedAt | DATETIME2(0) | Yes |  | Time the row was written (UTC). |

**Primary key:** EscalationLogId

**Foreign keys**

- InnovationId → Innovations.InnovationId (required)
- AssignmentId → Innovation_Assignments.AssignmentId (optional)
- RuleStepId → Reminder_Rule_Steps.RuleStepId (optional)
- ResponsibleManagerEmployeeId → Employees.EmployeeId (optional)
- AssigneeEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): EscalationLogId, InnovationId, TriggeredAtUtc, TargetDateAtTrigger, DaysOverdue, Outcome, CreatedAt.
- CHECK (Outcome IN ('TRIGGERED','NOTIFIED','FAILED','CANCELLED'))
- CHECK (DaysOverdue >= 0)

**Indexes (proposed)**

- (InnovationId, TriggeredAtUtc)
- (ResponsibleManagerEmployeeId, TriggeredAtUtc)

**Notes and pending clarification**

- Append-only except for the outcome fields of a record that is still open (A-96).
- Levels, repetition, later recipients, and the expected manager response are pending (PD-27). The responsible manager is pending (PD-06). Who can see the history is pending (PD-30).

---

## 12. Audit Logs and System Data

This section describes the audit log, the event outbox, and system settings. *Source: PDF §7.3, §9.1, §12, §18; BRD BR-032; FRD Section 12; `non_functional_requirements.md` Section 7.*

**How it fits together.** Audit_Logs is the trusted record of activity. Domain_Event_Outbox holds events that are saved with a data change and passed on afterwards, so that no event is lost. System_Settings holds non-secret settings.

### 12.1 Audit_Logs

| Item | Detail |
|---|---|
| Source | PDF §9.1 |
| Owning component | APP-11 |
| Related requirements | BR-032; FR-AUD-001 to FR-AUD-003; NFR-AUD-001 to NFR-AUD-008; NFR-SEC-013 |
| Columns | 15 |

**Purpose.** A trusted record of system activity: who did what, when, and to which record.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| AuditLogId | BIGINT | Yes | PK | Surrogate key. |
| OccurredAtUtc | DATETIME2(3) | Yes |  | Time of the action (UTC). |
| ActorType | NVARCHAR(10) | Yes |  | USER or SYSTEM. |
| ActorEmployeeId | INT | No | FK → Employees.EmployeeId | User who did the action. Empty for SYSTEM. |
| ActorRoleId | INT | No | FK → Roles.RoleId | Role of the user at that time. |
| ActionCode | NVARCHAR(60) | Yes |  | What was done (for example INNOVATION_APPROVED, ASSIGNMENT_CHANGED, LOGIN_FAILED). |
| EntityType | NVARCHAR(40) | Yes |  | Type of the record that was affected (for example Innovation, Employee, ReminderRule). |
| EntityId | BIGINT | No |  | Key of the affected record. |
| InnovationId | INT | No | FK → Innovations.InnovationId | The innovation, when the action concerns one. Allows the full history of an innovation (NFR-AUD-008). |
| Result | NVARCHAR(10) | Yes |  | SUCCESS, DENIED, or FAILURE. |
| OldValuesJson | NVARCHAR(MAX) | No |  | Values before the change. Only fields needed for audit. |
| NewValuesJson | NVARCHAR(MAX) | No |  | Values after the change. |
| CorrelationId | NVARCHAR(50) | No |  | Identifier that links all log lines of one request. |
| ClientAddress | NVARCHAR(45) | No |  | Network address of the client. Whether it is stored is pending (PD-76). |
| Details | NVARCHAR(500) | No |  | Short extra information. |

**Primary key:** AuditLogId

**Foreign keys**

- ActorEmployeeId → Employees.EmployeeId (optional)
- ActorRoleId → Roles.RoleId (optional)
- InnovationId → Innovations.InnovationId (optional)

**Required fields and constraints**

- Required (NOT NULL): AuditLogId, OccurredAtUtc, ActorType, ActionCode, EntityType, Result.
- CHECK (ActorType IN ('USER','SYSTEM'))
- CHECK (Result IN ('SUCCESS','DENIED','FAILURE'))
- CHECK ((ActorType = 'USER' AND ActorEmployeeId IS NOT NULL) OR ActorType = 'SYSTEM')

**Indexes (proposed)**

- (InnovationId, OccurredAtUtc)
- (ActorEmployeeId, OccurredAtUtc)
- (EntityType, EntityId)
- (ActionCode, OccurredAtUtc)

**Notes and pending clarification**

- Append-only. The application account has no right to change or delete rows (A-96, NFR-AUD-003).
- Old and new values must not contain passwords, secrets, or full contact details (NFR-SEC-004, NFR-PRV-003).
- Which activities are logged, how long entries are kept, and who can view them are pending (PD-31, PD-19, PD-30). Storage of client address is pending (PD-76).

### 12.2 Domain_Event_Outbox

| Item | Detail |
|---|---|
| Source | Proposed (A-71) |
| Owning component | APP-13 |
| Related requirements | NFR-REL-002; PDF §5.4 (event-based processing) |
| Columns | 9 |

**Purpose.** Holds domain events that were saved together with a data change and wait to be passed on to the Notification Engine and other consumers, so that no event is lost.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| EventId | BIGINT | Yes | PK | Surrogate key. |
| EventType | NVARCHAR(60) | Yes |  | Event name (for example InnovationAssigned, InnovationCompleted). |
| AggregateType | NVARCHAR(40) | Yes |  | Type of the record (for example Innovation). |
| AggregateId | BIGINT | Yes |  | Key of the record. |
| PayloadJson | NVARCHAR(MAX) | Yes |  | Minimum data needed by the consumer. No personal contact data. |
| CreatedAtUtc | DATETIME2(3) | Yes |  | Time the event was saved (UTC). |
| ProcessedAtUtc | DATETIME2(3) | No |  | Time the event was handled (UTC). Empty while waiting. |
| AttemptCount | TINYINT | Yes |  | Delivery attempts so far. Default: 0. |
| LastError | NVARCHAR(500) | No |  | Last error text. No secrets. |

**Primary key:** EventId

**Foreign keys:** None.

**Required fields and constraints**

- Required (NOT NULL): EventId, EventType, AggregateType, AggregateId, PayloadJson, CreatedAtUtc, AttemptCount.

**Indexes (proposed)**

- (ProcessedAtUtc, EventId) filtered to unprocessed rows

**Notes and pending clarification**

- Consumers must ignore an event that they have already handled (idempotent, NFR-REL-003).
- Processed rows are removed or archived under the retention rule (PD-19).

### 12.3 System_Settings

| Item | Detail |
|---|---|
| Source | Proposed; Pending (PD-28) |
| Owning component | APP-04 |
| Related requirements | FR-AUD-004; PDF §12 (System Settings) |
| Columns | 6 |

**Purpose.** Holds non-secret system settings that the Super Admin manages.

**Columns**

| Column | Data type | Required | Key | Description |
|---|---|---|---|---|
| SettingKey | NVARCHAR(100) | Yes | PK | Name of the setting. |
| SettingValue | NVARCHAR(1000) | Yes |  | Value of the setting. |
| ValueType | NVARCHAR(20) | Yes |  | Type of the value (for example text, number, flag). |
| Description | NVARCHAR(250) | No |  | What the setting does. |
| UpdatedAt | DATETIME2(0) | No |  | Last change (UTC). |
| UpdatedByEmployeeId | INT | No | FK → Employees.EmployeeId | User who made the last change. |

**Primary key:** SettingKey

**Foreign keys**

- UpdatedByEmployeeId → Employees.EmployeeId (optional)

**Required fields and constraints**

- Required (NOT NULL): SettingKey, SettingValue, ValueType.

**Indexes (proposed)**

- None beyond the keys and unique constraints.

**Notes and pending clarification**

- **No secrets are stored here.** Keys and credentials stay in the secrets store (NFR-SEC-009).
- The content of the System Settings and Notification Configuration screens is not defined in the PDF (PD-28).

---

## 13. Dashboard and Reporting Data Requirements

*Source: PDF §4 Step 11, §12 (Management Dashboard), §7.2; BRD BR-027 to BR-029, BR-031; FRD Sections 10 and 11*

### 13.1 Approach

In the baseline, dashboards and reports read from the main tables and from read-only **views** through the Reporting Service (APP-10). No summary tables or reporting copy are used until volumes or response times require them (A-105, A-80, PD-63). The current-state columns on Innovations (status, target date, progress, overdue marker) keep the common dashboard queries fast (A-97).

### 13.2 Dashboard Measures

| Measure (PDF §12) | Data Source | Calculation | Pending Clarification |
|---|---|---|---|
| Total Innovations | Innovations | Count of all innovations in the user's scope | None |
| Approved Innovations | Approval_History, Innovations | Count of innovations with an APPROVED decision, or with a status at or after Approved. The choice is not made. | PD-24 |
| Completed Innovations | Innovations | Count where the status is Completed (CompletedAt is filled) | None |
| Pending Innovations | Innovations, Innovation_Statuses | Count of innovations in the statuses that are defined as pending. For example, waiting for review, or not yet completed. | PD-24 |
| Overdue Innovations | Innovations | Count where OverdueSinceUtc is filled and the innovation is not in a final status | PD-25 |
| Tower-Wise Performance | Innovations, Towers, Innovation_Statuses | Counts by tower and status. Rates such as completion rate or on-time completion (CompletedAt compared with TargetCompletionDate) once defined. | PD-14 |
| Employee-Wise Performance | Innovation_Assignments, Innovations, Employees | Counts and rates by assignee (current or past assignments). Whether it is by assignee, by submitter, or both is not defined. | PD-14, PD-44, PD-30 |

### 13.3 Reports

| Report | Data Source | Data Needed | Pending Clarification |
|---|---|---|---|
| Innovation statistics (FR-RPT-001) | Innovations, Towers, Innovation_Statuses | Counts by tower, status, priority, and period (SubmittedAt, CompletedAt) | PD-14 |
| Completion rates (FR-RPT-002) | Innovations | Completed compared with total, with the period. Formula is not defined. | PD-14 |
| Pending activities (FR-RPT-003) | Innovations, Innovation_Assignments, Employees | Open innovations with assignee, target date, status, and progress | PD-24 |
| Performance reports (FR-RPT-004) | Innovations, Innovation_Assignments, Innovation_Updates | By tower and by employee | PD-14 |
| Overdue report (FR-RPT-005) | Innovations, Escalation_Logs, Innovation_Assignments | Overdue innovations, target date, days overdue (today minus target date), assignee, last escalation | PD-25, PD-27 |
| Notification history (FR-RPT-008 to FR-RPT-011) | Notification_Logs, Notification_Channels, Notification_Types | Per innovation or recipient: type, channel, time, outcome, reason | PD-30, PD-75 |
| Approval history | Approval_History | Decisions per innovation, with decision maker and time | PD-21, PD-30 |
| Escalation history | Escalation_Logs, Notification_Logs | Escalations per innovation, with recipients and outcome | PD-27, PD-30 |
| Innovation timeline (NFR-AUD-008) | Innovation_Status_History, Approval_History, Innovation_Assignments, Innovation_Updates, Innovation_Deadline_History, Notification_Logs, Escalation_Logs, Audit_Logs | All events of one innovation in time order | PD-31 |
| Export of reports (FR-RPT-007) | As above | Output formats and filters are not defined | PD-14 |

### 13.4 Role Scope in Reporting Data

Every dashboard and report is limited to the user's scope (FR-RPT-006, GAR-01). The data supports each scope as follows.

| Scope | How the Data Is Filtered |
|---|---|
| All towers (Innovation Manager, Management) | No tower filter. |
| Own tower (Tower Lead) | Innovations.TowerId equals the user's Employees.TowerId. |
| Own (Employee) | Innovations.SubmittedByEmployeeId equals the user, or the current assignment (IsCurrent = 1) is to the user, or to a team that the user belongs to (Team_Members). |
| Assigned (Project Manager) | The innovation is linked to the user in Innovation_Project_Managers (pending, PD-46). |

Which roles may see which dashboards and reports is pending (PD-45, PD-44).

### 13.5 Proposed Reporting Views (Design Only)

Views are read-only and are owned by the Reporting Service. They are proposals. No SQL is given here.

| View | Content | Used By |
|---|---|---|
| `vw_Innovation_Current` | One row per innovation with tower, status, priority, current assignee or team, target date, progress, overdue marker, and linked Project Managers | Lists, dashboards, My Innovations, Team Progress |
| `vw_Overdue_Innovations` | Overdue innovations with days overdue and latest escalation | Overdue report, dashboard |
| `vw_Tower_Summary` | Counts and dates by tower and status | Tower dashboard, tower-wise performance |
| `vw_Employee_Summary` | Counts and dates by assignee | Employee-wise performance |
| `vw_Notification_History` | Notification history with channel and type names and masked contacts | Notification History screen, report |
| `vw_Innovation_Timeline` | All events of one innovation in time order | Innovation history, audit review |

### 13.6 Data Needed for Performance

- Indexes on Innovations for tower and status, submitter and status, target date, overdue marker, and submission date (see Section 7).
- Indexes on the history tables by innovation and time.
- Index on Planned_Notifications by status and due time (Section 10).
- The proposed targets are a dashboard within 5 seconds and standard reports within 30 seconds at the baseline volume (A-17, proposed). If they are not met, summary tables or a reporting copy can be added (PD-63).

### 13.7 Pending Items for Reporting

- Definitions of the counts (PD-24), of overdue (PD-25), and of performance (PD-14).
- Whether dashboards must show history over time, such as monthly trends or the state on a past date (PD-77). The status history supports this, but the need is not defined.
- Refresh frequency and filters (PD-26).
- Visibility of employee-level data (PD-30, PD-44).

---

## 14. Data Security, Privacy, and Retention

### 14.1 Data Classification (Proposed)

The confidentiality levels are not decided (PD-37). The table below is a proposal for discussion.

| Data | Where | Proposed Class | Protection |
|---|---|---|---|
| Password hashes | User_Credentials.PasswordHash | Security | Stored as salted hashes only. Read only by the Authentication Service. |
| Contact values (phone, WhatsApp, email) | Employee_Contact_Channels.ContactValue | Personal | Protected at rest. Masked when shown. Limited to the roles that need them. |
| Names and work emails | Employees | Personal | Role-based access. Protected as personal data. |
| Innovation title, description, attachments | Innovations, Attachments | Confidential (level pending, PD-37) | Role and scope checks. Not sent to external AI tools without authorisation (PDF §21 Rule 8). |
| Notification and escalation history | Notification_Logs, Escalation_Logs | Internal and personal | Masked contacts. Visibility by role (PD-30). |
| Audit entries | Audit_Logs | Internal and personal | Append-only. Restricted viewing (PD-30, PD-31). |
| Configuration | Reminder_Rules, Notification_Templates, System_Settings | Internal | Changes audited. No secrets. |

### 14.2 Protection Measures

| Measure | Description | Reference |
|---|---|---|
| Encryption in transit and at rest | All connections to the database are encrypted. Sensitive data is protected at rest. The method depends on the SQL Server edition and the hosting (PD-68, PD-36). | NFR-SEC-007, NFR-SEC-008 |
| Separate database accounts | The application account has only the rights it needs. It cannot change or delete rows of append-only tables. The Authentication Service has its own right to User_Credentials. Reporting uses a read-only account. | NFR-SEC-003, A-96 |
| Masking | Full contact values are shown only to roles that need them. History and audit tables store masked values. | NFR-PRV-003 |
| No secrets in tables | Keys and provider credentials are kept in the secrets store, not in System_Settings or any other table. | NFR-SEC-009 |
| Audit of configuration | Changes to users, roles, permissions, towers, rules, and settings are written to Audit_Logs. | GAR-09 |
| Backup | Backups cover the whole database and are protected. Proposed: daily backups, data-loss limit 24 hours, recovery time 8 hours, restore test every 3 months. | A-22, A-23 (proposed) |
| Test data | Test and development databases contain test data only. | NFR-PRV-010 |
| Message content | The notification history stores the template and key values and masked contacts. It does not store the full message text (A-103). | NFR-PRV-005, PD-75 |

### 14.3 Retention (Pending)

The retention periods are not defined (PD-19, PD-31). The design supports retention as follows:

| Data | Design Support |
|---|---|
| Innovation records and their history | Kept for the approved period, then removed or anonymised by a retention job. |
| Notification history, escalation records, audit logs | Kept for the approved period. Audit logs may need a longer period than notification history. |
| Planned notifications and processed outbox events | Can be removed or archived after the innovation is completed and the events are processed, because the history is in the log tables. |
| Personal contact data | Removed or anonymised when the employee leaves and the retention rule allows it (NFR-PRV-007, PD-48). |
| Requests to see, correct, or delete personal data | Supported by finding all rows that refer to one employee. The effect on history rows must be decided with the audit needs (NFR-PRV-008, PD-33). |

---

## 15. Data Volume (Illustrative)

The volumes below are an **order-of-magnitude estimate only**. They use the illustrative planning baseline in A-15 (1,000 users and 10,000 innovation records). They are **not confirmed** (PD-18) and are given to discuss indexes, storage, and the SQL Server edition (PD-68).

| Table | Rows (Approximate) | Basis of the Estimate |
|---|---|---|
| Employees and Employee_Contact_Channels | Hundreds to a few thousand | One row per employee, with up to two contact rows each |
| Innovations | 10,000 | A-15 |
| Innovation_Status_History | Tens of thousands | About 5 to 8 changes per innovation |
| Approval_History and Innovation_Assignments | Tens of thousands | One to a few rows per innovation |
| Innovation_Updates | Tens of thousands to about 100,000 | A few to ten updates per assigned innovation |
| Planned_Notifications | About 100,000 to 150,000 | About 11 to 14 rows per assigned innovation, based on the nine-step sample schedule with some steps on two channels |
| Notification_Logs | About 100,000 to 400,000 | One to three rows per planned notification, including retries and skips |
| Escalation_Logs | Thousands | Only overdue innovations |
| Audit_Logs | Hundreds of thousands | Many actions per innovation, plus login events |

These sizes are small for SQL Server. The main design concern is not size but the speed of the queries for due notifications, dashboards, and history. Checked on 05-12-2026: the SQL Server Express edition limits database size and memory, and the limits depend on the version. The edition decision must consider these (PD-68; see `technology_stack.md` Section 3.4).

---

## 16. Entity Relationship Diagrams

The diagrams are generated from the foreign keys in Section 4. Links from "who did it" columns (for example DecidedBy, ChangedBy, UploadedBy) and from audit columns (UpdatedBy) to Employees are **not drawn**, to keep the diagrams readable. They are listed in Section 4. A solid line with a circle means the link is optional.

### 16.1 Users, Innovations, Approval, Assignment, Progress, and Deadlines

```mermaid
erDiagram
    Roles ||--o{ Role_Permissions : "RoleId"
    Permissions ||--o{ Role_Permissions : "PermissionId"
    Roles ||--o{ Employees : "RoleId"
    Towers |o--o{ Employees : "TowerId"
    Employees ||--o| User_Credentials : "EmployeeId"
    Employees ||--o{ Employee_Contact_Channels : "EmployeeId"
    Notification_Channels ||--o{ Employee_Contact_Channels : "ChannelId"
    Towers ||--o{ Innovations : "TowerId"
    Employees ||--o{ Innovations : "SubmittedByEmployeeId"
    Priorities |o--o{ Innovations : "PriorityId"
    Innovation_Statuses ||--o{ Innovations : "StatusId"
    Innovations ||--o{ Innovation_Status_History : "InnovationId"
    Innovation_Statuses |o--o{ Innovation_Status_History : "FromStatusId"
    Innovation_Statuses ||--o{ Innovation_Status_History : "ToStatusId"
    Innovations ||--o{ Attachments : "InnovationId"
    Innovations ||--o{ Approval_History : "InnovationId"
    Innovations ||--o{ Innovation_Assignments : "InnovationId"
    Employees |o--o{ Innovation_Assignments : "AssigneeEmployeeId"
    Teams |o--o{ Innovation_Assignments : "AssigneeTeamId"
    Innovation_Assignments |o--o{ Innovation_Assignments : "PreviousAssignmentId"
    Towers |o--o{ Teams : "TowerId"
    Teams ||--o{ Team_Members : "TeamId"
    Employees ||--o{ Team_Members : "EmployeeId"
    Innovations ||--o{ Innovation_Project_Managers : "InnovationId"
    Employees ||--o{ Innovation_Project_Managers : "ProjectManagerEmployeeId"
    Innovations ||--o{ Innovation_Updates : "InnovationId"
    Innovation_Assignments |o--o{ Innovation_Updates : "AssignmentId"
    Innovations ||--o{ Final_Reviews : "InnovationId"
    Innovations ||--o{ Innovation_Deadline_History : "InnovationId"
    Extension_Requests |o--o{ Innovation_Deadline_History : "ExtensionRequestId"
    Innovations ||--o{ Extension_Requests : "InnovationId"
```

### 16.2 Notifications, Escalation, and Audit

```mermaid
erDiagram
    Towers |o--o{ Reminder_Rules : "TowerId"
    Priorities |o--o{ Reminder_Rules : "PriorityId"
    Reminder_Rules ||--o{ Reminder_Rule_Steps : "ReminderRuleId"
    Notification_Types ||--o{ Reminder_Rule_Steps : "NotificationTypeId"
    Reminder_Rule_Steps ||--o{ Reminder_Rule_Step_Channels : "RuleStepId"
    Notification_Channels ||--o{ Reminder_Rule_Step_Channels : "ChannelId"
    Notification_Types ||--o{ Notification_Templates : "NotificationTypeId"
    Notification_Channels ||--o{ Notification_Templates : "ChannelId"
    Innovations ||--o{ Planned_Notifications : "InnovationId"
    Innovation_Assignments ||--o{ Planned_Notifications : "AssignmentId"
    Reminder_Rule_Steps ||--o{ Planned_Notifications : "RuleStepId"
    Notification_Channels ||--o{ Planned_Notifications : "ChannelId"
    Employees ||--o{ Planned_Notifications : "RecipientEmployeeId"
    Planned_Notifications |o--o{ Notification_Logs : "PlannedNotificationId"
    Innovations ||--o{ Notification_Logs : "InnovationId"
    Employees ||--o{ Notification_Logs : "RecipientEmployeeId"
    Notification_Channels ||--o{ Notification_Logs : "ChannelId"
    Notification_Types ||--o{ Notification_Logs : "NotificationTypeId"
    Escalation_Logs |o--o{ Notification_Logs : "EscalationLogId"
    Innovations ||--o{ Escalation_Logs : "InnovationId"
    Innovation_Assignments |o--o{ Escalation_Logs : "AssignmentId"
    Reminder_Rule_Steps |o--o{ Escalation_Logs : "RuleStepId"
    Innovations |o--o{ Audit_Logs : "InnovationId"
```

> The final diagram will also be saved as `er_diagram.mmd` and `diagrams/database_er.mmd` when the schema is written (PDF §9.2, §16).

---

## 17. Assumptions

These assumptions extend A-01 to A-90. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-91 | Table names keep the PDF style. Column names use PascalCase. | Consistency with PDF §9.1. | — |
| A-92 | Each table has a generated whole-number key (BIGINT for high-volume log tables). The Innovation ID shown to users is a separate unique column. | Stable keys, simple joins, and a readable business identifier (PDF §2). | PD-05 |
| A-93 | All date-times are stored as DATETIME2 in UTC. Dates without time use DATE. | Extends A-29. | PD-16 |
| A-94 | Text uses NVARCHAR (Unicode). | Names and messages may use any language. | PD-78, PD-28 |
| A-95 | The application never deletes business data. Rows are set inactive or given a status. All foreign keys use NO ACTION. | History and audit needs. | PD-19 |
| A-96 | History and log tables are append-only. The application account has no right to change or delete them. | NFR-AUD-003. | — |
| A-97 | Innovations keeps copies of the current status, target date, progress, last update time, and overdue marker. The services update them together with the history rows in one transaction. | Fast lists and dashboards. | PD-05 |
| A-98 | An employee has one role and one tower. If more are allowed, a link table replaces the column. | Extends A-32 and A-11. | PD-42, PD-10 |
| A-99 | The permission matrix is stored in Permissions and Role_Permissions. Only granted permissions have a row. Pending (?) permissions have no row. | A-76, GAR-01. | PD-06 |
| A-100 | Escalation steps are steps of kind ESCALATION in Reminder_Rule_Steps. There is no separate escalation rules table. | PDF §5.2 shows one schedule that includes escalation. | PD-27 |
| A-101 | Overdue is a marker column (OverdueSinceUtc) and not a status, until the status model is decided. | The PDF uses "overdue" as a condition. FRD lists it as an indicative status. | PD-05, PD-25 |
| A-102 | One planned notification row exists for each rule step, channel, and recipient of an assignment. | Needed for duplicate prevention and cancellation (A-70). | PD-29 |
| A-103 | The notification history stores the template, key values, and masked contacts. It does not store the full message text. | Privacy (NFR-PRV-005). | PD-75 |
| A-104 | The volumes in Section 15 use A-15 and are used for discussion only. | A-15 is illustrative. | PD-18 |
| A-105 | Dashboards and reports read from base tables and views. No summary tables are used in the baseline. | Extends A-80. | PD-63 |
| A-106 | A Tower Lead is an employee with the Tower Lead role and a tower. There is no separate Tower Lead table. | Simple and allows several leads. | PD-32 |
| A-107 | ROWVERSION columns on Innovations, Employees, and Planned_Notifications protect against conflicting changes. | FR-APR-010. | — |
| A-108 | A filtered unique index allows only one current assignment per innovation. | One current assignment (FR-ASN). | PD-17 |

---

## 18. Pending Clarifications

### 18.1 New Pending Decisions

| ID | Question | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-74 | Does the organisation have an employee number that must be stored? Which identifier is used to log in: work email or employee number? | Affects the Employees table and the login design (PD-20, PD-64). | `database_schema.sql` | Open |
| PD-75 | Is the full text of each sent message stored in the notification history, or only the template and key values? | Affects privacy, storage, and the ability to show exactly what was sent (A-103). | `database_schema.sql` | Open |
| PD-76 | Do audit entries store the client network address and device details? | Affects privacy and security investigation. | `database_schema.sql` | Open |
| PD-77 | Are historical dashboards or trend reports needed (for example monthly trends, or the state on a past date)? | Decides whether the history tables are enough or snapshots are needed. | `database_schema.sql` | Open |
| PD-78 | Which database collation and case sensitivity are used? Are texts in more than one language expected? | Affects comparisons of emails and codes, sorting, and storage. | `database_schema.sql` | Open |

### 18.2 All Clarifications Used in This Design

Each row shows an unclear requirement and the tables that depend on it. Earlier decisions (PD-01 to PD-73) are defined in the earlier documents.

| ID | Clarification Needed | Tables Affected |
|---|---|---|
| PD-04 | Scope of single sign-on, mobile app, languages, and in-application AI. | `Notification_Templates` |
| PD-05 | Innovation fields, required fields, allowed values (Priority, Status), ID format, date format; whether Overdue is a status. | (general sections), `Innovation_Statuses`, `Innovations`, `Priorities` |
| PD-06 | Which role performs each "manager" step (approval, assignment, deadline, extension, final review, alerts, escalation). | (general sections), `Approval_History`, `Escalation_Logs`, `Extension_Requests`, `Final_Reviews`, `Innovation_Assignments`, `Innovation_Deadline_History`, `Reminder_Rule_Steps` |
| PD-07 | What happens after a rejection. | `Approval_History` |
| PD-08 | What happens when the final review is not satisfactory. | `Final_Reviews` |
| PD-09 | Attachment rules: types, size, number, retention. | `Attachments` |
| PD-10 | Tower selection, employees in more than one tower, tower changes. | (general sections), `Employees`, `Towers` |
| PD-11 | Extension process: who decides, reason, number allowed. | `Extension_Requests` |
| PD-12 | Action for each pre-send check result. | `Planned_Notifications` |
| PD-13 | Retry rules for failed notifications. | `Planned_Notifications` |
| PD-14 | Meaning of performance, report content, frequency, and export. | (general sections) |
| PD-16 | Consent, contact hours, time zone, source of contact details, missing contacts. | (general sections), `Employee_Contact_Channels` |
| PD-17 | Team assignments: accountability, progress updates, reminders. | (general sections), `Innovation_Assignments`, `Innovation_Updates`, `Team_Members`, `Teams` |
| PD-18 | Expected number of users, innovations, and notifications. | (general sections) |
| PD-19 | Data retention and compliance rules. | (general sections), `Audit_Logs`, `Domain_Event_Outbox`, `Planned_Notifications` |
| PD-20 | Authentication rules: sign-in method, passwords, reset, lockout, session. | `User_Credentials` |
| PD-21 | Decision comments: optional or required, who can read them. | (general sections), `Approval_History` |
| PD-22 | Editing or withdrawing a submission, and editing a completed innovation. | `Innovations` |
| PD-23 | Progress update content and frequency, decreasing progress, 100% before review. | `Innovation_Updates` |
| PD-24 | Definition of each dashboard count (for example Pending, Approved). | (general sections) |
| PD-25 | Definition of Overdue and Delayed, cut-off time, date limits. | (general sections), `Innovation_Deadline_History`, `Innovation_Statuses`, `Innovations` |
| PD-26 | Job frequency, dashboard refresh, filters. | (general sections) |
| PD-27 | Escalation levels, repetition, later recipients, expected response. | (general sections), `Escalation_Logs`, `Reminder_Rule_Steps`, `Reminder_Rules` |
| PD-28 | Message content, templates, language, phone call script, extra notification events, system settings content. | (general sections), `Notification_Templates`, `Notification_Types`, `System_Settings` |
| PD-29 | Reminder rule scope, start of "Day n", weekends and holidays. | (general sections), `Planned_Notifications`, `Priorities`, `Reminder_Rule_Steps`, `Reminder_Rules` |
| PD-30 | Which roles can see histories, logs, and personal data. | (general sections), `Audit_Logs`, `Escalation_Logs`, `Notification_Logs` |
| PD-31 | Audit log scope and retention. | (general sections), `Audit_Logs` |
| PD-32 | Tower with no Tower Lead, several, or an absent Tower Lead. | (general sections) |
| PD-33 | Laws, policies, and data location. | (general sections) |
| PD-36 | Hosting and environments. | (general sections) |
| PD-37 | Confidentiality of innovation data. | (general sections), `Attachments` |
| PD-39 | Missed notifications after downtime. | `Planned_Notifications` |
| PD-42 | Whether a user can hold more than one role. | (general sections), `Employees` |
| PD-44 | Whether Management can open individual records, or only consolidated data. | (general sections) |
| PD-45 | Which roles can see dashboards and reports, and for which scope. | (general sections) |
| PD-46 | How an innovation is linked to a Project Manager. | (general sections), `Innovation_Project_Managers` |
| PD-47 | Conflict-of-interest rules. | `Approval_History`, `Innovation_Assignments` |
| PD-48 | Handling of open work when a user changes role or tower, leaves, or is absent. | (general sections), `Employees`, `Innovation_Assignments` |
| PD-51 | Whether the assignee must be in the same tower. | `Innovation_Assignments` |
| PD-52 | Standard, default, or maximum duration; link to priority. | `Innovation_Deadline_History`, `Priorities` |
| PD-53 | Evidence needed before an innovation is marked Completed. | `Final_Reviews` |
| PD-54 | Reopening completed, rejected, or closed innovations. | `Final_Reviews` |
| PD-61 | Attachment storage location and scanning. | `Attachments` |
| PD-62 | Level of delivery tracking per channel, and email bounces. | `Notification_Logs` |
| PD-63 | Separate summary tables or a reporting copy. | (general sections) |
| PD-64 | Source of employee master data. | `Employee_Contact_Channels`, `Employees` |
| PD-65 | WhatsApp account route, template category, and approval. | `Notification_Templates` |
| PD-68 | SQL Server version and edition. | (general sections) |
| PD-69 | Token storage, refresh, and cancellation. | `User_Credentials` |
| PD-74 **(new)** | Employee number and the identifier used to log in. | `Employees` |
| PD-75 **(new)** | Whether the full text of each sent message is stored in the notification history. | (general sections), `Notification_Logs` |
| PD-76 **(new)** | Whether audit entries store the client network address and device details. | `Audit_Logs` |
| PD-77 **(new)** | Whether point-in-time (historical) dashboards and trend reports are needed. | (general sections) |
| PD-78 **(new)** | Database collation, case sensitivity, and language support for text. | (general sections), `Employees` |

---

## Appendix A: Traceability from Functional Modules to Tables

| Functional Module | Tables |
|---|---|
| FR-AUTH (authentication and access) | Employees, Roles, Permissions, Role_Permissions, User_Credentials, Audit_Logs |
| FR-SUB (innovation submission) | Innovations, Attachments, Innovation_Statuses, Priorities, Innovation_Status_History |
| FR-TWR (tower management) | Towers, Employees |
| FR-APR (approval and rejection) | Approval_History, Innovations, Innovation_Status_History |
| FR-ASN (innovation assignment) | Innovation_Assignments, Teams, Team_Members |
| FR-DLN (deadline management) | Innovations, Innovation_Deadline_History, Extension_Requests |
| FR-PRG (progress tracking and completion) | Innovation_Updates, Final_Reviews, Innovations, Innovation_Project_Managers |
| FR-NTF (automated notifications) | Reminder_Rules, Reminder_Rule_Steps, Reminder_Rule_Step_Channels, Notification_Channels, Notification_Types, Notification_Templates, Planned_Notifications, Notification_Logs, Employee_Contact_Channels |
| FR-ESC (overdue escalation) | Escalation_Logs, Reminder_Rule_Steps, Notification_Logs |
| FR-DSH (management dashboard) | Innovations, Innovation_Statuses, Innovation_Assignments, Towers, Employees |
| FR-RPT (reports and notification history) | Innovations, Notification_Logs, Escalation_Logs, Approval_History |
| FR-AUD (audit and configuration) | Audit_Logs, System_Settings, Domain_Event_Outbox |

---

## Appendix B: Coverage of the PDF Table List

PDF §9.1 proposes 12 tables and says that students must identify the relationships between them. All 12 are included.

| PDF Table | Included As | Change from the PDF Description |
|---|---|---|
| Employees | `Employees` | Holds role and tower. Contacts and credentials are in separate tables. |
| Towers | `Towers` | None. |
| Roles | `Roles` | Permissions are held in two added tables. |
| Innovations | `Innovations` | Holds current state. History is in an added table. |
| Innovation_Assignments | `Innovation_Assignments` | Supports an employee or a team. |
| Innovation_Updates | `Innovation_Updates` | None. |
| Approval_History | `Approval_History` | Tied to the submission version. |
| Reminder_Rules | `Reminder_Rules` | Steps and channels are in two added tables. Escalation steps are included. |
| Notification_Logs | `Notification_Logs` | One row per attempt. Linked to the planned notification and to escalations. |
| Escalation_Logs | `Escalation_Logs` | Notifications of an escalation are linked from Notification_Logs. |
| Attachments | `Attachments` | File kept in attachment storage. |
| Audit_Logs | `Audit_Logs` | None. |

---

## Appendix C: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] All 12 tables of PDF §9.1 are present and each added table is justified.
- [ ] Each table has a purpose, key columns with data types, a primary key, foreign keys, and required fields and constraints.
- [ ] Each assumption (A-91 to A-108) is confirmed, changed, or removed.
- [ ] Each pending clarification (Section 18) has an owner and a plan.
- [ ] No SQL script and no source code is included.
- [ ] Microsoft SQL Server is CONFIRMED, and the backend is ASP.NET Core Web API using C# (CONFIRMED).

### Related Documents

| Document | Stage | Status |
|---|---|---|
| Stage 1 requirement documents, `system_architecture.md`, `technology_stack.md` | Stage 1 and 2 | Drafts (approval pending) |
| `database_design.md` (this document) | Stage 3 | Draft v0.1 for review |
| `database_relationships.md` | Stage 3 | Not started |
| `database_schema.sql` | Stage 3 | Not started. Written only after this design is approved. |
| `er_diagram.mmd` | Stage 3 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
