/*
 AI Innovation Tracking & Automated Follow-up Management System
 SQL Server logical baseline schema — DRAFT, NOT PRODUCTION-APPROVED.

 Source: original project PDF and BQ-01 to BQ-46.
 This DDL creates a proposed relational baseline. Review names, types, indexes,
 retention, identity integration and migration strategy before applying.
 No passwords, secrets or provider credentials belong in these tables.
*/

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

/* dbo.Users is the domain user/profile table. Before authentication implementation,
   configure ASP.NET Core Identity with a Guid key and an explicit mapping strategy;
   do not assume this table alone provides password hashing, lockout or refresh-token storage. */
CREATE TABLE dbo.Users (
    UserId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Users PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    UserName NVARCHAR(256) NOT NULL,
    Email NVARCHAR(320) NOT NULL,
    DisplayName NVARCHAR(200) NOT NULL,
    PhoneNumber NVARCHAR(40) NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT (1),
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_Users_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    UpdatedAtUtc DATETIME2(0) NULL,
    CONSTRAINT UQ_Users_UserName UNIQUE (UserName),
    CONSTRAINT UQ_Users_Email UNIQUE (Email)
);
GO

CREATE TABLE dbo.Roles (
    RoleId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Roles PRIMARY KEY,
    RoleName NVARCHAR(80) NOT NULL,
    CONSTRAINT UQ_Roles_RoleName UNIQUE (RoleName),
    CONSTRAINT CK_Roles_ApprovedNames CHECK (RoleName IN
      (N'Super Admin', N'Innovation Manager', N'Tower Lead', N'Employee', N'Project Manager', N'Management'))
);
GO

CREATE TABLE dbo.UserRoles (
    UserId UNIQUEIDENTIFIER NOT NULL,
    RoleId INT NOT NULL,
    AssignedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_UserRoles_AssignedAtUtc DEFAULT (SYSUTCDATETIME()),
    AssignedByUserId UNIQUEIDENTIFIER NULL,
    CONSTRAINT PK_UserRoles PRIMARY KEY (UserId, RoleId),
    CONSTRAINT FK_UserRoles_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_UserRoles_Roles FOREIGN KEY (RoleId) REFERENCES dbo.Roles(RoleId),
    CONSTRAINT FK_UserRoles_AssignedBy FOREIGN KEY (AssignedByUserId) REFERENCES dbo.Users(UserId)
);
GO

CREATE TABLE dbo.Towers (
    TowerId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_Towers PRIMARY KEY,
    TowerName NVARCHAR(120) NOT NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Towers_IsActive DEFAULT (1),
    CONSTRAINT UQ_Towers_TowerName UNIQUE (TowerName)
);
GO

CREATE TABLE dbo.EmployeeTowers (
    UserId UNIQUEIDENTIFIER NOT NULL,
    TowerId INT NOT NULL,
    MembershipType NVARCHAR(10) NOT NULL,
    AssignedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_EmployeeTowers_AssignedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT PK_EmployeeTowers PRIMARY KEY (UserId, TowerId),
    CONSTRAINT FK_EmployeeTowers_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_EmployeeTowers_Towers FOREIGN KEY (TowerId) REFERENCES dbo.Towers(TowerId),
    CONSTRAINT CK_EmployeeTowers_MembershipType CHECK (MembershipType IN (N'Primary', N'Secondary'))
);
GO
CREATE UNIQUE INDEX UX_EmployeeTowers_OnePrimary
ON dbo.EmployeeTowers(UserId) WHERE MembershipType = N'Primary';
GO
-- The filtered unique index enforces at most one primary tower. Application/service
-- validation in the same transaction must enforce at least one primary tower for each
-- active employee. SQL Server has no simple row-level CHECK for this cross-row rule.

CREATE TABLE dbo.Teams (
    TeamId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Teams PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    TeamName NVARCHAR(160) NOT NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Teams_IsActive DEFAULT (1),
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_Teams_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT UQ_Teams_TeamName UNIQUE (TeamName)
);
GO

