/*
 AI Innovation Tracking & Automated Follow-up Management System
 SQL Server 2025 baseline schema — DRAFT, intended for an empty project database.

 Source: original project PDF and BQ-01 to BQ-46.
 This DDL creates a proposed relational baseline. Review unresolved business rules and test in a disposable database before applying.
 This script is a one-time baseline for an empty database; do not rerun after partial success.
 No plaintext passwords, refresh tokens, secrets or provider credentials belong in these tables.
*/

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO

/* ASP.NET Core Identity Guid-key store schema. Map IdentityUser<Guid>, IdentityRole<Guid>,
   IdentityUserRole<Guid> and the standard claim/login/token entities to these tables.
   Custom property names (UserId, RoleId, RoleName) require explicit EF Core mappings.
   PasswordHash stores only the Identity password hash; never plaintext passwords. */
CREATE TABLE dbo.Users (
    UserId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Users PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    UserName NVARCHAR(256) NOT NULL,
    NormalizedUserName NVARCHAR(256) NOT NULL,
    Email NVARCHAR(320) NOT NULL,
    NormalizedEmail NVARCHAR(320) NOT NULL,
    EmailConfirmed BIT NOT NULL CONSTRAINT DF_Users_EmailConfirmed DEFAULT (0),
    PasswordHash NVARCHAR(MAX) NULL,
    SecurityStamp NVARCHAR(MAX) NULL,
    ConcurrencyStamp NVARCHAR(MAX) NULL,
    PhoneNumber NVARCHAR(40) NULL,
    PhoneNumberConfirmed BIT NOT NULL CONSTRAINT DF_Users_PhoneConfirmed DEFAULT (0),
    TwoFactorEnabled BIT NOT NULL CONSTRAINT DF_Users_TwoFactorEnabled DEFAULT (0),
    LockoutEnd DATETIMEOFFSET(0) NULL,
    LockoutEnabled BIT NOT NULL CONSTRAINT DF_Users_LockoutEnabled DEFAULT (1),
    AccessFailedCount INT NOT NULL CONSTRAINT DF_Users_AccessFailedCount DEFAULT (0),
    DisplayName NVARCHAR(200) NOT NULL,
    IsActive BIT NOT NULL CONSTRAINT DF_Users_IsActive DEFAULT (1),
    PasswordChangedAtUtc DATETIME2(0) NULL,
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_Users_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    UpdatedAtUtc DATETIME2(0) NULL,
    CONSTRAINT UQ_Users_UserName UNIQUE (UserName),
    CONSTRAINT UQ_Users_NormalizedUserName UNIQUE (NormalizedUserName),
    CONSTRAINT UQ_Users_Email UNIQUE (Email),
    CONSTRAINT CK_Users_AccessFailedCount CHECK (AccessFailedCount >= 0)
);
GO

CREATE TABLE dbo.Roles (
    RoleId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_Roles PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    RoleName NVARCHAR(80) NOT NULL,
    NormalizedRoleName NVARCHAR(80) NOT NULL,
    ConcurrencyStamp NVARCHAR(MAX) NULL,
    CONSTRAINT UQ_Roles_RoleName UNIQUE (RoleName),
    CONSTRAINT UQ_Roles_NormalizedRoleName UNIQUE (NormalizedRoleName),
    CONSTRAINT CK_Roles_ApprovedNames CHECK (RoleName IN
      (N'Super Admin', N'Innovation Manager', N'Tower Lead', N'Employee', N'Project Manager', N'Management'))
);
GO

CREATE TABLE dbo.UserRoles (
    UserId UNIQUEIDENTIFIER NOT NULL,
    RoleId UNIQUEIDENTIFIER NOT NULL,
    AssignedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_UserRoles_AssignedAtUtc DEFAULT (SYSUTCDATETIME()),
    AssignedByUserId UNIQUEIDENTIFIER NULL,
    CONSTRAINT PK_UserRoles PRIMARY KEY (UserId, RoleId),
    CONSTRAINT FK_UserRoles_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT FK_UserRoles_Roles FOREIGN KEY (RoleId) REFERENCES dbo.Roles(RoleId),
    CONSTRAINT FK_UserRoles_AssignedBy FOREIGN KEY (AssignedByUserId) REFERENCES dbo.Users(UserId)
);
GO

CREATE TABLE dbo.UserClaims (
    Id INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_UserClaims PRIMARY KEY,
    UserId UNIQUEIDENTIFIER NOT NULL,
    ClaimType NVARCHAR(MAX) NULL,
    ClaimValue NVARCHAR(MAX) NULL,
    CONSTRAINT FK_UserClaims_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE
);
GO
CREATE INDEX IX_UserClaims_UserId ON dbo.UserClaims(UserId);
GO

