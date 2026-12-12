# Database Relationships

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `database_relationships.md`
**Location in repository:** `docs/03_Database/database_relationships.md`
**Stage:** Stage 3 – Database Design
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Confirmed database:** Microsoft SQL Server. Entity Framework Core is the confirmed ORM. Exact server version and edition remain to be selected.
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§9, §9.1)
**Parent documents:** `database_design.md` (v0.1) and the approved requirement documents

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
- [1. Overview of Database Relationships](#1-overview-of-database-relationships)
- [2. List of Entities](#2-list-of-entities)
- [3. One-to-One Relationships](#3-one-to-one-relationships)
- [4. One-to-Many Relationships](#4-one-to-many-relationships)
- [5. Many-to-Many Relationships](#5-many-to-many-relationships)
- [6. Primary and Foreign Key Relationships](#6-primary-and-foreign-key-relationships)
- [7. Relationship Explanations](#7-relationship-explanations)
- [8. Data Ownership and Dependency](#8-data-ownership-and-dependency)
- [9. Referential Integrity Considerations](#9-referential-integrity-considerations)
- [10. Mermaid Entity Relationship Diagrams](#10-mermaid-entity-relationship-diagrams)
- [11. Assumptions](#11-assumptions)
- [12. Pending Clarifications](#12-pending-clarifications)
- [Appendix A: Consistency Check with the Database Design](#appendix-a-consistency-check-with-the-database-design)
- [Appendix B: Traceability to Requirements](#appendix-b-traceability-to-requirements)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

This document explains **how the tables of the database are related**: which table is the parent of which, how many rows can be linked, which links are optional, who owns the data, and what must be kept consistent. It is the relationship companion of `database_design.md` and the base for `database_schema.sql` and `er_diagram.mmd` (PDF §9.2). PDF §9.1 says that students must identify the relationships between the tables. This document does that.

### Rule: No Relationship Is Invented

Every relationship in this document comes from **one of two sources** in `database_design.md`:

1. **A foreign key** (Section 4 of `database_design.md`). There are 84 of them. Appendix A shows that the set in this document is identical.
2. **A logical link without a foreign key** that the design itself describes (for example the audit log's entity reference). These are listed separately in Section 3.3 and marked as **logical**, so they are never confused with foreign keys.

Where a requirement is unclear, the relationship is marked **pending** and the decision is named (PD-xx). Possible relationship changes that depend on a decision are listed in Section 12.2. They are **not** part of the current design.

### What This Document Does Not Contain

- No SQL scripts and no source code.
- No new tables and no new columns. If a relationship needs one, it is raised as a pending clarification.
- The backend technology is confirmed as ASP.NET Core Web API using C#. The relationships are relational and independent of the backend language.

### Labels

| Label | Meaning |
|---|---|
| **Confirmed in design** | The relationship exists as a foreign key in `database_design.md`. |
| **Logical** | A relationship that exists in the design as a rule or a reference without a foreign key. |
| **Pending (PD-xx)** | The relationship depends on an unclear requirement. |
| **Proposed** | The table that holds the relationship was added to the PDF list by the design (Section 2.2 of `database_design.md`). |

### Identifiers Used from Other Documents

| Identifier | Meaning |
|---|---|
| BR, FR, NFR, RULE, PRM, GAR | Requirement, rule, permission, and access-rule IDs from the Stage 1 documents |
| APP-xx, NE-xx | Component IDs from `system_architecture.md` |
| A-91 to A-108, PD-74 to PD-78 | Assumptions and decisions from `database_design.md` |
| A-109 onward, PD-79 onward | New in this document |

---

## 1. Overview of Database Relationships

### 1.1 Scope

The database has 33 tables (12 from PDF §9.1 and 21 proposed additions) and 84 foreign keys. Each foreign key is a **many-to-one** link from a child table to a parent table, which is the same as a **one-to-many** link seen from the parent. Many-to-many links are resolved through link tables. One one-to-one link exists.

### 1.2 Notation

| Term | Meaning |
|---|---|
| Parent | The table that holds the referenced primary key. |
| Child | The table that holds the foreign key. |
| `1 : 0..N` | The foreign key is **required**. Each child row has exactly one parent. A parent can have zero or many child rows. |
| `0..1 : 0..N` | The foreign key is **optional**. A child row has zero or one parent. A parent can have zero or many child rows. |
| `1 : 0..1` | Shared key. Each parent has zero or one child row. |
| Required or optional | Taken from the Required column of the foreign key in `database_design.md` (NOT NULL or null allowed). |

A parent row can exist without child rows, so the parent side of every relationship allows zero children (A-111).

### 1.3 Summary of the Relationships

- **Required foreign keys:** 46. **Optional foreign keys:** 38.
- **One-to-one (shared key):** 1.
- **Link-table foreign keys (many-to-many):** 8, in 4 link tables.
- **Self-references:** 2.
- **Actor, role-at-time, and audit links:** 26 (who did an action, and in which role).
- **Cross-owner foreign keys:** 64 of 84. The child table and the parent table are owned by different components (Section 8).

| Category | Foreign Keys | Meaning |
|---|---|---|
| Ownership | 20 | The child row belongs to, or is part of the history of, the parent row. The child cannot be understood without the parent. |
| Reference | 20 | The child row points to a lookup or configuration row (tower, role, status, channel, type, template, rule step). |
| Party | 8 | The child row points to the employee or team that plays a part in the record (submitter, assignee, recipient, lead, manager). |
| Actor | 12 | The child row records which user performed an action (decided, uploaded, changed, verified). |
| Role at time | 4 | The child row records the role that the user had when the action was done. |
| Link | 8 | The foreign key is part of the primary key of a link table that joins two tables. |
| Self-reference | 1 | The table points to itself. |
| Shared key (1:1) | 1 | The primary key is also the foreign key, so there is at most one child row for each parent. |
| Audit | 10 | The UpdatedByEmployeeId audit column. |
| **Total** | **84** | |

### 1.4 Central Entities

Some tables are referenced by many others. They are the hubs of the design. Changes to their keys have the widest effect.

| Entity | Foreign Keys Pointing to It | Tables Pointing to It | Meaning |
|---|---|---|---|
| `Employees` | 33 | 24 | People appear as submitter, assignee, recipient, decision maker, and in audit columns. |
| `Innovations` | 13 | 13 | The central business record. Everything about an innovation links to it. |
| `Roles` | 6 | 6 | Roles are linked to employees, permissions, and to the role used in decisions and actions. |
| `Notification_Channels` | 5 | 5 | The three channels are used in contacts, rules, templates, schedule, and history. |
| `Towers` | 4 | 4 | Towers organise employees, innovations, teams, and rule sets. |
| `Innovation_Assignments` | 4 | 4 | Assignments tie updates, schedule, and escalation to the assignee at the time. |
| `Innovation_Statuses` | 3 | 2 | Statuses are used by innovations and by their history. |
| `Notification_Types` | 3 | 3 | Types are used in rule steps, templates, and history. |
| `Reminder_Rule_Steps` | 3 | 3 | Steps drive the schedule, the channels, and escalation. |

### 1.5 How to Read This Document

| If You Want To See | Go To |
|---|---|
| Every table and its parents and children | Section 2 |
| The one-to-one link | Section 3 |
| Every foreign key, grouped by parent table | Section 4 |
| Many-to-many links and link tables | Section 5 |
| The primary key and foreign key map | Section 6 |
| The business meaning of the relationships | Section 7 |
| Who owns the data and the order of creation | Section 8 |
| What must be kept consistent | Section 9 |
| The diagrams | Section 10 |

---

## 2. List of Entities

Each entity is a table of `database_design.md`. "FKs Out" is the number of foreign keys in the table. "FKs In" is the number of foreign keys in other tables (or in the same table) that point to it.

| # | Entity (Table) | Domain | Source | Primary Key | Parent Entities | Child Entities | FKs Out | FKs In |
|---|---|---|---|---|---|---|---|---|
| 1 | `Towers` | User and Role Data | PDF §9.1 | TowerId | Employees | Employees, Innovations, Reminder_Rules, Teams | 1 | 4 |
| 2 | `Roles` | User and Role Data | PDF §9.1 | RoleId | — | Approval_History, Audit_Logs, Employees, Final_Reviews, Innovation_Assignments, Role_Permissions | 0 | 6 |
| 3 | `Permissions` | User and Role Data | Proposed | PermissionId | — | Role_Permissions | 0 | 1 |
| 4 | `Role_Permissions` | User and Role Data | Proposed | RoleId, PermissionId | Employees, Permissions, Roles | — | 3 | 0 |
| 5 | `Employees` | User and Role Data | PDF §9.1 | EmployeeId | Roles, Towers | Approval_History, Attachments, Audit_Logs, Employee_Contact_Channels, Escalation_Logs, Extension_Requests, Final_Reviews, Innovation_Assignments, Innovation_Deadline_History, Innovation_Project_Managers, Innovation_Status_History, Innovation_Updates, Innovations, Notification_Logs, Notification_Templates, Planned_Notifications, Reminder_Rules, Role_Permissions, System_Settings, Team_Members, Teams, Towers, User_Credentials | 3 | 33 |
| 6 | `User_Credentials` | User and Role Data | Proposed | EmployeeId | Employees | — | 1 | 0 |
| 7 | `Employee_Contact_Channels` | User and Role Data | Proposed | ContactChannelId | Employees, Notification_Channels | — | 3 | 0 |
| 8 | `Innovation_Statuses` | Innovation Submission Data | Proposed | StatusId | — | Innovation_Status_History, Innovations | 0 | 3 |
| 9 | `Priorities` | Innovation Submission Data | Proposed | PriorityId | — | Innovations, Reminder_Rules | 0 | 2 |
| 10 | `Innovations` | Innovation Submission Data | PDF §9.1 | InnovationId | Employees, Innovation_Statuses, Priorities, Towers | Approval_History, Attachments, Audit_Logs, Escalation_Logs, Extension_Requests, Final_Reviews, Innovation_Assignments, Innovation_Deadline_History, Innovation_Project_Managers, Innovation_Status_History, Innovation_Updates, Notification_Logs, Planned_Notifications | 6 | 13 |
| 11 | `Innovation_Status_History` | Innovation Submission Data | Proposed | StatusHistoryId | Employees, Innovation_Statuses, Innovations | — | 4 | 0 |
| 12 | `Attachments` | Innovation Submission Data | PDF §9.1 | AttachmentId | Employees, Innovations | — | 2 | 0 |
| 13 | `Approval_History` | Approval and Assignment Data | PDF §9.1 | ApprovalHistoryId | Employees, Innovations, Roles | — | 3 | 0 |
| 14 | `Innovation_Assignments` | Approval and Assignment Data | PDF §9.1 | AssignmentId | Employees, Innovations, Roles, Teams | Escalation_Logs, Innovation_Updates, Planned_Notifications | 6 | 4 |
| 15 | `Teams` | Approval and Assignment Data | Proposed | TeamId | Employees, Towers | Innovation_Assignments, Team_Members | 3 | 2 |
| 16 | `Team_Members` | Approval and Assignment Data | Proposed | TeamId, EmployeeId | Employees, Teams | — | 2 | 0 |
| 17 | `Innovation_Project_Managers` | Approval and Assignment Data | Proposed | InnovationId, ProjectManagerEmployeeId | Employees, Innovations | — | 3 | 0 |
| 18 | `Innovation_Updates` | Progress Tracking and Deadline Data | PDF §9.1 | UpdateId | Employees, Innovation_Assignments, Innovations | — | 3 | 0 |
| 19 | `Final_Reviews` | Progress Tracking and Deadline Data | Proposed | FinalReviewId | Employees, Innovations, Roles | — | 4 | 0 |
| 20 | `Innovation_Deadline_History` | Progress Tracking and Deadline Data | Proposed | DeadlineHistoryId | Employees, Extension_Requests, Innovations | — | 3 | 0 |
| 21 | `Extension_Requests` | Progress Tracking and Deadline Data | Proposed | ExtensionRequestId | Employees, Innovations | Innovation_Deadline_History | 3 | 1 |
| 22 | `Notification_Channels` | Notification Data | Proposed | ChannelId | — | Employee_Contact_Channels, Notification_Logs, Notification_Templates, Planned_Notifications, Reminder_Rule_Step_Channels | 0 | 5 |
| 23 | `Notification_Types` | Notification Data | Proposed | NotificationTypeId | — | Notification_Logs, Notification_Templates, Reminder_Rule_Steps | 0 | 3 |
| 24 | `Reminder_Rules` | Notification Data | PDF §9.1 | ReminderRuleId | Employees, Priorities, Towers | Reminder_Rule_Steps | 3 | 1 |
| 25 | `Reminder_Rule_Steps` | Notification Data | Proposed | RuleStepId | Notification_Types, Reminder_Rules | Escalation_Logs, Planned_Notifications, Reminder_Rule_Step_Channels | 2 | 3 |
| 26 | `Reminder_Rule_Step_Channels` | Notification Data | Proposed | RuleStepId, ChannelId | Notification_Channels, Reminder_Rule_Steps | — | 2 | 0 |
| 27 | `Notification_Templates` | Notification Data | Proposed | TemplateId | Employees, Notification_Channels, Notification_Types | Notification_Logs | 3 | 1 |
| 28 | `Planned_Notifications` | Notification Data | Proposed | PlannedNotificationId | Employees, Innovation_Assignments, Innovations, Notification_Channels, Reminder_Rule_Steps | Notification_Logs | 5 | 1 |
| 29 | `Notification_Logs` | Notification Data | PDF §9.1 | NotificationLogId | Employees, Escalation_Logs, Innovations, Notification_Channels, Notification_Templates, Notification_Types, Planned_Notifications | — | 7 | 0 |
| 30 | `Escalation_Logs` | Escalation Records | PDF §9.1 | EscalationLogId | Employees, Innovation_Assignments, Innovations, Reminder_Rule_Steps | Notification_Logs | 5 | 1 |
| 31 | `Audit_Logs` | Audit Logs and System Data | PDF §9.1 | AuditLogId | Employees, Innovations, Roles | — | 3 | 0 |
| 32 | `Domain_Event_Outbox` | Audit Logs and System Data | Proposed | EventId | — | — | 0 | 0 |
| 33 | `System_Settings` | Audit Logs and System Data | Proposed | SettingKey | Employees | — | 1 | 0 |

---

## 3. One-to-One Relationships

### 3.1 Confirmed One-to-One Relationship

Only **one** foreign key is a true one-to-one relationship. In it, the primary key of the child is also the foreign key to the parent. The child therefore has at most one row for each parent.

| Child Table | Key Column (PK and FK) | Parent |
|---|---|---|
| `User_Credentials` | EmployeeId | `Employees`.EmployeeId |

**Explanation.** `Employees` holds the person, role, tower, and active status. `User_Credentials` holds the login security data of the same person (password hash, failed attempts, lock time). It is kept apart so that credential data can be protected separately and read only by the Authentication Service. The link is **optional** on the child side: an employee has no row in `User_Credentials` if the organisation uses company login only (A-77 in `system_architecture.md`, PD-20).

**Status:** Confirmed in design. The table itself is **pending** because the sign-in method is not decided (PD-20). If the organisation uses company login only, this relationship does not exist.

### 3.2 "At Most One" Rules Inside One-to-Many Relationships

These rules limit a one-to-many link to one row in a given situation. They are enforced by unique constraints, not by separate foreign keys.

| Parent | Child | Rule | How It Is Enforced (from `database_design.md`) | Status |
|---|---|---|---|---|
| `Innovations` | `Innovation_Assignments` | One **current** assignment for each innovation. Earlier assignments stay as history. | Filtered unique index on InnovationId where IsCurrent = 1 (A-108) | Confirmed in design; team assignments pending (PD-17) |
| `Innovations` | `Approval_History` | One decision for each submission version. | Unique constraint on InnovationId and SubmissionVersion (FR-APR-010) | Confirmed in design; what follows a rejection is pending (PD-07) |
| `Innovations` | `Final_Reviews` | One review row for each review cycle. | Unique constraint on InnovationId and ReviewCycle | Confirmed in design; unsatisfactory review pending (PD-08) |
| `Innovations` | `Extension_Requests` | At most one **pending** extension request for each innovation. | Filtered unique index on pending requests | **Pending (PD-11)** |
| `Employees` | `Employee_Contact_Channels` | One primary active contact for each employee and channel. | Filtered unique index | Pending consent and contact rules (PD-16) |
| `Reminder_Rules` | `Reminder_Rule_Steps` | One step for each step number in a rule set. | Unique constraint on ReminderRuleId and StepNumber | Confirmed in design |
| `Notification_Types` and `Notification_Channels` | `Notification_Templates` | One template for each type, channel, and language. | Unique constraint on the three columns | Pending content (PD-28) |
| `Teams` | (tower) | One team name within a tower. | Unique constraint on TowerId and TeamName | Pending (PD-17) |

### 3.3 Logical Relationships Without a Foreign Key

These relationships are described in `database_design.md`, but they are **not** foreign keys. They are listed so that nobody assumes a foreign key exists. Their consistency is kept by the services (see Section 9).

| Logical Relationship | Columns | Why There Is No Foreign Key | Source in the Design |
|---|---|---|---|
| Audit entry to the record that was changed | Audit_Logs.EntityType and EntityId | The entry can point to any table. A single foreign key cannot do this. | Audit_Logs, columns |
| Outbox event to the record that caused it | Domain_Event_Outbox.AggregateType and AggregateId | Same reason. The event can concern any record. | Domain_Event_Outbox, columns |
| Innovation to its **current** assignment | Innovation_Assignments.IsCurrent | A foreign key from Innovations to the assignment would make a circular reference between the two tables. The current row is found by the IsCurrent flag. | Innovations, notes |
| Approval decision to the submission version | Approval_History.SubmissionVersion and Innovations.SubmissionVersion | The version is a number kept in both tables, not a separate table. | Approval_History, columns |
| Tower Lead to a tower | Employees.RoleId (Tower Lead) and Employees.TowerId | A Tower Lead is an employee with the Tower Lead role and a tower. No separate table exists (A-106 in `database_design.md`). | Employees, purpose |
| Email contact of an employee | Employees.WorkEmail and Employee_Contact_Channels | The email channel uses the work email unless another address is stored in the contact table. | Employee_Contact_Channels, purpose |
| Current-state copy to its history | Innovations (status, target date, progress) and the history tables | The copy is kept in step with the history in one transaction by the services (A-97). | Innovations, notes |
| Rule set to the innovations it applies to | Reminder_Rules.ScopeType, TowerId, PriorityId | Which rule set applies when several match is not decided. | Reminder_Rules, notes (**pending, PD-29**) |
| Attachment to its stored file | Attachments.StorageLocation | The file is in attachment storage, outside the database. | Attachments, purpose (**pending, PD-61**) |

### 3.4 No Other One-to-One Relationships

`database_design.md` has no other one-to-one relationship. For example, an employee and a tower are **not** one-to-one: a tower has many employees, and a Tower Lead is a role of an employee.

---

## 4. One-to-Many Relationships

All 84 foreign keys are listed below, grouped by **parent table**. The "Category" column explains the type of link (see Section 1.3). The explanation is the business meaning of the link. The shared-key link (`User_Credentials`) and the link-table keys also appear here because they are foreign keys, but they are described in Sections 3 and 5.

### 4.1 Parent: Towers

`Towers` (User and Role Data) is the parent in 4 relationships. Primary key: TowerId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 1 | `Employees` | TowerId | 0..1 : 0..N | Reference | The tower of the employee. Optional, because roles such as Super Admin and Management may have no tower. A Tower Lead is an employee with the Tower Lead role and a tower. |
| 2 | `Innovations` | TowerId | 1 : 0..N | Reference | The tower of the innovation. Used to route the review to the Tower Lead and to limit views to a tower. |
| 3 | `Teams` | TowerId | 0..1 : 0..N | Reference | The tower of the team, if teams belong to a tower (pending). |
| 4 | `Reminder_Rules` | TowerId | 0..1 : 0..N | Reference | The tower of a rule set with the TOWER scope. Filled only for that scope (pending). |

### 4.2 Parent: Roles

`Roles` (User and Role Data) is the parent in 6 relationships. Primary key: RoleId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 5 | `Role_Permissions` | RoleId | 1 : 0..N | Link | The role that receives the permission. A role can be granted many permissions. |
| 6 | `Employees` | RoleId | 1 : 0..N | Reference | The assigned role of the employee. One role per employee (A-98 in the design). A role has many employees. |
| 7 | `Approval_History` | DecidedByRoleId | 1 : 0..N | Role at time | The role that the decision maker used. Keeps the role at the time of the decision. |
| 8 | `Innovation_Assignments` | AssignedByRoleId | 1 : 0..N | Role at time | The role used for the assignment. The assigning roles other than the Tower Lead are pending. |
| 9 | `Final_Reviews` | ReviewedByRoleId | 0..1 : 0..N | Role at time | The role used for the review. The reviewing role is pending. |
| 10 | `Audit_Logs` | ActorRoleId | 0..1 : 0..N | Role at time | The role of the user at the time of the action. |

### 4.3 Parent: Permissions

`Permissions` (User and Role Data) is the parent in 1 relationship. Primary key: PermissionId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 11 | `Role_Permissions` | PermissionId | 1 : 0..N | Link | The permission that is granted. A permission can be granted to many roles. |

### 4.4 Parent: Employees

`Employees` (User and Role Data) is the parent in 33 relationships. Primary key: EmployeeId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 12 | `Towers` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 13 | `Role_Permissions` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 14 | `Employees` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 15 | `User_Credentials` | EmployeeId | 1 : 0..1 | Shared key (1:1) | Login security data of one employee. The key is both the primary key and the foreign key, so there is at most one row for each employee. |
| 16 | `Employee_Contact_Channels` | EmployeeId | 1 : 0..N | Ownership | The employee who owns the contact. An employee can have several contacts. |
| 17 | `Employee_Contact_Channels` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 18 | `Innovations` | SubmittedByEmployeeId | 1 : 0..N | Party | The employee who submitted the idea. |
| 19 | `Innovations` | VerifiedByEmployeeId | 0..1 : 0..N | Actor | The manager who verified the implementation at the final review. Empty until completion. |
| 20 | `Innovations` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 21 | `Innovation_Status_History` | ChangedByEmployeeId | 0..1 : 0..N | Actor | The user who caused the change. Empty when the System caused it. |
| 22 | `Attachments` | UploadedByEmployeeId | 1 : 0..N | Actor | The employee who uploaded the file. |
| 23 | `Approval_History` | DecidedByEmployeeId | 1 : 0..N | Actor | The Tower Lead (or another deciding role, once decided) who made the decision. |
| 24 | `Innovation_Assignments` | AssigneeEmployeeId | 0..1 : 0..N | Party | The assigned employee. Filled when the assignee type is EMPLOYEE. Exactly one of employee and team is filled. |
| 25 | `Innovation_Assignments` | AssignedByEmployeeId | 1 : 0..N | Actor | The user who made the assignment. |
| 26 | `Teams` | LeadEmployeeId | 0..1 : 0..N | Party | The accountable lead of the team, if one is required (pending). |
| 27 | `Teams` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 28 | `Team_Members` | EmployeeId | 1 : 0..N | Link | The member. An employee can belong to many teams (pending). |
| 29 | `Innovation_Project_Managers` | ProjectManagerEmployeeId | 1 : 0..N | Link | The Project Manager. A Project Manager may be linked to many innovations (pending). |
| 30 | `Innovation_Project_Managers` | LinkedByEmployeeId | 0..1 : 0..N | Actor | The user who made the link. |
| 31 | `Innovation_Updates` | UpdatedByEmployeeId | 1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 32 | `Final_Reviews` | SubmittedByEmployeeId | 1 : 0..N | Actor | The employee who submitted the completed work. |
| 33 | `Final_Reviews` | ReviewedByEmployeeId | 0..1 : 0..N | Actor | The manager who reviewed. Empty until the review is done. |
| 34 | `Innovation_Deadline_History` | ChangedByEmployeeId | 0..1 : 0..N | Actor | The user who set or changed the date. |
| 35 | `Extension_Requests` | RequestedByEmployeeId | 1 : 0..N | Actor | The employee who requested the extension. |
| 36 | `Extension_Requests` | DecidedByEmployeeId | 0..1 : 0..N | Actor | The user who decided the request. Empty while the request is pending. |
| 37 | `Reminder_Rules` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 38 | `Notification_Templates` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |
| 39 | `Planned_Notifications` | RecipientEmployeeId | 1 : 0..N | Party | The recipient of the notification. |
| 40 | `Notification_Logs` | RecipientEmployeeId | 1 : 0..N | Party | The recipient of the notification. |
| 41 | `Escalation_Logs` | ResponsibleManagerEmployeeId | 0..1 : 0..N | Party | The responsible manager who was notified. The role of this manager is pending. |
| 42 | `Escalation_Logs` | AssigneeEmployeeId | 0..1 : 0..N | Party | The employee who was assigned at the time. |
| 43 | `Audit_Logs` | ActorEmployeeId | 0..1 : 0..N | Actor | The user who did the action. Empty for SYSTEM actions. |
| 44 | `System_Settings` | UpdatedByEmployeeId | 0..1 : 0..N | Audit | The employee who made the last change (audit column). Optional, because changes made by the System have no employee. |

### 4.5 Parent: Innovation_Statuses

`Innovation_Statuses` (Innovation Submission Data) is the parent in 3 relationships. Primary key: StatusId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 45 | `Innovations` | StatusId | 1 : 0..N | Reference | The current status of the innovation. |
| 46 | `Innovation_Status_History` | FromStatusId | 0..1 : 0..N | Reference | The status before the change. Empty for the first entry. |
| 47 | `Innovation_Status_History` | ToStatusId | 1 : 0..N | Reference | The status after the change. |

### 4.6 Parent: Priorities

`Priorities` (Innovation Submission Data) is the parent in 2 relationships. Primary key: PriorityId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 48 | `Innovations` | PriorityId | 0..1 : 0..N | Reference | The priority of the innovation. Optional until the rule on who sets it is decided. |
| 49 | `Reminder_Rules` | PriorityId | 0..1 : 0..N | Reference | The priority of a rule set with the PRIORITY scope. Filled only for that scope (pending). |

### 4.7 Parent: Innovations

`Innovations` (Innovation Submission Data) is the parent in 13 relationships. Primary key: InnovationId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 50 | `Innovation_Status_History` | InnovationId | 1 : 0..N | Ownership | The innovation whose status changed. An innovation has many status history rows. |
| 51 | `Attachments` | InnovationId | 1 : 0..N | Ownership | The innovation that the document belongs to. An innovation can have many attachments. |
| 52 | `Approval_History` | InnovationId | 1 : 0..N | Ownership | The innovation that was decided. An innovation can have many decisions over time, with at most one for each submission version. |
| 53 | `Innovation_Assignments` | InnovationId | 1 : 0..N | Ownership | The innovation that was assigned. An innovation has many assignment rows over time, because a change creates a new row. Only one row is current. |
| 54 | `Innovation_Project_Managers` | InnovationId | 1 : 0..N | Link | The innovation that is monitored. It may be linked to several Project Managers (pending). |
| 55 | `Innovation_Updates` | InnovationId | 1 : 0..N | Ownership | The innovation that the progress update belongs to. An innovation has many updates. |
| 56 | `Final_Reviews` | InnovationId | 1 : 0..N | Ownership | The innovation that was submitted for review. One row for each review cycle. |
| 57 | `Innovation_Deadline_History` | InnovationId | 1 : 0..N | Ownership | The innovation whose target date was set or changed. An innovation has many date changes. |
| 58 | `Extension_Requests` | InnovationId | 1 : 0..N | Ownership | The innovation for which an extension is requested. |
| 59 | `Planned_Notifications` | InnovationId | 1 : 0..N | Ownership | The innovation that the planned notification is about. An innovation has many planned notifications. |
| 60 | `Notification_Logs` | InnovationId | 1 : 0..N | Ownership | The innovation that the notification is about. |
| 61 | `Escalation_Logs` | InnovationId | 1 : 0..N | Ownership | The overdue innovation that was escalated. |
| 62 | `Audit_Logs` | InnovationId | 0..1 : 0..N | Ownership | The innovation, when the action concerns one. Allows the full history of an innovation. |

### 4.8 Parent: Innovation_Assignments

`Innovation_Assignments` (Approval and Assignment Data) is the parent in 4 relationships. Primary key: AssignmentId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 63 | `Innovation_Assignments` | PreviousAssignmentId | 0..1 : 0..N | Self-reference | The assignment that this one replaced. Builds a chain of assignments for one innovation. |
| 64 | `Innovation_Updates` | AssignmentId | 0..1 : 0..N | Ownership | The assignment that was current when the update was made. Optional. |
| 65 | `Planned_Notifications` | AssignmentId | 1 : 0..N | Ownership | The assignment that the schedule belongs to. A new assignment gets a new schedule. |
| 66 | `Escalation_Logs` | AssignmentId | 0..1 : 0..N | Ownership | The assignment that was current at the time. Optional. |

### 4.9 Parent: Teams

`Teams` (Approval and Assignment Data) is the parent in 2 relationships. Primary key: TeamId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 67 | `Innovation_Assignments` | AssigneeTeamId | 0..1 : 0..N | Party | The assigned team. Filled when the assignee type is TEAM (pending clarification of teams). |
| 68 | `Team_Members` | TeamId | 1 : 0..N | Link | The team. A team has many members. |

### 4.10 Parent: Extension_Requests

`Extension_Requests` (Progress Tracking and Deadline Data) is the parent in 1 relationship. Primary key: ExtensionRequestId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 69 | `Innovation_Deadline_History` | ExtensionRequestId | 0..1 : 0..N | Ownership | The extension request that caused the change. Empty for changes not caused by a request. |

### 4.11 Parent: Notification_Channels

`Notification_Channels` (Notification Data) is the parent in 5 relationships. Primary key: ChannelId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 70 | `Employee_Contact_Channels` | ChannelId | 1 : 0..N | Reference | The channel that the contact is for (WhatsApp, Email, or Phone). |
| 71 | `Reminder_Rule_Step_Channels` | ChannelId | 1 : 0..N | Link | A channel used by the step. A channel is used by many steps. |
| 72 | `Notification_Templates` | ChannelId | 1 : 0..N | Reference | The channel that the text is for. |
| 73 | `Planned_Notifications` | ChannelId | 1 : 0..N | Reference | The channel to use. |
| 74 | `Notification_Logs` | ChannelId | 1 : 0..N | Reference | The channel that was used. |

### 4.12 Parent: Notification_Types

`Notification_Types` (Notification Data) is the parent in 3 relationships. Primary key: NotificationTypeId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 75 | `Reminder_Rule_Steps` | NotificationTypeId | 1 : 0..N | Reference | The notification type that the step sends. |
| 76 | `Notification_Templates` | NotificationTypeId | 1 : 0..N | Reference | The notification type that the text is for. |
| 77 | `Notification_Logs` | NotificationTypeId | 1 : 0..N | Reference | The notification type. |

### 4.13 Parent: Reminder_Rules

`Reminder_Rules` (Notification Data) is the parent in 1 relationship. Primary key: ReminderRuleId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 78 | `Reminder_Rule_Steps` | ReminderRuleId | 1 : 0..N | Ownership | The rule set that the step belongs to. A rule set has many steps. |

### 4.14 Parent: Reminder_Rule_Steps

`Reminder_Rule_Steps` (Notification Data) is the parent in 3 relationships. Primary key: RuleStepId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 79 | `Reminder_Rule_Step_Channels` | RuleStepId | 1 : 0..N | Link | The step. A step can use several channels. |
| 80 | `Planned_Notifications` | RuleStepId | 1 : 0..N | Reference | The rule step that created the row. |
| 81 | `Escalation_Logs` | RuleStepId | 0..1 : 0..N | Reference | The escalation step that triggered the escalation. Optional. |

### 4.15 Parent: Notification_Templates

`Notification_Templates` (Notification Data) is the parent in 1 relationship. Primary key: TemplateId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 82 | `Notification_Logs` | TemplateId | 0..1 : 0..N | Reference | The template that was used. Optional. |

### 4.16 Parent: Planned_Notifications

`Planned_Notifications` (Notification Data) is the parent in 1 relationship. Primary key: PlannedNotificationId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 83 | `Notification_Logs` | PlannedNotificationId | 0..1 : 0..N | Ownership | The planned notification that the attempt belongs to. A planned notification can have several attempts. Optional for notifications not created from the schedule. |

### 4.17 Parent: Escalation_Logs

`Escalation_Logs` (Escalation Records) is the parent in 1 relationship. Primary key: EscalationLogId.

| # | Child (Many) | Foreign Key Column | Cardinality (Parent : Child) | Category | Explanation |
|---|---|---|---|---|---|
| 84 | `Notification_Logs` | EscalationLogId | 0..1 : 0..N | Ownership | The escalation that the notification belongs to. An escalation can have several notifications. Empty for other notifications. |

---

## 5. Many-to-Many Relationships

A many-to-many relationship cannot be stored directly in a relational database. It is stored through a table that holds a foreign key to each side. `database_design.md` has **four link tables** (the primary key is made of the two foreign keys) and **three association tables** (they join two tables but have their own key and extra columns).

### 5.1 Link Tables

| Many-to-Many Between | Link Table | Primary Key | Extra Columns | Status |
|---|---|---|---|---|
| `Roles` and `Permissions` | `Role_Permissions` | RoleId + PermissionId | ScopeCode, BasisType | Proposed (A-99 in the design). Only granted permissions have a row. |
| `Teams` and `Employees` | `Team_Members` | TeamId + EmployeeId | JoinedAt, LeftAt, IsActive | **Pending (PD-17)** |
| `Innovations` and `Employees` (Project Managers) | `Innovation_Project_Managers` | InnovationId + ProjectManagerEmployeeId | LinkedAt, LinkedByEmployeeId | **Pending (PD-46)** |
| `Reminder_Rule_Steps` and `Notification_Channels` | `Reminder_Rule_Step_Channels` | RuleStepId + ChannelId | None | Proposed. A step can use more than one channel (PDF §5.2, Day 14: WhatsApp + Email). |

### 5.2 Association Tables with Their Own Key

| Joins | Table | Key | What Is Unique | Status |
|---|---|---|---|---|
| `Employees` and `Notification_Channels` | `Employee_Contact_Channels` | ContactChannelId | EmployeeId, ChannelId, ContactValue | Proposed; **pending (PD-16)** |
| `Notification_Types` and `Notification_Channels` | `Notification_Templates` | TemplateId | NotificationTypeId, ChannelId, LanguageCode | Proposed; **pending (PD-28)** |
| `Innovations` and `Employees` or `Teams` (assignee over time) | `Innovation_Assignments` | AssignmentId | One current row for each innovation | PDF §9.1; teams **pending (PD-17)** |

### 5.3 Explanations

- **Roles and permissions.** A role has many permissions and a permission belongs to many roles. The scope (all, own tower, own, assigned) belongs to the pair, so it is a column of the link table.
- **Teams and employees.** A team has many members and an employee can be in many teams. The PDF mentions assignment to a team but does not define a team, so the structure is pending.
- **Innovations and Project Managers.** One innovation can be linked to several Project Managers, and a Project Manager can monitor many innovations. The PDF has no Project Manager field, so how the link is made is pending.
- **Steps and channels.** A step can send through more than one channel, and a channel is used by many steps. One planned notification is created for each channel (A-102 in the design).
- **Employee contacts.** An employee can have a contact for each channel, and a channel has many contacts. Consent is part of the pair.
- **Templates.** A notification type can have a template for each channel and language.
- **Assignments.** An innovation can be assigned to different employees over time, and an employee can be assigned many innovations. Each assignment is a row with a start and end, so the history is kept.

### 5.4 Many-to-Many Relationships Not in the Current Design

The current design has **one role and one tower for each employee** (A-98). If the decisions below allow more, a new many-to-many link would be needed. These are **not** part of the current design.

| Possible Link | Depends On |
|---|---|
| `Employees` and `Roles` | PD-42 (can a user hold more than one role) |
| `Employees` and `Towers` | PD-10 (can an employee belong to more than one tower) |

---

## 6. Primary and Foreign Key Relationships

### 6.1 Parent Keys and the Tables That Refer to Them

Each row shows a parent table, its primary key, and every foreign key that points to it.

| Parent Table | Parent Primary Key | Referenced By (Child.Column) |
|---|---|---|
| `Towers` | TowerId (INT) | Employees.TowerId; Innovations.TowerId; Teams.TowerId; Reminder_Rules.TowerId |
| `Roles` | RoleId (INT) | Role_Permissions.RoleId; Employees.RoleId; Approval_History.DecidedByRoleId; Innovation_Assignments.AssignedByRoleId; Final_Reviews.ReviewedByRoleId; Audit_Logs.ActorRoleId |
| `Permissions` | PermissionId (INT) | Role_Permissions.PermissionId |
| `Employees` | EmployeeId (INT) | Towers.UpdatedByEmployeeId; Role_Permissions.UpdatedByEmployeeId; Employees.UpdatedByEmployeeId; User_Credentials.EmployeeId; Employee_Contact_Channels.EmployeeId; Employee_Contact_Channels.UpdatedByEmployeeId; Innovations.SubmittedByEmployeeId; Innovations.VerifiedByEmployeeId; Innovations.UpdatedByEmployeeId; Innovation_Status_History.ChangedByEmployeeId; Attachments.UploadedByEmployeeId; Approval_History.DecidedByEmployeeId; Innovation_Assignments.AssigneeEmployeeId; Innovation_Assignments.AssignedByEmployeeId; Teams.LeadEmployeeId; Teams.UpdatedByEmployeeId; Team_Members.EmployeeId; Innovation_Project_Managers.ProjectManagerEmployeeId; Innovation_Project_Managers.LinkedByEmployeeId; Innovation_Updates.UpdatedByEmployeeId; Final_Reviews.SubmittedByEmployeeId; Final_Reviews.ReviewedByEmployeeId; Innovation_Deadline_History.ChangedByEmployeeId; Extension_Requests.RequestedByEmployeeId; Extension_Requests.DecidedByEmployeeId; Reminder_Rules.UpdatedByEmployeeId; Notification_Templates.UpdatedByEmployeeId; Planned_Notifications.RecipientEmployeeId; Notification_Logs.RecipientEmployeeId; Escalation_Logs.ResponsibleManagerEmployeeId; Escalation_Logs.AssigneeEmployeeId; Audit_Logs.ActorEmployeeId; System_Settings.UpdatedByEmployeeId |
| `Innovation_Statuses` | StatusId (SMALLINT) | Innovations.StatusId; Innovation_Status_History.FromStatusId; Innovation_Status_History.ToStatusId |
| `Priorities` | PriorityId (TINYINT) | Innovations.PriorityId; Reminder_Rules.PriorityId |
| `Innovations` | InnovationId (INT) | Innovation_Status_History.InnovationId; Attachments.InnovationId; Approval_History.InnovationId; Innovation_Assignments.InnovationId; Innovation_Project_Managers.InnovationId; Innovation_Updates.InnovationId; Final_Reviews.InnovationId; Innovation_Deadline_History.InnovationId; Extension_Requests.InnovationId; Planned_Notifications.InnovationId; Notification_Logs.InnovationId; Escalation_Logs.InnovationId; Audit_Logs.InnovationId |
| `Innovation_Assignments` | AssignmentId (INT) | Innovation_Assignments.PreviousAssignmentId; Innovation_Updates.AssignmentId; Planned_Notifications.AssignmentId; Escalation_Logs.AssignmentId |
| `Teams` | TeamId (INT) | Innovation_Assignments.AssigneeTeamId; Team_Members.TeamId |
| `Extension_Requests` | ExtensionRequestId (INT) | Innovation_Deadline_History.ExtensionRequestId |
| `Notification_Channels` | ChannelId (TINYINT) | Employee_Contact_Channels.ChannelId; Reminder_Rule_Step_Channels.ChannelId; Notification_Templates.ChannelId; Planned_Notifications.ChannelId; Notification_Logs.ChannelId |
| `Notification_Types` | NotificationTypeId (SMALLINT) | Reminder_Rule_Steps.NotificationTypeId; Notification_Templates.NotificationTypeId; Notification_Logs.NotificationTypeId |
| `Reminder_Rules` | ReminderRuleId (INT) | Reminder_Rule_Steps.ReminderRuleId |
| `Reminder_Rule_Steps` | RuleStepId (INT) | Reminder_Rule_Step_Channels.RuleStepId; Planned_Notifications.RuleStepId; Escalation_Logs.RuleStepId |
| `Notification_Templates` | TemplateId (INT) | Notification_Logs.TemplateId |
| `Planned_Notifications` | PlannedNotificationId (BIGINT) | Notification_Logs.PlannedNotificationId |
| `Escalation_Logs` | EscalationLogId (BIGINT) | Notification_Logs.EscalationLogId |

Tables that no other table refers to (leaf tables): `Role_Permissions`, `User_Credentials`, `Employee_Contact_Channels`, `Innovation_Status_History`, `Attachments`, `Approval_History`, `Team_Members`, `Innovation_Project_Managers`, `Innovation_Updates`, `Final_Reviews`, `Innovation_Deadline_History`, `Reminder_Rule_Step_Channels`, `Notification_Logs`, `Audit_Logs`, `Domain_Event_Outbox`, `System_Settings`.

### 6.2 Composite Primary Keys Made of Foreign Keys

| Table | Composite Primary Key | Parts Are Foreign Keys To | Role of the Table |
|---|---|---|---|
| `Role_Permissions` | RoleId, PermissionId | Roles.RoleId, Permissions.PermissionId | Link between roles and permissions, with a scope. |
| `Team_Members` | TeamId, EmployeeId | Teams.TeamId, Employees.EmployeeId | Link between teams and employees (pending). |
| `Innovation_Project_Managers` | InnovationId, ProjectManagerEmployeeId | Innovations.InnovationId, Employees.EmployeeId | Link between innovations and Project Managers (pending). |
| `Reminder_Rule_Step_Channels` | RuleStepId, ChannelId | Reminder_Rule_Steps.RuleStepId, Notification_Channels.ChannelId | Link between rule steps and channels. |

### 6.3 Key Types

- A key that is referred to by other tables is a generated whole number (INT, SMALLINT, TINYINT, or BIGINT). The foreign key column has **the same data type** as the primary key it refers to.
- High-volume log tables use BIGINT keys (A-92 in the design). Tables that refer to them also use BIGINT for the foreign key: `Notification_Logs.PlannedNotificationId` and `Notification_Logs.EscalationLogId`.
- Business identifiers (for example `InnovationCode`, `WorkEmail`) are unique columns, **not** keys used for relationships. All relationships use the generated keys.

---

## 7. Relationship Explanations

This section explains the main relationships in business terms. The full list is in Section 4.

### 7.1 Organisation and Security

- **Towers, employees, and roles.** Each employee has one role (`Employees.RoleId`) and, for the Employee and Tower Lead roles, one tower (`Employees.TowerId`). Towers and roles are reference tables, so they can be changed without changing employee rows.
- **Roles and permissions.** `Role_Permissions` links roles to the permissions they are granted. A permission with no row for a role is denied (GAR-01).
- **Credentials and contacts.** Login data is one-to-one with the employee (`User_Credentials`). WhatsApp and phone contacts are one-to-many from the employee, with a channel for each contact (`Employee_Contact_Channels`).
- **Tower Lead.** There is no foreign key from `Towers` to a Tower Lead. A Tower Lead is an employee with the Tower Lead role and a tower. This allows several Tower Leads for a tower and avoids a circular reference (A-106 in the design; PD-32).

### 7.2 Innovation Submission

- **The innovation is the centre.** `Innovations` refers to its tower, its submitter, its priority, and its status. It is referred to by its history, attachments, decisions, assignments, updates, reviews, deadline history, extension requests, Project Manager links, planned notifications, notification history, escalations, and audit entries.
- **Status.** `Innovations.StatusId` holds the current status. `Innovation_Status_History` holds every change, with the previous status (optional for the first entry) and the new status.
- **Attachments.** Each attachment belongs to one innovation and records who uploaded it.

### 7.3 Approval and Assignment

- **Decisions.** Each row of `Approval_History` belongs to one innovation and one submission version, and records the decision maker and the role that was used. The unique pair of innovation and version allows one decision for each version.
- **Assignments.** Each row of `Innovation_Assignments` belongs to one innovation and points to **either** an employee **or** a team. A change creates a new row, and `PreviousAssignmentId` links it to the row it replaced. Only one row is current.
- **Teams.** A team can belong to a tower and can have a lead. Members are linked through `Team_Members` (pending, PD-17).
- **Project Managers.** `Innovation_Project_Managers` links innovations to the Project Managers who monitor them (pending, PD-46).

### 7.4 Progress, Review, and Deadlines

- **Progress updates.** Each update belongs to one innovation, may point to the assignment that was current, and records the employee who made it.
- **Final review.** Each submission of completed work is one row in `Final_Reviews`, for one innovation and one review cycle.
- **Deadlines.** The current target date is on `Innovations`. Each change is a row in `Innovation_Deadline_History`, which may point to the extension request that caused it. Extension requests belong to one innovation and record who requested and who decided.

### 7.5 Notifications

- **Rules.** A rule set (`Reminder_Rules`) has many steps (`Reminder_Rule_Steps`). A step refers to a notification type and, through `Reminder_Rule_Step_Channels`, to one or more channels. A rule set can be limited to a tower or a priority (pending, PD-29).
- **Templates.** A template refers to a notification type and a channel (pending, PD-28).
- **Schedule.** When an innovation is assigned, one row is created in `Planned_Notifications` for each step, channel, and recipient. It refers to the innovation, the assignment, the step, the channel, and the recipient.
- **History.** Each attempt is a row in `Notification_Logs`. It refers to the planned notification (optional), the innovation, the recipient, the channel, the type, the template (optional), and the escalation (optional).

### 7.6 Escalation

- **Escalation record.** Each escalation is a row in `Escalation_Logs`, for one overdue innovation. It optionally refers to the assignment, the escalation step, the responsible manager, and the assigned employee.
- **Notifications of an escalation.** The notifications sent for an escalation are rows in `Notification_Logs` that point to the escalation. An escalation can have several notifications (for example to the employee and to the manager).

### 7.7 Audit and Events

- **Audit entries.** Each entry optionally refers to the acting employee, the role, and the innovation. It also refers to **any** changed record through the logical entity reference (no foreign key, Section 3.3).
- **Outbox events.** Events refer to their record logically (no foreign key). They are passed to the Notification Engine and other consumers.

---

## 8. Data Ownership and Dependency

### 8.1 Ownership Rule

Each table is owned by one component (`system_architecture.md` Section 6.3). Only the owner writes to the table. Other components read it, or refer to it through the owner's interface. A child row can only be created when the parent row already exists.

| Entity | Owning Component | Depends On (Parents) | Depended On By (Children) |
|---|---|---|---|
| `Towers` | APP-04 | Employees | Employees, Innovations, Reminder_Rules, Teams |
| `Roles` | APP-04 | — | Approval_History, Audit_Logs, Employees, Final_Reviews, Innovation_Assignments, Role_Permissions |
| `Permissions` | APP-03 | — | Role_Permissions |
| `Role_Permissions` | APP-03 | Employees, Permissions, Roles | — |
| `Employees` | APP-04 | Roles, Towers | Approval_History, Attachments, Audit_Logs, Employee_Contact_Channels, Escalation_Logs, Extension_Requests, Final_Reviews, Innovation_Assignments, Innovation_Deadline_History, Innovation_Project_Managers, Innovation_Status_History, Innovation_Updates, Innovations, Notification_Logs, Notification_Templates, Planned_Notifications, Reminder_Rules, Role_Permissions, System_Settings, Team_Members, Teams, Towers, User_Credentials |
| `User_Credentials` | APP-02 | Employees | — |
| `Employee_Contact_Channels` | APP-04 | Employees, Notification_Channels | — |
| `Innovation_Statuses` | APP-12 | — | Innovation_Status_History, Innovations |
| `Priorities` | APP-05 | — | Innovations, Reminder_Rules |
| `Innovations` | APP-05 | Employees, Innovation_Statuses, Priorities, Towers | Approval_History, Attachments, Audit_Logs, Escalation_Logs, Extension_Requests, Final_Reviews, Innovation_Assignments, Innovation_Deadline_History, Innovation_Project_Managers, Innovation_Status_History, Innovation_Updates, Notification_Logs, Planned_Notifications |
| `Innovation_Status_History` | APP-05 | Employees, Innovation_Statuses, Innovations | — |
| `Attachments` | APP-05 | Employees, Innovations | — |
| `Approval_History` | APP-06 | Employees, Innovations, Roles | — |
| `Innovation_Assignments` | APP-07 | Employees, Innovations, Roles, Teams | Escalation_Logs, Innovation_Updates, Planned_Notifications |
| `Teams` | APP-07 | Employees, Towers | Innovation_Assignments, Team_Members |
| `Team_Members` | APP-07 | Employees, Teams | — |
| `Innovation_Project_Managers` | APP-04 | Employees, Innovations | — |
| `Innovation_Updates` | APP-09 | Employees, Innovation_Assignments, Innovations | — |
| `Final_Reviews` | APP-09 | Employees, Innovations, Roles | — |
| `Innovation_Deadline_History` | APP-08 | Employees, Extension_Requests, Innovations | — |
| `Extension_Requests` | APP-08 | Employees, Innovations | Innovation_Deadline_History |
| `Notification_Channels` | APP-04 | — | Employee_Contact_Channels, Notification_Logs, Notification_Templates, Planned_Notifications, Reminder_Rule_Step_Channels |
| `Notification_Types` | APP-04 | — | Notification_Logs, Notification_Templates, Reminder_Rule_Steps |
| `Reminder_Rules` | NE-02 | Employees, Priorities, Towers | Reminder_Rule_Steps |
| `Reminder_Rule_Steps` | NE-02 | Notification_Types, Reminder_Rules | Escalation_Logs, Planned_Notifications, Reminder_Rule_Step_Channels |
| `Reminder_Rule_Step_Channels` | NE-02 | Notification_Channels, Reminder_Rule_Steps | — |
| `Notification_Templates` | NE-04 | Employees, Notification_Channels, Notification_Types | Notification_Logs |
| `Planned_Notifications` | NE-01 | Employees, Innovation_Assignments, Innovations, Notification_Channels, Reminder_Rule_Steps | Notification_Logs |
| `Notification_Logs` | NE-10 | Employees, Escalation_Logs, Innovations, Notification_Channels, Notification_Templates, Notification_Types, Planned_Notifications | — |
| `Escalation_Logs` | NE-09 | Employees, Innovation_Assignments, Innovations, Reminder_Rule_Steps | Notification_Logs |
| `Audit_Logs` | APP-11 | Employees, Innovations, Roles | — |
| `Domain_Event_Outbox` | APP-13 | — | — |
| `System_Settings` | APP-04 | Employees | — |

### 8.2 Cross-Owner References

A foreign key is **cross-owner** when the child and the parent tables belong to different components. In these cases the child's owner must get the parent key from the parent's owner (for example, the Innovation Management Service uses an employee key owned by the Administration Service). There are 64 cross-owner foreign keys out of 84.

| Owning Component | Tables Owned | Reads or References Tables Owned By | Cross-Owner Foreign Keys |
|---|---|---|---|
| APP-02 | 1 | APP-04 (1) | 1 |
| APP-03 | 2 | APP-04 (2) | 2 |
| APP-04 | 8 | APP-05 (1) | 1 |
| APP-05 | 4 | APP-04 (6), APP-12 (3) | 9 |
| APP-06 | 1 | APP-04 (2), APP-05 (1) | 3 |
| APP-07 | 3 | APP-04 (7), APP-05 (1) | 8 |
| APP-08 | 2 | APP-04 (3), APP-05 (2) | 5 |
| APP-09 | 2 | APP-04 (4), APP-05 (2), APP-07 (1) | 7 |
| APP-11 | 1 | APP-04 (2), APP-05 (1) | 3 |
| APP-12 | 1 | — | 0 |
| APP-13 | 1 | — | 0 |
| NE-01 | 1 | APP-04 (2), APP-05 (1), APP-07 (1), NE-02 (1) | 5 |
| NE-02 | 3 | APP-04 (4), APP-05 (1) | 5 |
| NE-04 | 1 | APP-04 (3) | 3 |
| NE-09 | 1 | APP-04 (2), APP-05 (1), APP-07 (1), NE-02 (1) | 5 |
| NE-10 | 1 | APP-04 (3), APP-05 (1), NE-01 (1), NE-04 (1), NE-09 (1) | 7 |

### 8.3 Order of Creation (Dependency Levels)

A child row cannot exist before its parent. The levels below give a safe order for creating tables (in `database_schema.sql`) and for loading reference data. A table at level N depends only on tables of lower levels.

The ordering **ignores** the nine optional audit foreign keys `UpdatedByEmployeeId` and the self-references. These columns are empty when a row is created and are filled later (Section 9.3).

| Level | Tables | Needs Tables of Lower Levels |
|---|---|---|
| 0 | `Towers`, `Roles`, `Permissions`, `Innovation_Statuses`, `Priorities`, `Notification_Channels`, `Notification_Types`, `Domain_Event_Outbox`, `System_Settings` | None |
| 1 | `Role_Permissions`, `Employees`, `Reminder_Rules`, `Notification_Templates` | Yes |
| 2 | `User_Credentials`, `Employee_Contact_Channels`, `Innovations`, `Teams`, `Reminder_Rule_Steps` | Yes |
| 3 | `Innovation_Status_History`, `Attachments`, `Approval_History`, `Innovation_Assignments`, `Team_Members`, `Innovation_Project_Managers`, `Final_Reviews`, `Extension_Requests`, `Reminder_Rule_Step_Channels`, `Audit_Logs` | Yes |
| 4 | `Innovation_Updates`, `Innovation_Deadline_History`, `Planned_Notifications`, `Escalation_Logs` | Yes |
| 5 | `Notification_Logs` | Yes |

The deepest level is 5. A purge or retention job must work in the **reverse** order: children before parents (Section 9.6).

### 8.4 Circular References

Circular references found in the design: `Employees` and `Towers`.

- `Employees.TowerId` points to `Towers`, and `Towers.UpdatedByEmployeeId` points back to `Employees`. This is not a real dependency problem, because the audit column is optional. Towers are created first with the audit column empty. Employees are created next. The audit column is filled later.
- Self-references exist in `Employees` (UpdatedByEmployeeId) and in `Innovation_Assignments` (PreviousAssignmentId). Both columns are optional. The first row has no parent.
- The design avoids a circular reference between `Innovations` and `Innovation_Assignments` by not storing a "current assignment" foreign key in `Innovations` (Section 3.3).

---

## 9. Referential Integrity Considerations

### 9.1 General Rules from the Design

| Rule | Description | Source |
|---|---|---|
| Foreign keys are enforced | Every foreign key in Section 4 is an enforced constraint. A child cannot point to a parent that does not exist. | `database_design.md` Section 4 |
| No cascade | All foreign keys use NO ACTION on delete. A parent row cannot be deleted while child rows exist. | A-95 |
| No hard delete | The application sets rows inactive or gives them a status. It does not delete business data. | A-95 |
| Append-only history | History and log tables cannot be changed or deleted by the application account. | A-96, NFR-AUD-003 |
| Required and optional | A required foreign key is NOT NULL. An optional one allows empty values. The values are in Section 4. | Section 4 |
| Same data type | A foreign key has the same data type as the primary key it refers to. | Section 6.3 |

### 9.2 Optional Foreign Keys and Meaning of "Empty"

An empty optional foreign key has a defined meaning. It must not be used for anything else.

| Foreign Key | Empty Means |
|---|---|
| `Employees.TowerId` | The employee has no tower (for example Super Admin or Management). |
| `Innovations.PriorityId` | No priority yet (pending, PD-05). |
| `Innovations.VerifiedByEmployeeId` | Not verified yet. |
| `Innovation_Status_History.FromStatusId` | First status of the innovation. |
| `Innovation_Status_History.ChangedByEmployeeId`, `Audit_Logs.ActorEmployeeId` | The System made the change. |
| `Innovation_Assignments.AssigneeEmployeeId` / `AssigneeTeamId` | Exactly one is empty. The other is filled, according to the assignee type. |
| `Innovation_Assignments.PreviousAssignmentId` | The first assignment of the innovation. |
| `Innovation_Updates.AssignmentId` | No assignment was current. |
| `Innovation_Deadline_History.ExtensionRequestId` | The date was not changed by a request. |
| `Extension_Requests.DecidedByEmployeeId` | Not decided yet. |
| `Final_Reviews.ReviewedByEmployeeId`, `ReviewedByRoleId` | Not reviewed yet. |
| `Reminder_Rules.TowerId` / `PriorityId` | The rule set does not have that scope. |
| `Notification_Logs.PlannedNotificationId` | The notification was not created from the schedule. |
| `Notification_Logs.EscalationLogId` | The notification is not part of an escalation. |
| `Notification_Logs.TemplateId` | No template was used. |
| `Escalation_Logs.ResponsibleManagerEmployeeId` | No responsible manager was found (role pending, PD-06). |
| Every `UpdatedByEmployeeId` | The last change was made by the System, or the row has not been changed. |

### 9.3 Circular and Self-Referencing Links

- The audit columns `UpdatedByEmployeeId` are optional so that rows can be created in the order in Section 8.3, including the first employee (a self-reference) and the towers.
- The **first** Super Admin and the initial reference data (roles, towers, permissions) must be loaded in the safe order. The first employee has no `UpdatedByEmployeeId`.

### 9.4 Rules That Foreign Keys Alone Cannot Enforce

Some rules need more than a foreign key. `database_design.md` uses constraints or the services for them.

| Rule | Mechanism in the Design | Notes |
|---|---|---|
| Exactly one assignee (employee or team) | CHECK constraint on the assignee type and the two columns | Teams pending (PD-17) |
| One current assignment for each innovation | Filtered unique index (A-108) | |
| One decision for each submission version | Unique constraint | |
| Scope columns of a rule set | CHECK constraint on ScopeType, TowerId, and PriorityId | Pending (PD-29) |
| Only approved innovations can be assigned | Service rule (RULE-APR-03) | Needs the status of another table |
| Tower is required for the Employee and Tower Lead roles | Service rule | Needs the role of another table |
| The assignee belongs to the same tower | Not decided | Pending (PD-51) |
| Target date required before In Progress | Service rule (RULE-DLN-01) | Needs the status |

### 9.5 Consistency Between Related Rows of One Innovation

Several tables refer to an innovation **and** to another row that itself belongs to an innovation. A simple foreign key cannot make sure that both refer to the **same** innovation. In the current design this is kept by the services. The cases are:

| Table | Columns | Should Belong to the Same Innovation |
|---|---|---|
| `Innovation_Updates` | InnovationId and AssignmentId | The assignment must be an assignment of that innovation |
| `Planned_Notifications` | InnovationId and AssignmentId | Same |
| `Escalation_Logs` | InnovationId and AssignmentId | Same |
| `Notification_Logs` | InnovationId and PlannedNotificationId | The planned notification must be for that innovation |
| `Innovation_Deadline_History` | InnovationId and ExtensionRequestId | The request must be for that innovation |
| `Innovation_Assignments` | InnovationId and PreviousAssignmentId | The previous assignment must be for the same innovation |

Whether the database should enforce this (for example with composite keys) or the services should check it is **pending** (PD-79).

### 9.6 Deleting, Purging, and Anonymising

- Rows are not deleted during normal use (A-95).
- When the approved retention period ends (PD-19), a retention job may remove or anonymise data. It must work **children first, then parents**, in the reverse of the levels in Section 8.3. For example, notification history is removed before the planned notifications, the innovation, and the employee.
- History rows refer to employees (submitter, decision maker, recipient, actor). If an employee's personal data must be removed, the rows that refer to the employee cannot simply be deleted. Whether the employee row is anonymised in place, replaced by a placeholder, or kept is **pending** (PD-80, PD-19, PD-48).
- Inactive users, towers, roles, statuses, channels, and rule sets stay in the database so that history keeps its meaning (A-95).

### 9.7 Historical Meaning of Links

| Link | Integrity Consideration |
|---|---|
| Role at the time (`DecidedByRoleId`, `AssignedByRoleId`, `ReviewedByRoleId`, `ActorRoleId`) | The role is stored with the action, so history stays correct when the employee's role changes later. |
| Current-state copies on `Innovations` | Status, target date, progress, last update, and overdue marker must match the history tables. The services update both in one transaction (A-97). A regular check can compare them. |
| `Innovation_Assignments.IsCurrent` | Must be 1 for exactly one row of an assigned innovation. The unique index allows at most one. |
| `Planned_Notifications` and `Notification_Logs` | A planned notification is never deleted when cancelled. Its state is changed. The logs keep a link to it. |
| `Audit_Logs` and `Domain_Event_Outbox` references | There is no foreign key. If a record were purged, its audit entries would refer to a record that no longer exists. The retention rules must treat them together (PD-19, PD-31). |

### 9.8 Pending Integrity Items

PD-79 (same-innovation consistency), PD-80 (employee references after personal data is removed), PD-17 (team references), PD-46 (Project Manager link), PD-42 and PD-10 (single role and tower), PD-11 (several pending extension requests), PD-19 (retention).

---

## 10. Mermaid Entity Relationship Diagrams

The diagrams show **entities and relationships**. A solid line with a circle at the child end means the foreign key is optional. Each label is the foreign key column.

The first two diagrams show the same 54 relationships as the diagrams in Section 16 of `database_design.md`. The third diagram shows the 30 relationships that the design diagrams leave out to stay readable: who did an action, the role used, and the audit columns. Together they show all 84 foreign keys.

### 10.1 Users, Innovations, Approval, Assignment, Progress, and Deadlines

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

### 10.2 Notifications, Escalation, and Audit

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

### 10.3 Actor, Role-at-Time, and Audit Links

These are the "who did it" and "which role" links, and the `UpdatedByEmployeeId` audit columns.

```mermaid
erDiagram
    Employees |o--o{ Towers : "UpdatedByEmployeeId"
    Employees |o--o{ Role_Permissions : "UpdatedByEmployeeId"
    Employees |o--o{ Employees : "UpdatedByEmployeeId"
    Employees |o--o{ Employee_Contact_Channels : "UpdatedByEmployeeId"
    Employees |o--o{ Innovations : "VerifiedByEmployeeId"
    Employees |o--o{ Innovations : "UpdatedByEmployeeId"
    Employees |o--o{ Innovation_Status_History : "ChangedByEmployeeId"
    Employees ||--o{ Attachments : "UploadedByEmployeeId"
    Employees ||--o{ Approval_History : "DecidedByEmployeeId"
    Roles ||--o{ Approval_History : "DecidedByRoleId"
    Employees ||--o{ Innovation_Assignments : "AssignedByEmployeeId"
    Roles ||--o{ Innovation_Assignments : "AssignedByRoleId"
    Employees |o--o{ Teams : "LeadEmployeeId"
    Employees |o--o{ Teams : "UpdatedByEmployeeId"
    Employees |o--o{ Innovation_Project_Managers : "LinkedByEmployeeId"
    Employees ||--o{ Innovation_Updates : "UpdatedByEmployeeId"
    Employees ||--o{ Final_Reviews : "SubmittedByEmployeeId"
    Employees |o--o{ Final_Reviews : "ReviewedByEmployeeId"
    Roles |o--o{ Final_Reviews : "ReviewedByRoleId"
    Employees |o--o{ Innovation_Deadline_History : "ChangedByEmployeeId"
    Employees ||--o{ Extension_Requests : "RequestedByEmployeeId"
    Employees |o--o{ Extension_Requests : "DecidedByEmployeeId"
    Employees |o--o{ Reminder_Rules : "UpdatedByEmployeeId"
    Employees |o--o{ Notification_Templates : "UpdatedByEmployeeId"
    Notification_Templates |o--o{ Notification_Logs : "TemplateId"
    Employees |o--o{ Escalation_Logs : "ResponsibleManagerEmployeeId"
    Employees |o--o{ Escalation_Logs : "AssigneeEmployeeId"
    Employees |o--o{ Audit_Logs : "ActorEmployeeId"
    Roles |o--o{ Audit_Logs : "ActorRoleId"
    Employees |o--o{ System_Settings : "UpdatedByEmployeeId"
```

### 10.4 Core Innovation Relationships with Keys

The diagram shows the primary keys (PK), foreign keys (FK), and unique business keys (UK) of the core tables.

```mermaid
erDiagram
    Towers {
        INT TowerId PK
        NVARCHAR TowerCode UK
        NVARCHAR TowerName UK
        INT UpdatedByEmployeeId FK
    }
    Employees {
        INT EmployeeId PK
        NVARCHAR EmployeeNumber UK
        NVARCHAR WorkEmail UK
        INT RoleId FK
        INT TowerId FK
        INT UpdatedByEmployeeId FK
    }
    Innovations {
        INT InnovationId PK
        NVARCHAR InnovationCode UK
        INT TowerId FK
        INT SubmittedByEmployeeId FK
        TINYINT PriorityId FK
        SMALLINT StatusId FK
        INT VerifiedByEmployeeId FK
        INT UpdatedByEmployeeId FK
    }
    Innovation_Assignments {
        INT AssignmentId PK
        INT InnovationId FK
        INT AssigneeEmployeeId FK
        INT AssigneeTeamId FK
        INT AssignedByEmployeeId FK
        INT AssignedByRoleId FK
        INT PreviousAssignmentId FK
    }
    Approval_History {
        BIGINT ApprovalHistoryId PK
        INT InnovationId FK
        INT DecidedByEmployeeId FK
        INT DecidedByRoleId FK
    }
    Innovation_Updates {
        BIGINT UpdateId PK
        INT InnovationId FK
        INT AssignmentId FK
        INT UpdatedByEmployeeId FK
    }
    Final_Reviews {
        INT FinalReviewId PK
        INT InnovationId FK
        INT SubmittedByEmployeeId FK
        INT ReviewedByEmployeeId FK
        INT ReviewedByRoleId FK
    }
    Extension_Requests {
        INT ExtensionRequestId PK
        INT InnovationId FK
        INT RequestedByEmployeeId FK
        INT DecidedByEmployeeId FK
    }
    Innovation_Deadline_History {
        BIGINT DeadlineHistoryId PK
        INT InnovationId FK
        INT ExtensionRequestId FK
        INT ChangedByEmployeeId FK
    }
    Towers |o--o{ Employees : "TowerId"
    Towers ||--o{ Innovations : "TowerId"
    Employees ||--o{ Innovations : "SubmittedByEmployeeId"
    Innovations ||--o{ Approval_History : "InnovationId"
    Innovations ||--o{ Innovation_Assignments : "InnovationId"
    Employees |o--o{ Innovation_Assignments : "AssigneeEmployeeId"
    Innovation_Assignments |o--o{ Innovation_Assignments : "PreviousAssignmentId"
    Innovations ||--o{ Innovation_Updates : "InnovationId"
    Innovation_Assignments |o--o{ Innovation_Updates : "AssignmentId"
    Innovations ||--o{ Final_Reviews : "InnovationId"
    Innovations ||--o{ Innovation_Deadline_History : "InnovationId"
    Extension_Requests |o--o{ Innovation_Deadline_History : "ExtensionRequestId"
    Innovations ||--o{ Extension_Requests : "InnovationId"
```

> The final diagram will be saved as `er_diagram.mmd` and `diagrams/database_er.mmd` when the schema is written (PDF §9.2, §16).

---

## 11. Assumptions

These assumptions extend A-91 to A-108 in `database_design.md`. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-109 | All relationships in this document are taken from `database_design.md`. No relationship is added. A relationship that needs a new table or column is raised as a pending clarification. | The instruction not to invent relationships. | Appendix A |
| A-110 | A required foreign key means each child row has exactly one parent. An optional foreign key means zero or one parent. | Read from the Required column of the design. | Section 1.2 |
| A-111 | The parent side of every relationship allows zero child rows. | A parent can exist before any child. | Section 1.2 |
| A-112 | Actor, role-at-time, and audit links stay as foreign keys, but are drawn in a separate diagram. | Keeps the main diagrams readable. | Section 10 |
| A-113 | The audit entity reference and the outbox record reference have no foreign key by design. Their consistency is kept by the application. | One column pair cannot point to many tables. | Section 3.3 |
| A-114 | The creation order ignores the nine optional audit foreign keys and the self-references. | They are empty when a row is created. | Section 8.3 |

---

## 12. Pending Clarifications

### 12.1 New Pending Decisions

| ID | Question | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-79 | Should the database enforce that related rows belong to the same innovation (for example with composite keys), or should the services check it? The cases are listed in Section 9.5. | Affects the keys and foreign keys in the schema script. | `database_schema.sql` | Open |
| PD-80 | When personal data of an employee must be removed, how are the rows that refer to the employee handled: anonymise the employee row, replace the employee by a placeholder, or keep it? | Decides how the foreign keys to `Employees` behave at the end of the retention period (extends PD-19 and PD-48). | `database_schema.sql` | Open |

### 12.2 Earlier Decisions That May Change a Relationship

These decisions are open. **None of the possible changes below is part of the current design.**

| Decision | Relationship Affected | Possible Change |
|---|---|---|
| PD-05 | `Innovations` and `Innovation_Statuses`; status changes | If allowed status changes must be configurable, a status-transition table could add a relationship between statuses. |
| PD-06 | `DecidedByRoleId`, `AssignedByRoleId`, `ReviewedByRoleId`, `ResponsibleManagerEmployeeId` | The foreign keys stay. Which roles fill them is decided. |
| PD-10 | `Employees` and `Towers`; tower changes | If an employee can belong to several towers, a link table replaces `Employees.TowerId` (Section 5.4). |
| PD-11 | `Extension_Requests` | If several pending requests are allowed, the filtered unique index is removed. The relationship stays one-to-many. |
| PD-17 | `Teams`, `Team_Members`, `Innovation_Assignments.AssigneeTeamId`, `Teams.LeadEmployeeId`, `Teams.TowerId` | The team structure may change or be removed. |
| PD-20 | `User_Credentials` | If only company login is used, the one-to-one relationship does not exist. |
| PD-27 | `Reminder_Rule_Steps` (escalation steps) and `Escalation_Logs.RuleStepId` | If escalation levels need their own rules table, a new relationship is added. |
| PD-29 | `Reminder_Rules` scope; rule selection | A holiday calendar table could add a relationship. Which rule set applies is decided. |
| PD-42 | `Employees` and `Roles` | If a user can hold several roles, a link table replaces `Employees.RoleId` (Section 5.4). |
| PD-46 | `Innovation_Project_Managers` | The link may be per tower or per project instead of per innovation. |
| PD-48 | Foreign keys to `Employees` | The handling of open work when a user changes role or tower, leaves, or is deactivated. |
| PD-51 | `Innovation_Assignments` and `Employees` | A rule that the assignee must be in the same tower compares two tables. No new foreign key. |
| PD-69 | `User_Credentials` | A table for refresh tokens or a deny list could add a one-to-many link from `Employees`. |

---

## Appendix A: Consistency Check with the Database Design

The check compares this document with `database_design.md` (version 0.1). The foreign key set was compared one by one. The check was run when this document was generated.

| Check | `database_design.md` | This Document | Result |
|---|---|---|---|
| Number of tables | 33 | 33 | Match |
| Tables from PDF §9.1 | 12 | 12 | Match |
| Number of foreign keys | 84 | 84 | Match |
| Same foreign key set (child, column, parent, parent column) | 84 | 84 | Match |
| Same primary key for every table | 33 tables | 33 tables | Match |
| Required foreign keys | 46 | 46 | Match |
| Optional foreign keys | 38 | 38 | Match |

---

## Appendix B: Traceability to Requirements

| Relationship Group | Tables | Main Requirements |
|---|---|---|
| Organisation and access | Towers, Roles, Permissions, Role_Permissions, Employees, User_Credentials, Employee_Contact_Channels | BR-005 to BR-007, BR-030; FR-AUTH, FR-TWR; PRM-xxx |
| Innovation submission | Innovations, Innovation_Statuses, Priorities, Innovation_Status_History, Attachments | BR-001 to BR-005; FR-SUB |
| Approval and assignment | Approval_History, Innovation_Assignments, Teams, Team_Members, Innovation_Project_Managers | BR-008 to BR-013; FR-APR, FR-ASN |
| Progress and deadlines | Innovation_Updates, Final_Reviews, Innovation_Deadline_History, Extension_Requests | BR-014 to BR-023; FR-DLN, FR-PRG |
| Notification engine | Notification_Channels, Notification_Types, Reminder_Rules, Reminder_Rule_Steps, Reminder_Rule_Step_Channels, Notification_Templates, Planned_Notifications, Notification_Logs | BR-031, BR-033 to BR-041; FR-NTF |
| Escalation | Escalation_Logs | BR-024 to BR-026; FR-ESC |
| Audit and events | Audit_Logs, Domain_Event_Outbox, System_Settings | BR-032; FR-AUD; NFR-AUD |

---

## Appendix C: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The relationships match `database_design.md` (Appendix A shows no difference).
- [ ] No relationship has been invented. Logical links without foreign keys are marked as logical.
- [ ] Each pending relationship (PD-11, PD-17, PD-20, PD-42, PD-46 and others in 12.2) has an owner and a plan.
- [ ] Assumptions A-109 to A-114 are confirmed, changed, or removed.
- [ ] New pending decisions PD-79 and PD-80 have an owner and a plan.
- [ ] The document contains no SQL script and no source code.
- [ ] Microsoft SQL Server is CONFIRMED, and the backend is ASP.NET Core Web API using C# (CONFIRMED).

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `database_design.md` | Stage 3 | Draft v0.1 (approval pending) |
| `database_relationships.md` (this document) | Stage 3 | Draft v0.1 for review |
| `database_schema.sql` | Stage 3 | Not started. Written only after the design and relationships are approved. |
| `er_diagram.mmd` | Stage 3 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.


## 13. Baseline Table Alignment

The PDF §9.1 baseline contains 12 tables: `Employees`, `Towers`, `Roles`, `Innovations`, `Innovation_Assignments`, `Innovation_Updates`, `Approval_History`, `Reminder_Rules`, `Notification_Logs`, `Escalation_Logs`, `Attachments`, and `Audit_Logs`. The detailed design may include justified additional tables, but each additional table and relationship must be marked **PROPOSED** or **PENDING** until its supporting requirement and process are approved. This document must stay exactly aligned with the current `database_design.md` catalogue.