CREATE TABLE dbo.TeamMembers (
    TeamId UNIQUEIDENTIFIER NOT NULL,
    UserId UNIQUEIDENTIFIER NOT NULL,
    IsTeamLead BIT NOT NULL CONSTRAINT DF_TeamMembers_IsTeamLead DEFAULT (0),
    IsActive BIT NOT NULL CONSTRAINT DF_TeamMembers_IsActive DEFAULT (1),
    JoinedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_TeamMembers_JoinedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT PK_TeamMembers PRIMARY KEY (TeamId, UserId),
    CONSTRAINT FK_TeamMembers_Teams FOREIGN KEY (TeamId) REFERENCES dbo.Teams(TeamId),
    CONSTRAINT FK_TeamMembers_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId)
);
GO
CREATE UNIQUE INDEX UX_TeamMembers_OneActiveLead
ON dbo.TeamMembers(TeamId) WHERE IsTeamLead = 1 AND IsActive = 1;
GO
-- Exactly one active Team Lead is validated by the assignment service before a
-- team assignment is activated; the filtered index prevents two active leads.

CREATE TABLE dbo.Innovations (
    InnovationId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Innovations PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    InnovationNumber NVARCHAR(40) NULL,
    Title NVARCHAR(250) NOT NULL,
    ProblemStatement NVARCHAR(MAX) NOT NULL,
    ProposedSolution NVARCHAR(MAX) NOT NULL,
    ExpectedBenefits NVARCHAR(MAX) NOT NULL,
    TechnologyTowerId INT NOT NULL,
    InnovationCategory NVARCHAR(120) NOT NULL,
    BusinessImpact NVARCHAR(120) NOT NULL,
    EstimatedEffort NVARCHAR(120) NOT NULL,
    SubmittedByUserId UNIQUEIDENTIFIER NOT NULL,
    SubmittedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_Innovations_SubmittedAtUtc DEFAULT (SYSUTCDATETIME()),
    CurrentStatus NVARCHAR(60) NOT NULL,
    Priority NVARCHAR(40) NULL,
    TargetCompletionDate DATE NULL,
    RowVersion ROWVERSION NOT NULL,
    CONSTRAINT FK_Innovations_Towers FOREIGN KEY (TechnologyTowerId) REFERENCES dbo.Towers(TowerId),
    CONSTRAINT FK_Innovations_Submitter FOREIGN KEY (SubmittedByUserId) REFERENCES dbo.Users(UserId),
);
GO
CREATE UNIQUE INDEX UX_Innovations_InnovationNumber_NotNull
ON dbo.Innovations(InnovationNumber) WHERE InnovationNumber IS NOT NULL;
GO

