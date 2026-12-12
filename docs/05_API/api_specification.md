# REST API Specification

## 1. API principles
Backend: ASP.NET Core Web API. API style: REST over HTTPS with JSON request/response bodies. All protected endpoints require authentication and server-side authorization. The endpoint list below is a proposed logical contract based on the PDF examples and confirmed workflows; it is not yet an implemented or version-approved API.

## 2. Common conventions
- Use resource identifiers rather than exposing database internals.
- Validate request DTOs on the server.
- Use consistent error response structure with code, message, validation details and correlation ID.
- Use appropriate HTTP status codes: 200/201/204 success; 400 validation; 401 unauthenticated; 403 forbidden; 404 missing; 409 invalid state/concurrency; 500 unexpected failure.
- Apply pagination and bounded filters to collection endpoints.
- Use explicit action endpoints for state transitions; do not allow arbitrary status changes through generic update.

## 3. Authentication (proposed)
| Method | Endpoint | Purpose |
|---|---|---|
| POST | /api/auth/login | Authenticate and issue tokens |
| POST | /api/auth/refresh | Refresh token flow |
| POST | /api/auth/logout | Revoke refresh session/token |
| GET | /api/auth/me | Current user and permitted roles |

Token lifetimes, lockout thresholds and password rules must follow approved security configuration; exact values unresolved.

## 4. Innovation endpoints
| Method | Endpoint | Purpose |
|---|---|---|
| POST | /api/innovations | Submit innovation |
| GET | /api/innovations | List permitted innovations with filters |
| GET | /api/innovations/{id} | Get permitted innovation details |
| PATCH | /api/innovations/{id} | Edit only when permitted by workflow |
| POST | /api/innovations/{id}/withdrawal-requests | Request withdrawal |
| POST | /api/innovations/{id}/resubmissions | Correct and resubmit rejected item |

## 5. Review and assignment endpoints
| Method | Endpoint | Purpose |
|---|---|---|
| POST | /api/innovations/{id}/approve | Tower Lead approval |
| POST | /api/innovations/{id}/reject | Reject with mandatory reason |
| POST | /api/innovations/{id}/request-modification | Request employee changes |
| POST | /api/innovations/{id}/override | Innovation Manager override |
| POST | /api/innovations/{id}/assignments | Create assignment (actor permission to confirm) |
| PUT | /api/innovations/{id}/assignments/current | Change current assignment by permitted role |

## 6. Progress, extensions and completion
| Method | Endpoint | Purpose |
|---|---|---|
| POST | /api/innovations/{id}/progress-updates | Add manual progress update |
| POST | /api/innovations/{id}/extension-requests | Request deadline extension |
| POST | /api/extension-requests/{id}/approve | Project Manager approves |
| POST | /api/extension-requests/{id}/reject | Project Manager rejects |
| POST | /api/innovations/{id}/completion-submissions | Submit summary/evidence |
| POST | /api/innovations/{id}/return-for-rework | Project Manager returns with reason |
| POST | /api/innovations/{id}/complete | Project Manager final approval |

## 7. Administration, notifications and reports
Potential resource groups: /api/users, /api/roles, /api/towers, /api/teams, /api/settings/reminders, /api/settings/notifications, /api/notifications, /api/reports and /api/audit-logs. Exact CRUD permissions and configuration ownership must follow role decisions and unresolved items.

## 8. Example submission contract (illustrative)
```json
{
  "title": "AI-based test case generation",
  "problemStatement": "Describe the current problem",
  "proposedSolution": "Describe the proposed solution",
  "expectedBenefits": "Describe expected benefits",
  "technologyTowerId": "<tower-id>",
  "innovationCategory": "<approved-category>",
  "businessImpact": "<approved-impact-value>",
  "estimatedEffort": "<approved-effort-value>"
}
```
The category, impact and effort value catalogues are not fully specified in the sources; placeholders must be replaced only after approval.

## 9. Authorization and audit
Every endpoint must check user identity, effective role permissions and record/tower scope. Record workflow decisions and sensitive administrative changes. Do not trust client-supplied actor IDs.

## 10. Open API decisions
Final DTO schemas, enum values, pagination standard, API versioning, idempotency keys, file upload mechanism, webhook endpoints, error schema and exact endpoint permission matrix require review before implementation.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