CREATE TABLE dbo.UserLogins (
    LoginProvider NVARCHAR(128) NOT NULL,
    ProviderKey NVARCHAR(128) NOT NULL,
    ProviderDisplayName NVARCHAR(MAX) NULL,
    UserId UNIQUEIDENTIFIER NOT NULL,
    CONSTRAINT PK_UserLogins PRIMARY KEY (LoginProvider, ProviderKey),
    CONSTRAINT FK_UserLogins_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE
);
GO
CREATE INDEX IX_UserLogins_UserId ON dbo.UserLogins(UserId);
GO

CREATE TABLE dbo.UserTokens (
    UserId UNIQUEIDENTIFIER NOT NULL,
    LoginProvider NVARCHAR(128) NOT NULL,
    Name NVARCHAR(128) NOT NULL,
    Value NVARCHAR(MAX) NULL,
    CONSTRAINT PK_UserTokens PRIMARY KEY (UserId, LoginProvider, Name),
    CONSTRAINT FK_UserTokens_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId) ON DELETE CASCADE
);
GO

CREATE TABLE dbo.RoleClaims (
    Id INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_RoleClaims PRIMARY KEY,
    RoleId UNIQUEIDENTIFIER NOT NULL,
    ClaimType NVARCHAR(MAX) NULL,
    ClaimValue NVARCHAR(MAX) NULL,
    CONSTRAINT FK_RoleClaims_Roles FOREIGN KEY (RoleId) REFERENCES dbo.Roles(RoleId) ON DELETE CASCADE
);
GO
CREATE INDEX IX_RoleClaims_RoleId ON dbo.RoleClaims(RoleId);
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
    CONSTRAINT FK_Innovations_Submitter FOREIGN KEY (SubmittedByUserId) REFERENCES dbo.Users(UserId)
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
    CONSTRAINT CK_ExtensionRequests_Decision CHECK (Decision IN (N'Pending', N'Approved', N'Rejected')),
    CONSTRAINT CK_ExtensionRequests_DecisionFields CHECK (
      (Decision = N'Pending' AND DecidedByUserId IS NULL AND DecidedAtUtc IS NULL) OR
      (Decision IN (N'Approved', N'Rejected') AND DecidedByUserId IS NOT NULL AND DecidedAtUtc IS NOT NULL))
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
    CONSTRAINT UQ_ReminderRules_RuleName UNIQUE (RuleName),
    CONSTRAINT CK_ReminderRules_ChannelByType CHECK (
      (RuleType = N'Reminder' AND Channel IS NOT NULL AND Channel IN (N'WhatsApp', N'Email', N'Phone')) OR
      (RuleType = N'ManagerAlert' AND Channel = N'ManagerAlert') OR
      (RuleType = N'OverdueEscalation' AND Channel IS NULL))
);
GO

