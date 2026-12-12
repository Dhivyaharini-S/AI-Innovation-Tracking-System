# API Endpoint Catalogue

## 1. Purpose
Catalogue candidate REST endpoints for planning and test traceability. These are proposed endpoints, not proof of implementation. The API specification defines conventions and security expectations.

## 2. Endpoint catalogue
| Area | Method | Candidate route | Permission / notes |
|---|---|---|---|
| Auth | POST | /api/auth/login | Public login with rate limiting |
| Auth | POST | /api/auth/refresh | Valid refresh session |
| Auth | POST | /api/auth/logout | Authenticated session |
| Auth | GET | /api/auth/me | Current authenticated user |
| Users | GET | /api/users | Super Admin; scope/filters to define |
| Users | POST | /api/users | Super Admin only |
| Users | PUT | /api/users/{id} | Super Admin only |
| Roles | PUT | /api/users/{id}/roles | Super Admin only; six roles only |
| Towers | GET | /api/towers | Authenticated, scope-aware |
| Innovations | POST | /api/innovations | Employee submission |
| Innovations | GET | /api/innovations | Scope-aware list |
| Innovations | GET | /api/innovations/{id} | Object-level authorization |
| Innovations | PATCH | /api/innovations/{id} | Only permitted modification window |
| Innovations | POST | /api/innovations/{id}/approve | Tower Lead scope |
| Innovations | POST | /api/innovations/{id}/reject | Tower Lead; reason mandatory |
| Innovations | POST | /api/innovations/{id}/request-modification | Reviewer permission |
| Innovations | POST | /api/innovations/{id}/override | Innovation Manager |
| Innovations | POST | /api/innovations/{id}/withdrawal-requests | Employee request |
| Innovations | POST | /api/innovations/{id}/resubmissions | Employee; limit enforced |
| Assignments | POST | /api/innovations/{id}/assignments | Initial assignment actor to confirm |
| Assignments | PUT | /api/innovations/{id}/assignments/current | Tower Lead / Innovation Manager |
| Progress | POST | /api/innovations/{id}/progress-updates | Assigned employee / Team Lead |
| Extensions | POST | /api/innovations/{id}/extension-requests | Requester eligibility to confirm |
| Extensions | POST | /api/extension-requests/{id}/approve | Project Manager |
| Extensions | POST | /api/extension-requests/{id}/reject | Project Manager |
| Completion | POST | /api/innovations/{id}/completion-submissions | Employee / Team Lead |
| Completion | POST | /api/innovations/{id}/return-for-rework | Project Manager; reason mandatory |
| Completion | POST | /api/innovations/{id}/complete | Project Manager final approval |
| Notifications | GET | /api/notifications | Scope and access to define |
| Settings | GET/PUT | /api/settings/reminders | Innovation Manager permission confirmed for configuration; granular scope to confirm |
| Reports | GET | /api/reports/summary | RBAC and data scope |
| Reports | GET | /api/reports/completion-rates | BQ-42 formulas and BQ-41 filters |
| Audit | GET | /api/audit-logs | Access policy/retention to confirm |

## 3. Required request validation
Validate mandatory fields, identifier existence, assignment exclusivity, progress bounds after owner approval, required decision reasons, extension eligibility, completion summary and actor authority. Do not accept arbitrary status values from clients.

## 4. Endpoint security tests
Test unauthenticated access, wrong role, correct role but wrong tower, multiple-role scope, direct object-ID access, read-only Management, forbidden Project Manager assignment changes and forbidden Innovation Manager user administration.

## 5. Open items
Confirm exact initial assignment permission, withdrawal approval endpoint, user provisioning workflow, configuration setting ownership, report export requirements, webhook routes and final endpoint naming/versioning.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
