# Business Requirements Document

## 1. Purpose
Provide a central system for employees across technology towers to submit innovation ideas and for authorised reviewers and managers to review, assign, monitor and close them with timely follow-up.

## 2. Business problem
Innovation ideas may be difficult to collect centrally; ownership, progress, deadlines and follow-up can be inconsistent. The organisation needs visibility from submission through completion and management reporting.

## 3. Objectives
- Centralise employee innovation submissions.
- Classify submissions by technology tower and category.
- Provide controlled review, approval, rejection and modification cycles.
- Assign approved innovations to one employee or one team.
- Track target dates, progress and completion evidence.
- Send configurable WhatsApp, email and phone-call follow-ups.
- Detect overdue work and escalate it to configured recipients.
- Provide dashboards, reports, notification history and auditability.

## 4. Scope
**In scope:** authentication and role-based access; employee submission; tower-based review; Innovation Manager override; assignment; deadline extension; progress updates; completion review; reminder and escalation processing; integrations; dashboards/reports; notification and audit records.

**Not yet specified:** runtime AI business features, external SSO, mobile application, payroll/HR integration, and any additional role beyond the six approved roles.

## 5. Organisation context
The PDF identifies seven towers: Application Development, Quality Assurance, DevOps, Data Engineering, Infrastructure Management, Cyber Security, and AI and Automation. Each employee has one primary tower and may have multiple secondary towers (BQ-34).

## 6. Stakeholders and users
Super Admin, Innovation Manager, Tower Lead, Employee, Project Manager and Management. A designated Team Lead coordinates a team assignment; this is not a seventh system role (BQ-13).

## 7. High-level business process
1. Employee submits an innovation with all eight mandatory fields.
2. Respective Tower Lead reviews it.
3. Tower Lead approves, rejects with a reason, or requests modifications; possible duplicates are flagged for Tower Lead disposition.
4. Innovation Manager may override the Tower Lead decision.
5. Approved innovation is assigned to one employee OR one team.
6. Target completion date and progress are monitored.
7. Configured reminders are sent; overdue work is escalated.
8. Employee or Team Lead submits completion summary and optional evidence.
9. Project Manager approves completion or returns it with a mandatory reason.
10. Management views dashboards and reports.

## 8. Mandatory submission information
Innovation Title; Problem Statement; Proposed Solution; Expected Benefits; Technology Tower; Innovation Category; Business Impact; Estimated Effort. Attachments are optional (BQ-04/BQ-05).

## 9. Business outcomes and measures
The system must support reporting on submission volume, status, assignments, deadlines, completion and performance. Completion rates must follow all three definitions in BQ-42; exclusions and historical attribution remain open.

## 10. Assumptions and constraints
- The project owner's selected ASP.NET Core stack takes precedence over the PDF's illustrative FastAPI/SQLAlchemy recommendation.
- The PDF's 15-day reminder sequence is an example; BQ-24 confirms it as the initial configurable default.
- No runtime AI use case is approved by BQ-46 alone.
- No specific email or telephony vendor is selected.

## 11. Acceptance outcomes
A business acceptance review should verify the complete lifecycle, role restrictions, notification controls, reporting definitions and audit trail against this document and the BQ register. Detailed testable conditions belong in the functional requirements and test cases.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
