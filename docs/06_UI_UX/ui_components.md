# UI Components and Interaction Standards

## 1. Purpose
Define reusable React and Bootstrap interface components for the role-based application. This is a UI design specification, not an implemented component library.

## 2. Shared application shell
- Sign-in and session-expiry handling.
- Header with application title, current user and sign-out.
- Role-aware navigation generated from server-authorized capabilities.
- Breadcrumbs and page title.
- Responsive content area.
- Global notification/toast area for success and errors.
- Accessible loading, empty, error and confirmation states.

## 3. Reusable components
| Component | Purpose | Validation/accessibility |
|---|---|---|
| DataTable | Sortable/filterable paginated records | Keyboard-accessible controls; server-side scope |
| StatusBadge | Display lifecycle state | Text label, not color alone |
| InnovationForm | Capture eight mandatory fields | Labels, inline validation, optional attachment |
| ReviewPanel | Approve/reject/request modification | Mandatory rejection reason |
| DuplicateWarning | Display possible duplicate candidates | Tower Lead decision remains explicit |
| AssignmentSelector | Select employee OR team | Mutually exclusive target selection |
| TeamLeadSelector | Identify designated Team Lead | Required for team assignment |
| ProgressEditor | Manual progress update | Range and frequency follow approved rules |
| ExtensionRequestForm | Submit deadline extension request | Eligibility and required fields pending |
| CompletionForm | Submit completion summary/evidence | Summary mandatory; attachments optional |
| NotificationHistory | View delivery attempts/outcomes | Apply record-level authorization |
| FilterPanel | Apply report filters | All ten BQ-41 filters; preserve RBAC |
| DashboardCards | Show summary metrics | Use approved BQ-42 formulas |
| AuditHistory | Show authorized audit events | Restricted access |

## 4. Role-oriented screen groups
- Employee: dashboard, submit innovation, own permitted innovations, progress update, completion submission, notification history.
- Tower Lead: tower dashboard, pending reviews, innovation review, permitted assignment actions, team progress.
- Innovation Manager: cross-tower monitoring, override, assignment management, reports, reminder/notification configuration.
- Project Manager: assigned work, extension decisions, completion review, return-for-rework, reports.
- Super Admin: account/role administration and approved system settings.
- Management: consolidated and employee-performance views, read-only.

The PDF proposes Employee, Tower Lead, Admin and Management screens. Innovation Manager and Project Manager screen details are derived from confirmed BQ permissions and must be validated with the project owner.

## 5. Interaction rules
- Do not rely on hidden buttons as authorization; API must enforce access.
- Show clear validation messages and preserve entered data after recoverable errors.
- Confirm destructive or irreversible actions.
- Require reason input before rejection and return-for-rework.
- Prevent choosing both employee and team in the assignment form.
- Show a clear pending-review state after completion submission.
- Provide accessible focus order, visible focus, labels and non-color status cues.

## 6. Responsive behavior
Use Bootstrap responsive grid and components. Exact browser support, breakpoints and accessibility conformance target are open and must be agreed before acceptance testing.

## 7. Open items
Approve wireframes, detailed role-specific navigation, supported browsers, accessibility target, visual theme and exact field catalogues before frontend implementation.
