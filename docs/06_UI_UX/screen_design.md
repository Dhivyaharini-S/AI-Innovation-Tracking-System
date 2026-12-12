# UI/UX Screen Design

## 1. Design goals
Provide a clear responsive web application using React JS and Bootstrap. Show users only relevant navigation and actions, but enforce all access rules again on the API.

## 2. Shared application shell
- Sign-in page.
- Header with application name, current user, permitted role context and sign-out.
- Role-aware navigation/sidebar.
- Notification/status feedback and accessible form validation.
- Responsive layouts for desktop/tablet/mobile browser; exact browser support to be confirmed.

## 3. Employee screens
- Employee dashboard: own permitted submissions, assigned work, deadlines and pending actions.
- Submit innovation form: eight mandatory fields; optional attachments.
- Innovation details: current status, review feedback and history visible within permission scope.
- Modification/resubmission form: enabled only in permitted window and within configured attempt limit.
- Withdrawal request action and request status.
- Assigned work progress update form.
- Completion submission form: mandatory summary, optional attachments.

## 4. Tower Lead screens
- Tower review queue.
- Innovation review detail with possible-duplicate flag.
- Approve, reject (mandatory reason), request modification and withdrawal decision actions.
- Tower-scoped monitoring and permitted assignment actions.

## 5. Innovation Manager screens
- Cross-tower dashboard and innovation list.
- Tower Lead decision override screen.
- Assignment change screen.
- Progress monitoring and reports.
- Reminder/notification configuration screens within confirmed authority.

## 6. Project Manager screens
- Assigned innovations list and detail.
- Extension request queue with approve/reject actions.
- Completion review screen with summary/evidence.
- Return-for-rework action with mandatory reason.
- Final approve-completion action.

## 7. Super Admin screens
- User account management.
- User detail and role assignment (six roles only).
- System configuration screens only where configuration ownership is approved.

## 8. Management screens
- Consolidated dashboard and report filters.
- Individual employee performance/assignment/progress view, read-only.

## 9. Form and interaction rules
Display required fields and validation messages; confirm irreversible decisions; require reason text for rejection and return-for-rework; distinguish submission for completion review from final Completed status; show pending extension state; display Day 15 manager alert and Day 16 overdue escalation as separate concepts.

## 10. Open UI decisions
Branding, colour palette, exact navigation, dashboard KPIs, field catalogues, attachment constraints, accessibility target, browser support, chart types and report export formats require stakeholder approval.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
