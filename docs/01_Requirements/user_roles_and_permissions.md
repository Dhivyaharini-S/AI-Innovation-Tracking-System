# User Roles and Permissions

## 1. Approved roles
Only six system roles are approved: Super Admin, Innovation Manager, Tower Lead, Employee, Project Manager and Management. A user can hold multiple roles simultaneously (BQ-35). Team Lead is a team assignment designation, not a seventh role (BQ-13).

## 2. Permission matrix
| Capability | Super Admin | Innovation Manager | Tower Lead | Employee | Project Manager | Management |
|---|---|---|---|---|---|---|
| Create/manage accounts and assign roles | Yes (BQ-39) | No | No | No | No | No |
| Submit own innovation | Not specified by role alone | Not specified | Not specified | Yes | Not specified | Not specified |
| Initial review in own tower | No | Override authority | Yes | No | No | No |
| Override Tower Lead decision | No | Yes | No | No | No | No |
| Change assignment | Not automatically implied | Yes | Yes | No | No | No |
| Monitor across towers | Admin scope; details to define | Yes | Own tower scope | Permitted own records | Assigned innovations | Read-only reporting scope |
| Approve/reject deadline extension | Not specified | Not specified | No | Request only (eligibility to confirm) | Yes | No |
| Final completion review | No | No | No | Submit completion | Yes | No |
| Return incomplete work with reason | No | No | No | No | Yes | No |
| Manage reminder/notification configuration | No blanket assumption | Yes (BQ-36) | No unless separately approved | No | No | No |
| View individual employee performance | As authorised | Yes within duties | Tower scope to define | Own permitted records | Assigned scope | Yes, read-only (BQ-38) |

“Not specified” means the permission must not be assumed from role title. Confirm whether Super Admin can perform business workflow actions beyond system administration.

## 3. Confirmed Innovation Manager permissions (BQ-36)
1. View all innovation submissions across towers.
2. Override Tower Lead approval/rejection.
3. Change employee/team assignments.
4. Monitor progress across all towers.
5. View dashboards/reports.
6. Manage reminder and notification configurations.
Excluded: employee account and role management.

## 4. Confirmed Project Manager permissions (BQ-37)
1. View all assigned innovations.
2. View progress updates and completion evidence.
3. Approve/reject deadline extensions.
4. Perform final completion review.
5. Return incomplete work with mandatory reason.
6. View dashboards/reports.
Excluded: assignment changes and reminder/notification configuration.

## 5. Confirmed Management access (BQ-38)
Management may view individual employee records, innovation assignments, progress and performance but cannot modify them.

## 6. Tower and record scope
Each employee has one primary tower and may have multiple secondary towers. Tower Lead scope is their respective tower as described by the PDF. Exact cross-tower behavior for multi-role users, secondary towers, records reassigned between towers and overlapping roles remains open.

## 7. Authorization rules to implement
- Enforce permissions in API services, not only by hiding UI controls.
- Apply both role permission and record/tower scope.
- Deny by default when permission or scope is unclear.
- Keep Management read-only.
- Do not grant Project Manager assignment-change or notification-configuration rights.
- Do not grant Innovation Manager account/role administration.

## 8. Open decisions
Define permission precedence for multiple roles; whether permissions union or are constrained by scope; who can initially assign an approved innovation; exact Super Admin business-workflow access; and Tower Lead visibility across secondary towers.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
