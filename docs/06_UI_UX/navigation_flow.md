# UI Navigation Flow

## 1. Navigation principles
Navigation is role-aware and based on the user's effective permissions and record scope. Multiple roles may be active for one user; how role context is selected and permissions are combined must be confirmed. Hiding a menu item does not replace API authorization.

## 2. Proposed navigation map
```text
Sign In
└── Application Shell
    ├── Dashboard (role/scope-aware)
    ├── Innovations
    │   ├── My Submissions
    │   ├── Submit Innovation
    │   ├── Review Queue (Tower Lead)
    │   ├── Cross-Tower Monitoring (Innovation Manager)
    │   ├── Assigned Innovations (Project Manager)
    │   └── Innovation Details
    ├── Assignments / Progress
    ├── Deadline Extensions (Project Manager decisions)
    ├── Completion Review (Project Manager)
    ├── Reports
    ├── Notifications / History (permission-controlled)
    ├── Reminder Configuration (approved configuration roles)
    └── User / Role Administration (Super Admin only)
```

## 3. Main user flows
### Employee
Dashboard → Submit Innovation → Submission Details → respond to modification/rejection → assigned work → progress updates → submit completion.

### Tower Lead
Dashboard → Tower Review Queue → Review Details → duplicate decision / approve / reject / request modification / withdrawal decision.

### Innovation Manager
Cross-Tower Dashboard → Innovation Details → override decision / change assignment / monitor progress / configure reminders / reports.

### Project Manager
Assigned Work → Extension Requests → decide request; Completion Queue → review evidence → return for rework or approve completion.

### Super Admin
Administration → User List → User Details → assign one or more of six approved roles.

### Management
Management Dashboard → Filters → Reports → Employee/Innovation detail (read-only).

## 4. Navigation guard conditions
- Unauthenticated users are redirected to sign-in.
- Authenticated users see only permitted destinations.
- Deep links must be checked by API and UI route guards.
- Management routes are read-only.
- Project Manager must not see assignment-change controls.
- Innovation Manager must not see account/role administration controls.
- Super Admin role administration must not create additional role types.

## 5. Open navigation decisions
Confirm role switching for multi-role users, default landing page, dashboard cards per role, report export navigation and exact permission scope for notification history.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
