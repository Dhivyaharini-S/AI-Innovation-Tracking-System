# Test Plan

## 1. Purpose and scope
Validate the application against the PDF and BQ-01 to BQ-46. This plan is prospective; no test execution is claimed.

## 2. Test levels
- Unit tests: domain rules, validators, calculations and state transitions.
- Integration tests: API, EF Core, SQL Server, authentication and provider adapters.
- API tests: request/response, HTTP status, authorization and validation.
- UI tests: forms, navigation, responsive behavior and role-aware actions.
- Workflow tests: end-to-end submission through completion.
- Background processing tests: due scheduling, retries, idempotency, fallback and escalation.
- Security tests: RBAC, object-level scope, token handling and input/file validation.
- Performance/reliability tests: only after numeric targets are approved.

## 3. Functional coverage
Test mandatory fields and optional attachments; restricted editing; withdrawal approval; duplicate flag and Tower Lead decision; review and override; mandatory rejection reason; resubmission limits; exclusive employee/team assignment; Team Lead responsibility; assignment-change authority and schedule preservation; extension decisions; progress updates; completion summary; Project Manager final review and return-for-rework.

## 4. Notification coverage
Test all sample schedule points; common schedule across towers/priorities; pre-send checks; stop on completion; pending-extension behavior; reassignment without schedule restart; WhatsApp retry count/interval; email fallback; missing phone; ultimate failure alerts; configurable escalation; calendar/working-day mode; holidays; time zone; notification retention.

## 5. Security coverage
Test each of the six roles, multiple-role users, tower scope, read-only Management, Super Admin-only account/role administration, Innovation Manager exclusions and Project Manager exclusions. Include direct API calls and object-ID tampering.

## 6. Reporting coverage
Verify ten filters, RBAC filtering and all three BQ-42 completion-rate formulas. Edge cases involving zero denominator, withdrawn/rejected/resubmitted records and historical reassignment/tower changes remain blocked pending business clarification.

## 7. Test environments and data
Use synthetic test data only. Separate development/test/production secrets. Provider integrations should use sandbox/test credentials where available. Do not use confidential company records in external AI tools without explicit organisational authorisation.

## 8. Entry and exit criteria
Entry: reviewed requirements, approved test cases, stable build and test environment. Exit: all critical tests pass, defects triaged, security and workflow acceptance completed, and unresolved business decisions documented. Numeric quality gates require approval.

## 9. Deliverables
Test cases, execution results, defect log, traceability matrix, security findings and release recommendation.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