CREATE TABLE dbo.NotificationLogs (
    NotificationLogId BIGINT IDENTITY(1,1) NOT NULL CONSTRAINT PK_NotificationLogs PRIMARY KEY,
    InnovationId UNIQUEIDENTIFIER NULL,
    AssignmentId UNIQUEIDENTIFIER NULL,
    ReminderRuleId INT NULL,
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
    CONSTRAINT FK_NotificationLogs_ReminderRules FOREIGN KEY (ReminderRuleId) REFERENCES dbo.ReminderRules(ReminderRuleId),
    CONSTRAINT FK_NotificationLogs_Recipients FOREIGN KEY (RecipientUserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT CK_NotificationLogs_Channel CHECK (Channel IN (N'WhatsApp', N'Email', N'Phone', N'ManagerAlert')),
    CONSTRAINT CK_NotificationLogs_Attempt CHECK (AttemptNumber >= 1)
);
GO
CREATE UNIQUE INDEX UX_NotificationLogs_EventAttempt
ON dbo.NotificationLogs(EventKey, AttemptNumber);
GO

CREATE TABLE dbo.RefreshTokens (
    RefreshTokenId UNIQUEIDENTIFIER NOT NULL CONSTRAINT PK_RefreshTokens PRIMARY KEY DEFAULT NEWSEQUENTIALID(),
    UserId UNIQUEIDENTIFIER NOT NULL,
    TokenHash NVARCHAR(500) NOT NULL,
    ExpiresAtUtc DATETIME2(0) NOT NULL,
    CreatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_RefreshTokens_CreatedAtUtc DEFAULT (SYSUTCDATETIME()),
    RevokedAtUtc DATETIME2(0) NULL,
    ReplacedByTokenHash NVARCHAR(500) NULL,
    CreatedByIp NVARCHAR(64) NULL,
    RevokedByIp NVARCHAR(64) NULL,
    CONSTRAINT FK_RefreshTokens_Users FOREIGN KEY (UserId) REFERENCES dbo.Users(UserId),
    CONSTRAINT UQ_RefreshTokens_TokenHash UNIQUE (TokenHash),
    CONSTRAINT CK_RefreshTokens_Expiry CHECK (ExpiresAtUtc > CreatedAtUtc)
);
GO
CREATE INDEX IX_RefreshTokens_UserExpiry
ON dbo.RefreshTokens(UserId, ExpiresAtUtc);
GO

CREATE TABLE dbo.NotificationRetentionPolicies (
    RetentionPolicyId INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_NotificationRetentionPolicies PRIMARY KEY,
    RecordCategory NVARCHAR(40) NOT NULL,
    RetentionDays INT NOT NULL,
    IsEnabled BIT NOT NULL CONSTRAINT DF_NotificationRetentionPolicies_IsEnabled DEFAULT (1),
    UpdatedByUserId UNIQUEIDENTIFIER NULL,
    UpdatedAtUtc DATETIME2(0) NOT NULL CONSTRAINT DF_NotificationRetentionPolicies_UpdatedAtUtc DEFAULT (SYSUTCDATETIME()),
    CONSTRAINT UQ_NotificationRetentionPolicies_Category UNIQUE (RecordCategory),
    CONSTRAINT CK_NotificationRetentionPolicies_Days CHECK (RetentionDays > 0),
    CONSTRAINT FK_NotificationRetentionPolicies_UpdatedBy FOREIGN KEY (UpdatedByUserId) REFERENCES dbo.Users(UserId)
);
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
   These are initial defaults; the reminder schedule remains configurable.
   Identity roles use Guid keys; EF Core Identity must be explicitly mapped to these tables. */
INSERT INTO dbo.Roles (RoleName, NormalizedRoleName, ConcurrencyStamp)
SELECT v.RoleName, UPPER(v.RoleName), CONVERT(NVARCHAR(36), NEWID())
FROM (VALUES
 (N'Super Admin'), (N'Innovation Manager'), (N'Tower Lead'),
 (N'Employee'), (N'Project Manager'), (N'Management')
) AS v(RoleName)
WHERE NOT EXISTS (SELECT 1 FROM dbo.Roles r WHERE r.NormalizedRoleName = UPPER(v.RoleName));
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
CREATE UNIQUE INDEX UX_CompletionSubmissions_OnePendingPerInnovation
ON dbo.CompletionSubmissions(InnovationId)
WHERE ReviewStatus = N'Pending';
GO
CREATE UNIQUE INDEX UX_ExtensionRequests_OnePendingPerInnovation
ON dbo.ExtensionRequests(InnovationId)
WHERE Decision = N'Pending';
GO
CREATE INDEX IX_NotificationLogs_InnovationCreated
ON dbo.NotificationLogs(InnovationId, CreatedAtUtc DESC);
GO
CREATE INDEX IX_NotificationLogs_RuleCreated
ON dbo.NotificationLogs(ReminderRuleId, CreatedAtUtc DESC)
WHERE ReminderRuleId IS NOT NULL;
GO

/*
 Review/implementation notes:
 1. Map ASP.NET Core Identity explicitly: IdentityUser<Guid> to dbo.Users, IdentityRole<Guid> to dbo.Roles,
    IdentityUserRole<Guid> to dbo.UserRoles, IdentityUserClaim<Guid> to dbo.UserClaims,
    IdentityUserLogin<Guid> to dbo.UserLogins, IdentityUserToken<Guid> to dbo.UserTokens,
    and IdentityRoleClaim<Guid> to dbo.RoleClaims. Configure explicit column/property mappings
    for custom key and role-name columns, and configure the UserRoles composite key.
 2. Configure Identity password hashing, lockout, password-expiration policy and refresh-token rotation.
    RefreshTokens stores only token hashes; enforce revocation and rotation in the API.
 3. Seed exactly the six approved roles and seven PDF tower names using reviewed EF Core migrations.
 4. Enforce at least one primary tower for each active employee transactionally in the service layer.
 5. Before activating a team assignment, transactionally verify the selected Team Lead is an active
    member and has IsTeamLead = 1. The filtered index prevents multiple active leads but does not
    enforce the existence of a lead.
 6. Restrict completion/extension decisions to Project Managers and enforce all role/tower scopes in APIs.
 7. Configure retention jobs for NotificationRetentionPolicies; do not apply these policies to AuditLogs.
 8. Finalize status/category/impact/effort catalogues, notification retry settings, time zone,
    calendar/holiday rules, provider callbacks and unresolved BQ semantics.
 9. Run this baseline only once in a new empty database. For repeatable deployment, generate and test
    EF Core migrations from the reviewed model. This script has not yet been executed on SQL Server.
*/