CREATE TABLE dbo.Assignments (
    AssignmentId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Assignments PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    EmployeeUserId UNIQUEIDENTIFIER NULL,
    TeamId UNIQUEIDENTIFIER NULL,
    TeamLeadUserId UNIQUEIDENTIFIER NULL,
    AssignedByUserId UNIQUEIDENTIFIER NOT NULL,
    AssignedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_Assignments_AssignedAtUtc DEFAULT (SYSUTCDATETIME()),
    EndedAtUtc DATETIME2(0) NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Assignments_IsActive DEFAULT (1),
    CONSTRAINT FK_Assignments_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_Assignments_Employee FOREIGN KEY (EmployeeUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_Assignments_Team FOREIGN KEY (TeamId) REFERENCES dbo.Teams(TeamId),
    CONSTRAINT FK_Assignments_TeamLeadMember FOREIGN KEY (TeamId, TeamLeadUserId) REFERENCES dbo.TeamMembers(TeamId, UserId),
    CONSTRAINT FK_Assignments_AssignedBy FOREIGN KEY (AssignedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_Assignments_ExactlyOneTarget CHECK (
      (EmployeeUserId IS NOT NULL AND TeamId IS NULL) OR
      (EmployeeUserId IS NULL AND TeamId IS NOT NULL)),
    CONSTRAINT CK_Assignments_TeamLeadTarget CHECK (
      (TeamId IS NOT NULL AND TeamLeadUserId IS NOT NULL) OR
      (TeamId IS NULL AND TeamLeadUserId IS NULL)),
    CONSTRAINT CK_Assignments_ActiveEndDate CHECK (
      (IsActive = 1 AND EndedAtUtc IS NULL) OR (IsActive = 0 AND EndedAtUtc IS NOT NULL))
);
GO
CREATE UNIQUE INDEX UX_Assignments_OneActivePerInnovation
ON dbo.Assignments(InnovationId) WHERE IsActive = 1;
GO

CREATE TABLE dbo.ProgressUpdates (
    ProgressUpdateId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_ProgressUpdates PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    UpdatedByUserId UNIQUEIDENTIFIER NOT NULL,
    ProgressPercent TINYINT NOT NULL,
    UpdateText NVARCHAR(2000) NULL,
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_ProgressUpdates_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT FK_ProgressUpdates_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_ProgressUpdates_Users FOREIGN KEY (UpdatedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_ProgressUpdates_Percent CHECK (ProgressPercent BETWEEN 0 AND 100)
);
GO
-- BQ-20 confirms manual entry but the 0..100 validation is a suggested data-integrity
-- guard from the decision record, not a separate configurable business threshold.

CREATE TABLE dbo.ApprovalHistory (
    ApprovalHistoryId BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_ApprovalHistory PRIMARY KEY,
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    ActorUserId UNIQUEIDENTIFIER NOT NULL,
    DecisionType NVARCHAR(60) NOT NULL,
    DecisionReason NVARCHAR(2000) NULL,
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_ApprovalHistory_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT FK_ApprovalHistory_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_ApprovalHistory_Actor FOREIGN KEY (ActorUserId) REFERENCES dbo.Users(UserId)
);
GO

CREATE TABLE dbo.CompletionSubmissions (
    CompletionSubmissionId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_CompletionSubmissions PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    SubmittedByUserId UNIQUEIDENTIFIER NOT NULL,
    CompletionSummary NVARCHAR(MAX) NOT NULL,
    SubmittedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_CompletionSubmissions_SubmittedAtUtc DEFAULT (SYSUTCDATETIME()),
    ReviewStatus NVARCHAR(20) NOT NULL CONSTRAINT DF_CompletionSubmissions_ReviewStatus DEFAULT (N'Pending'),
    ReviewedByUserId UNIQUEIDENTIFIER NULL,
    ReviewReason NVARCHAR(2000) NULL,
    ReviewedAtUtc DATETIME2(0) NULL,
    CONSTRAINT FK_CompletionSubmissions_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_CompletionSubmissions_Submitter FOREIGN KEY (SubmittedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_CompletionSubmissions_Reviewer FOREIGN KEY (ReviewedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_CompletionSubmissions_ReviewStatus CHECK (ReviewStatus IN (N'Pending', N'Approved', N'Rework')),
    CONSTRAINT CK_CompletionSubmissions_ReviewFields CHECK (
      (ReviewStatus = N'Pending' AND ReviewedByUserId IS NULL AND ReviewedAtUtc IS NULL) OR
      (ReviewStatus IN (N'Approved', N'Rework') AND ReviewedByUserId IS NOT NULL AND ReviewedAtUtc IS NOT NULL)),
    CONSTRAINT CK_CompletionSubmissions_ReworkReason CHECK (
      ReviewStatus <> N'Rework' OR NULLIF(LTRIM(RTRIM(ReviewReason)), N'') IS NOT NULL)
);
GO
CREATE INDEX IX_CompletionSubmissions_InnovationSubmitted
ON dbo.CompletionSubmissions(InnovationId, SubmittedAtUtc DESC);
GO

CREATE TABLE dbo.ExtensionRequests (
    ExtensionRequestId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_ExtensionRequests PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    RequestedByUserId UNIQUEIDENTIFIER NOT NULL,
    RequestedTargetDate DATE NOT NULL,
    RequestReason NVARCHAR(2000) NULL,
    RequestedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_ExtensionRequests_RequestedAtUtc DEFAULT (SYSUTCDATETIME()),
    Decision NVARCHAR(20) NOT NULL CONSTRAINT DF_ExtensionRequests_Decision DEFAULT (N'Pending'),
    DecidedByUserId UNIQUEIDENTIFIER NULL,
    DecisionReason NVARCHAR(2000) NULL,
    DecidedAtUtc DATETIME2(0) NULL,
    CONSTRAINT FK_ExtensionRequests_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_ExtensionRequests_Requester FOREIGN KEY (RequestedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_ExtensionRequests_Decider FOREIGN KEY (DecidedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_ExtensionRequests_Decision CHECK (Decision IN (N'Pending', N'Approved', N'Rejected'))
);
GO

CREATE TABLE dbo.ReminderRules (
    ReminderRuleId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_ReminderRules PRIMARY KEY,
    RuleName NVARCHAR(120) NOT NULL,
    DayOffset INT NOT NULL,
    RuleType NVARCHAR(30) NOT NULL,
    Channel NVARCHAR(20) NULL,
    IsEnabled BIT NOT NULL CONSTRAINT DF_ReminderRules_IsEnabled DEFAULT (1),
    SortOrder INT NOT NULL,
    CONSTRAINT CK_ReminderRules_DayOffset CHECK (DayOffset >= 0),
    CONSTRAINT CK_ReminderRules_Type CHECK (RuleType IN (N'Reminder', N'ManagerAlert', N'OverdueEscalation')),
    CONSTRAINT CK_ReminderRules_Channel CHECK (Channel IS NULL OR Channel IN (N'WhatsApp', N'Email', N'Phone', N'ManagerAlert')),
    CONSTRAINT CK_ReminderRules_ChannelByType CHECK (
      (RuleType = N'Reminder' AND Channel IN (N'WhatsApp', N'Email', N'Phone')) OR
      (RuleType = N'ManagerAlert' AND Channel = N'ManagerAlert') OR
      (RuleType = N'OverdueEscalation' AND Channel IS NULL))
);
GO

CREATE TABLE dbo.NotificationLogs (
    NotificationLogId BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_NotificationLogs PRIMARY KEY,
    InnovationId UNIQUEIDENTIFIER NULL,
    AssignmentId UNIQUEIDENTIFIER NULL,
    RecipientUserId UNIQUEIDENTIFIER NULL,
    Channel NVARCHAR(20) NOT NULL,
    EventKey NVARCHAR(200) NOT NULL,
    AttemptNumber INT NOT NULL,
    DeliveryStatus NVARCHAR(30) NOT NULL,
    ProviderMessageId NVARCHAR(200) NULL,
    FailureCode NVARCHAR(100) NULL,
    FailureDetail NVARCHAR(1000) NULL,
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_NotificationLogs_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT FK_NotificationLogs_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_NotificationLogs_Assignments FOREIGN KEY (AssignmentId) REFERENCES dbo.Assignments(AssignmentId),
    CONSTRAINT FK_NotificationLogs_Recipients FOREIGN KEY (RecipientUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_NotificationLogs_Channel CHECK (Channel IN (N'WhatsApp', N'Email', N'Phone', N'ManagerAlert')),
    CONSTRAINT CK_NotificationLogs_Attempt CHECK (AttemptNumber >= 1)
);
GO
CREATE UNIQUE INDEX UX_NotificationLogs_EventAttempt
ON dbo.NotificationLogs(EventKey, AttemptNumber);
GO

CREATE TABLE dbo.EscalationLogs (
    EscalationLogId BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_EscalationLogs PRIMARY KEY,
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    EventType NVARCHAR(60) NOT NULL,
    RecipientUserId UNIQUEIDENTIFIER NULL,
    TriggeredAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_EscalationLogs_TriggeredAtUtc DEFAULT (SYSUTCDATETIME()),
    Outcome NVARCHAR(1000) NULL,
    CONSTRAINT FK_EscalationLogs_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_EscalationLogs_Recipient FOREIGN KEY (RecipientUserId) REFERENCES dbo.Users(UserId)
);
GO

CREATE TABLE dbo.Attachments (
    AttachmentId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Attachments PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    InnovationId UNIQUEIDENTIFIER NOT NULL,
    UploadedByUserId UNIQUEIDENTIFIER NOT NULL,
    Purpose NVARCHAR(30) NOT NULL,
    OriginalFileName NVARCHAR(260) NOT NULL,
    StorageKey NVARCHAR(500) NOT NULL,
    ContentType NVARCHAR(150) NULL,
    SizeBytes BIGINT NOT NULL,
    UploadedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_Attachments_UploadedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT FK_Attachments_Innovations FOREIGN KEY (InnovationId) REFERENCES dbo.Innovations(InnovationId),
    CONSTRAINT FK_Attachments_Users FOREIGN KEY (UploadedByUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_Attachments_Purpose CHECK (Purpose IN (N'Submission', N'Completion')),
    CONSTRAINT CK_Attachments_Size CHECK (SizeBytes >= 0)
);
GO

CREATE TABLE dbo.AuditLogs (
    AuditLogId BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_AuditLogs PRIMARY KEY,
    ActorUserId UNIQUEIDENTIFIER NULL,
    ActionName NVARCHAR(120) NOT NULL,
    EntityName NVARCHAR(120) NOT NULL,
    EntityId NVARCHAR(100) NOT NULL,
    OccurredAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_AuditLogs_OccurredAtUtc DEFAULT (SYSUTCDATETIME()),
    CorrelationId NVARCHAR(100) NULL,
    Details NVARCHAR(2000) NULL,
    CONSTRAINT FK_AuditLogs_Actor FOREIGN KEY (ActorUserId) REFERENCES dbo.Users(UserId)
);
GO

 
/* Idempotent baseline reference data from the PDF and BQ-24.
   These are initial defaults; the reminder schedule remains configurable. */
INSERT INTO dbo.Roles (RoleName)
SELECT v.RoleName
FROM (VALUES
 (N'Super Admin'), (N'Innovation Manager'), (N'Tower Lead'),
 (N'Employee'), (N'Project Manager'), (N'Management')
) AS v(RoleName)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Roles r WHERE r.RoleName = v.RoleName);
GO

INSERT INTO dbo.Towers (TowerName)
SELECT v.TowerName
FROM (VALUES
 (N'Application Development'), (N'Quality Assurance'), (N'DevOps'),
 (N'Data Engineering'), (N'Infrastructure Management'),
 (N'Cyber Security'), (N'AI and Automation')
) AS v(TowerName)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Towers t WHERE t.TowerName = v.TowerName);
GO

INSERT INTO dbo.ReminderRules (RuleName, DayOffset, RuleType, Channel, SortOrder)
SELECT v.RuleName, v.DayOffset, v.RuleType, v.Channel, v.SortOrder
FROM (VALUES
 (N'Day 1 assignment confirmation', 1, N'Reminder', N'WhatsApp', 1),
 (N'Day 3 progress reminder', 3, N'Reminder', N'WhatsApp', 2),
 (N'Day 5 follow-up reminder', 5, N'Reminder', N'Email', 3),
 (N'Day 8 progress update request', 8, N'Reminder', N'WhatsApp', 4),
 (N'Day 10 formal reminder', 10, N'Reminder', N'Email', 5),
 (N'Day 12 personal follow-up', 12, N'Reminder', N'Phone', 6),
 (N'Day 14 final reminder WhatsApp', 14, N'Reminder', N'WhatsApp', 7),
 (N'Day 14 final reminder Email', 14, N'Reminder', N'Email', 8),
 (N'Day 15 manager deadline alert', 15, N'ManagerAlert', N'ManagerAlert', 9),
 (N'Day 16 overdue escalation', 16, N'OverdueEscalation', NULL, 10)
) AS v(RuleName, DayOffset, RuleType, Channel, SortOrder)
WHERE NOT EXISTS (SELECT 1 FROM dbo.ReminderRules r WHERE r.RuleName = v.RuleName);
GO
CREATE INDEX IX_Innovations_TowerStatusDeadline
ON dbo.Innovations(TechnologyTowerId, CurrentStatus, TargetCompletionDate);
GO
CREATE INDEX IX_Assignments_EmployeeActive
ON dbo.Assignments(EmployeeUserId, IsActive) WHERE EmployeeUserId IS NOT NULL;
GO
CREATE INDEX IX_Assignments_TeamActive
ON dbo.Assignments(TeamId, IsActive) WHERE TeamId IS NOT NULL;
GO
CREATE INDEX IX_ProgressUpdates_InnovationCreated
ON dbo.ProgressUpdates(InnovationId, CreatedAtUtc DESC);
GO
CREATE INDEX IX_NotificationLogs_InnovationCreated
ON dbo.NotificationLogs(InnovationId, CreatedAtUtc DESC);
GO

/*
 Review/implementation notes:
 1. Add the approved ASP.NET Core Identity tables or map Users to IdentityUser.
 2. Seed exactly the six approved roles and seven PDF tower names using reviewed migrations.
 3. Configure ASP.NET Core Identity with a reviewed Guid-key user mapping; dbo.Users is currently a domain profile table, not a complete Identity store.
 4. Add a transactionally enforced "at least one primary tower" rule for every active employee.
 5. Enforce one active Team Lead before activating a team assignment.
 6. Finalize status/category/impact/effort catalogues, retention jobs, audit policy,
    notification schedule configuration and provider callback persistence.
 7. Do not apply to production until reviewed and converted into EF Core migrations.
*/
