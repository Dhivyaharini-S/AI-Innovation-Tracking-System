# Database Design

## 1. Purpose and design principles
Design a normalized SQL Server relational database for identity, towers, innovation lifecycle, assignments, progress, approvals, deadline extensions, reminders, notifications, escalation, attachments and audit history. The PDF's proposed table list is a starting point, not a final schema.

## 2. Candidate entities
| Entity/table (logical name) | Purpose | Notes |
|---|---|---|
| Users / Employees | ASP.NET Core Identity user plus employee profile | Map `IdentityUser<Guid>` explicitly to `dbo.Users`; store password hashes only |
| Roles | Six approved roles | Guid-key Identity roles; map `IdentityRole<Guid>` explicitly |
| UserRoles | User-to-role many-to-many | Custom Identity join entity; supports BQ-35 |
| Towers | Seven technology towers | Primary and secondary membership |
| EmployeeTowers | Employee-to-tower membership | Store membership type (primary/secondary) |
| Innovations | Submission and current lifecycle state | Eight required fields and submitter reference |
| Assignments | Current and historical assignment | Employee OR team exclusive |
| Teams | Team records | Team membership model remains to be defined |
| TeamMembers | Team membership | Design details open |
| ProgressUpdates | Manual progress history | Actor and timestamp |
| ApprovalHistory | Review, rejection, override and workflow decisions | Preserve reasons and decision actor |
| CompletionSubmissions | Completion summary and PM review cycle | Mandatory summary; PM approval or rework with reason |
| ExtensionRequests | Deadline extension request/decision | Project Manager decision |
| ReminderRules | Configurable common reminder schedule | Global schedule across towers/priorities |
| NotificationLogs | Channel attempts and outcomes | Includes nullable ReminderRuleId FK, retries/fallback/delivery status |
| EscalationLogs | Overdue and delivery-failure escalation | Recipient and event tracking |
| Attachments | Metadata and secure storage reference | Actual storage provider unresolved |
| AuditLogs | Sensitive action history | Generic entity reference; retention distinct from notification history |

## 3. Key relationship expectations
- User ↔ Role: many-to-many.
- Employee ↔ Tower: many-to-many with exactly one primary membership per employee.
- Innovation → submitter: many-to-one user relationship.
- Innovation → assignment history: one-to-many; exactly one active assignment at a time.
- Active assignment: either one employee or one team, not both.
- Team → designated Team Lead: one active designation for a team assignment; Team Lead is an existing user with a responsibility flag/relationship, not a role. The assignment stores the selected Team Lead and references team membership.
- Innovation → progress updates, approval history, completion submissions, extension requests, attachments and audit events: one-to-many.
- Notification schedule → notification attempts: one-to-many.

## 4. Data integrity
Use primary keys, foreign keys, unique constraints, check constraints and transactions. Enforce exclusive assignment and one-primary-tower invariants at the service/database boundary. Add concurrency protection for simultaneous review and assignment actions.

## 5. Security and privacy
Store password hashes through a secure identity framework; never store plaintext passwords. Restrict attachment metadata and file access. Do not store provider secrets in database rows unless encrypted and explicitly designed. Limit personal data in notification logs.

## 6. Indexing candidates
Evaluate indexes for innovation status/tower/submission date/deadline, assignment employee/team, progress history by innovation/time, notification due time/status, and report filter combinations. Final indexes require query-plan testing.

## 7. Authentication and operational configuration\n- `Users`, `Roles`, `UserRoles`, `UserClaims`, `UserLogins`, `UserTokens` and `RoleClaims` provide the Guid-key ASP.NET Core Identity store shape; configure explicit EF Core mappings for custom column names and keys.\n- `RefreshTokens` stores token hashes, expiry and revocation metadata; raw refresh tokens must never be stored.\n- `NotificationRetentionPolicies` stores configurable retention days for notification record categories. Retention jobs must not delete audit history under this policy.\n- `NotificationLogs.ReminderRuleId` links an actual notification attempt to the rule that generated it when applicable.\n\n## 8. Open schema decisions
Final names/types, ASP.NET Core Identity Guid-key mapping and authentication tables, team membership, priority catalogue, status catalogue, attachment storage, audit retention, notification retention expiry behavior, reporting history and all unresolved BQ semantics require approval. Do not treat this logical design as executable SQL.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
