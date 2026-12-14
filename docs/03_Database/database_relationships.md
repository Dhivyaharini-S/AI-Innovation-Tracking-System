# Database Relationships

## 1. Relationship model
This document describes logical relationships for the proposed SQL Server model. It is not a final ERD or executable schema.

## 2. Identity and organisation
- Users and Roles are many-to-many through UserRoles (required for multiple roles per user).
- Users/Employees and Towers are many-to-many through EmployeeTowers.
- EmployeeTowers must identify membership as Primary or Secondary and enforce exactly one primary tower for each employee.
- Team and TeamMembers represent group assignment membership. An active team assignment stores TeamLeadUserId and uses a composite foreign key to ensure the selected lead is a member of that team. The service must additionally verify that the member is active and IsTeamLead = 1.

## 3. Innovation lifecycle
- One user submits many Innovations; each Innovation has one submitting user.
- One Innovation has many ApprovalHistory records, preserving each review/override/completion decision.
- One Innovation has many ProgressUpdates.
- One Innovation has many CompletionSubmissions; each stores the mandatory completion summary and PM review result. A Rework decision requires a reason.
- One Innovation has many ExtensionRequests.
- One Innovation has many Attachments, with attachment purpose/type distinguishing submission and completion evidence if required.
- One Innovation has assignment history; only one assignment is active at a time.

## 4. Exclusive assignment constraint
An active assignment must reference either an individual employee or a team, but not both. A team assignment must identify one designated Team Lead. Avoid a schema that permits both foreign keys to be populated simultaneously. The exact SQL constraint strategy should be validated against the chosen relational design.

## 5. Notification and audit relationships
- ReminderRules define schedule/configuration; NotificationLogs record each actual attempt and may reference the originating rule through nullable `ReminderRuleId`.
- NotificationLogs may reference Innovation and the relevant assignment/recipient.
- EscalationLogs record escalation event, trigger, recipient and outcome.
- AuditLogs record actor/action/target/time through a generic entity name and identifier; they do not have a direct Innovation foreign key. Do not assume notification-history retention automatically applies to audit logs.

## 6. Cardinality summary
| Parent | Child | Cardinality |
|---|---|---|
| User | UserRoles | 1-to-many |
| Role | UserRoles | 1-to-many |
| Employee | EmployeeTowers | 1-to-many |
| Tower | EmployeeTowers | 1-to-many |
| User | Innovations submitted | 1-to-many |
| Innovation | ApprovalHistory | 1-to-many |
| Innovation | ProgressUpdates | 1-to-many |
| Innovation | CompletionSubmissions | 1-to-many |
| User | CompletionSubmissions (submitter/reviewer) | 1-to-many |
| Innovation | ExtensionRequests | 1-to-many |
| Innovation | Assignments | 1-to-many history; one active |
| Innovation | Attachments | 1-to-many |
| ReminderRule | NotificationLogs | 1-to-many (logical schedule relation; add ReminderRuleId to each log when exact rule-level traceability is required) |
| Innovation | NotificationLogs | 1-to-many |

## 7. Authentication and retention\n- `Users`, `Roles`, `UserRoles`, `UserClaims`, `UserLogins`, `UserTokens` and `RoleClaims` provide the ASP.NET Core Identity Guid-key store shape. Explicit EF Core mappings are required for custom column names and the composite UserRoles key.\n- `RefreshTokens` stores token hashes only and references Users. Rotation, expiry and revocation are enforced by the authentication service.\n- `NotificationRetentionPolicies` controls notification-history categories only; audit-log retention is a separate policy decision.\n\n## 8. Referential integrity and deletion
Prefer deactivation/soft-delete for referenced business entities where audit history must remain. Define retention and deletion rules before production. User deletion, tower deactivation and historical reporting behavior are not yet specified.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
