# API Specification

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `api_specification.md`
**Location in repository:** `docs/05_API/api_specification.md`
**Stage:** Stage 5 – API Design
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§11, §3, §4, §5, §9.1, §12)
**Parent documents:** `business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md`, `system_architecture.md`, `high_level_design.md`, `low_level_design.md`, `database_design.md`, `database_relationships.md`, `technology_stack.md`, and the four workflow documents
**Companion document (next):** `api_endpoints.md`

---

## Document Control

| Item | Details |
|---|---|
| Project Title | AI Innovation Tracking & Automated Follow-up Management System |
| Document Format | Markdown (`.md`); diagrams in Mermaid |
| Author | To be completed by the student |
| Reviewer | To be completed |
| Approval Status | Pending |

### Revision History

| Version | Date | Description |
|---|---|---|
| 0.1 | 09-12-2026 | First draft prepared for review |

### Table of Contents

- [About This Document](#about-this-document)
- [1. API Overview](#1-api-overview)
- [2. API Architecture](#2-api-architecture)
- [3. Authentication Approach](#3-authentication-approach)
- [4. Authorization and Role-Based Access](#4-authorization-and-role-based-access)
- [5. API Request and Response Conventions](#5-api-request-and-response-conventions)
- [6. Innovation Management APIs](#6-innovation-management-apis)
- [7. Approval APIs](#7-approval-apis)
- [8. Assignment APIs (with Target Date and Extension)](#8-assignment-apis-with-target-date-and-extension)
- [9. Progress Tracking APIs](#9-progress-tracking-apis)
- [10. Notification APIs](#10-notification-apis)
- [11. Dashboard and Reporting APIs](#11-dashboard-and-reporting-apis)
- [12. Audit Log APIs](#12-audit-log-apis)
- [13. HTTP Status Codes](#13-http-status-codes)
- [14. Validation and Error Responses](#14-validation-and-error-responses)
- [15. API Security Considerations](#15-api-security-considerations)
- [16. Supporting APIs (Users, Towers, Reference Data, Settings)](#16-supporting-apis-users-towers-reference-data-settings)
- [17. Assumptions](#17-assumptions)
- [18. Pending Decisions and Open Questions](#18-pending-decisions-and-open-questions)
- [Appendix A: Traceability from Functional Requirements to Endpoints](#appendix-a-traceability-from-functional-requirements-to-endpoints)
- [Appendix B: Endpoint Count Summary](#appendix-b-endpoint-count-summary)
- [Appendix C: Review and Approval](#appendix-c-review-and-approval)

---

## About This Document

### Purpose

This document defines **how clients talk to the backend**: the API style, the conventions every endpoint follows, the access rules, and the interface of each business function. It turns the functional requirements (FRD), the role-permission matrix, the business rules, the workflows, and the database design into a REST contract that the frontend and the backend teams can both build against.

`api_endpoints.md` (next document) will list every endpoint in a compact reference form. This document defines the rules, the structures, and the behaviour behind them.

### What This Document Does Not Contain

- **No backend source code** and no framework-specific configuration.
- The backend framework is confirmed as **ASP.NET Core Web API using C#**. This document defines REST API contracts and does not contain C# implementation code.
- **No SQL.** Table and column names are used only to show where an API field comes from.
- **No decisions on pending business rules.** Where a rule is open, the endpoint is marked **Provisional** and stays disabled until the decision is made.

### Labels Used

| Label | Meaning |
|---|---|
| **Stated** | Taken directly from the project PDF. |
| **Derived** | The minimum interface needed to deliver an approved requirement. Not worded this way in the PDF. |
| **Proposed** | An API design decision made in this document. It needs your approval. |
| **Provisional (PD-xx)** | Depends on a pending decision, **or** on the unconfirmed backend technology. The endpoint is documented so the contract is ready, but it is **disabled by default**: no role is granted the permission, and the service refuses the action until the decision is made (Section 4.6). |
| **Baseline** | Not blocked by any pending decision. Can be built first. |

Every endpoint in this document carries one of the availability values **Baseline** or **Provisional (PD-xx)**.

### Identifiers Used from Other Documents

| Identifier | Defined In | Meaning |
|---|---|---|
| BR-xxx | `business_requirements.md` | Business requirement |
| FR-xxx-nnn | `functional_requirements.md` | Functional requirement |
| NFR-xxx-nnn | `non_functional_requirements.md` | Non-functional requirement |
| PRM-xxx-nn | `user_roles_and_permissions.md` | Permission in the role-permission matrix |
| GAR-nn | `user_roles_and_permissions.md` | General access rule |
| RULE-xxx-nn | `business_rules.md` | Business rule |
| APP-nn, NE-nn | `system_architecture.md` | Application and Notification Engine components |
| AD-nn | `system_architecture.md` | Architecture decision |
| PD-nn | Earlier documents (PD-01 to PD-94) | Pending decision |
| **EP-xxx-nn** | This document | Endpoint identifier |
| **API-A-nn** | This document | Assumption made by this document |
| **PD-95 onward** | This document | New pending decisions |

> **Note on numbering.** Assumption numbers A-92 to A-108 are used with different meanings in `low_level_design.md` and `database_design.md`. This document avoids the clash by using the prefix **API-A-**. See Section 18.3.

---

## 1. API Overview

### 1.1 Purpose

The API is the **only way** the browser portals (Employee, Tower Lead, Admin, Management) read and change data in the system (AD-03, AD-04). It is also the entry point for delivery-status calls from external notification providers. It is not used by the background workers, which run inside the backend and use their own service credentials (`system_architecture.md` §7.4).

### 1.2 What the API Must Support

| # | Capability | Section | Main Requirements |
|---|---|---|---|
| 1 | Sign in, sign out, and identify the user and role | 3 | FR-AUTH-001 to 003 |
| 2 | Submit, list, view, and resubmit innovations; attachments | 6 | FR-SUB-001 to 011 |
| 3 | Review and decide on submissions | 7 | FR-APR-001 to 010 |
| 4 | Assign innovations; manage target dates and extensions | 8 | FR-ASN, FR-DLN |
| 5 | Update progress; submit for review; final review | 9 | FR-PRG-001 to 011 |
| 6 | Notification history; reminder and escalation configuration | 10 | FR-NTF, FR-ESC, FR-RPT-008 to 011 |
| 7 | Dashboards and reports | 11 | FR-DSH, FR-RPT-001 to 007 |
| 8 | Audit logs and innovation timeline | 12 | FR-AUD |
| 9 | Users, towers, reference data, settings | 16 | FR-AUTH-009, FR-TWR, FR-AUD-004 |

### 1.3 API Style (Summary)

| Topic | Decision | Status |
|---|---|---|
| Architectural style | REST: resources, standard HTTP methods, standard status codes | Stated (PDF §11); Proposed (AD-03) |
| Data format | JSON (UTF-8). Multipart only for attachment upload. CSV only for report export. | Stated (JSON); Proposed (others) |
| Base path | `/api/v1` | **Provisional (PD-95)**. The PDF examples show `/api/...` without a version. |
| Authentication | Bearer access token using JWT. Token lifetime, refresh, revocation and sign-in integration details remain to be decided. | JWT confirmed; token policy pending (PD-20, PD-69) |
| Authorization | Role-based access control with data scope, checked on every request | Stated (PDF §3.2, GAR-01, GAR-02) |
| Concurrency | `ETag` / `If-Match` for updates; `submissionVersion` for approval decisions | Proposed |
| Repeat protection | `Idempotency-Key` header on state-changing `POST` requests | Proposed (resolves A-96 in `low_level_design.md`) |
| Lists | Paging, sorting, and filtering on every list | Stated (`system_architecture.md` §5.4) |
| Errors | One stable error format with a correlation ID | Proposed |
| Machine-readable contract | An OpenAPI 3.x description may be maintained for the REST API | Proposed documentation format; approval pending |

### 1.4 Relationship to the PDF's Preliminary Endpoints

PDF §11.1 lists nine preliminary endpoints and says the final list must follow requirement analysis. This table shows how each one is carried into this specification.

| PDF Endpoint | In This Document | Change and Reason |
|---|---|---|
| `POST /api/innovations` | `POST /api/v1/innovations` (EP-INV-01) | Version prefix only (PD-95). |
| `GET /api/innovations` | `GET /api/v1/innovations` (EP-INV-02) | Version prefix. Filters and scope added. |
| `GET /api/innovations/{id}` | `GET /api/v1/innovations/{id}` (EP-INV-03) | `{id}` is the Innovation Code, for example `INV-1001` (PD-96). |
| `PUT /api/innovations/{id}` | `PUT /api/v1/innovations/{id}` (EP-INV-04) | Allowed only after a modification request, until PD-22 is decided. Resubmission is a separate action (EP-INV-05). |
| `POST /api/innovations/{id}/approve` | EP-APR-02 | Kept. `reject` and `request-modification` added (FR-APR-003). |
| `POST /api/innovations/{id}/assign` | EP-ASN-01 | Kept. Target date is part of the request (Section 8.2). |
| `POST /api/innovations/{id}/updates` | EP-PRG-01 | Kept. |
| `GET /api/notifications` | EP-NTF-01 | Kept. Returns the notification history (A-13). |
| `GET /api/dashboard` | EP-DSH-01 | Kept. Returns the dashboard that suits the caller's role (FR-DSH-010). |

**Why the version prefix is a change.** A version in the path lets the contract grow without breaking the frontend. It is a small deviation from the PDF examples, so it is marked Provisional and listed as PD-95. If you prefer the PDF paths exactly, remove `/v1`; nothing else in this document changes.

---

## 2. API Architecture

### 2.1 Position in the System

The API layer is the front door of the single modular backend (AD-02). It does no business work itself. It identifies the caller, checks the permission, validates the request, hands it to the owning service, and shapes the response.

| API Group | Section | Owning Service | Component |
|---|---|---|---|
| Authentication | 3 | Authentication Service | APP-02 |
| Authorization | 4 | Access control | APP-03 |
| Innovations, attachments | 6 | Innovation Management | APP-05 |
| Approval | 7 | Approval Workflow | APP-06 |
| Assignment | 8 | Assignment Management | APP-07 |
| Target date and extension | 8 | Deadline Management | APP-08 |
| Progress and final review | 9 | Progress Tracking | APP-09 |
| Notification history, rules, templates | 10 | Notification Engine (configuration and history) | NE-02, NE-04, NE-10 |
| Provider callbacks | 10 | Provider Callback Endpoint | APP-14 |
| Dashboards and reports | 11 | Reporting Service | APP-10 |
| Audit | 12 | Audit Service | APP-11 |
| Users, towers, reference data, settings | 16 | Administration | APP-04 |

### 2.2 Request Pipeline

Every request passes the same steps in the same order. This keeps access control and logging uniform (GAR-02, NFR-SEC-002).

```mermaid
flowchart TD
    A[Client request] --> B[Assign or read correlation ID]
    B --> C{Authenticated?}
    C -->|No| E1[401 error]
    C -->|Yes| D{Rate limit OK?}
    D -->|No| E2[429 error]
    D -->|Yes| F{Role holds the permission?}
    F -->|No| E3[403 error]
    F -->|Yes| G[Validate request format]
    G -->|Invalid| E4[400 or 422 error]
    G -->|Valid| H[Application service]
    H --> I{Record in the user's scope?}
    I -->|No| E5[404 error]
    I -->|Yes| J{Business rules allow the action?}
    J -->|No| E6[409 error]
    J -->|Yes| K[One transaction: data change + history + audit + outbox event]
    K --> L[Response with updated resource]
    K -.->|after commit| M[Notification Engine reacts to the event]
```

How to read it: the permission check happens at the API layer (APP-01 with APP-03). The scope check happens inside the service (`system_architecture.md` §7.3). The Notification Engine reacts **after** the response, so no API call waits for a message to be sent.

### 2.3 Synchronous Operation

All endpoints are synchronous. A successful state-changing call means the change is saved. Its effect on notifications (for example, creating the reminder schedule after an assignment) happens afterwards through domain events (AD-07). The response of such an endpoint says so in a `notes` field where relevant. **Proposed.**

### 2.4 Backend Technology Neutrality

| Topic | Position |
|---|---|
| Framework | ASP.NET Core Web API (CONFIRMED). |
| What this document fixes | Paths, methods, request and response structures, status codes, error format, and access rules. |
| What this document leaves open | Routing syntax, validation libraries, serialisation settings, dependency injection, hosting. |
| Implementation alignment | The API contract must be implemented by the confirmed ASP.NET Core Web API backend. | Confirmed stack |
| Contract description | An OpenAPI 3.x description may be produced for the REST API and reviewed against this document. | Proposed documentation format; approval pending |

---

## 3. Authentication Approach

*Source: PDF §4 Step 1, §17 (JWT); FR-AUTH-001, FR-AUTH-002, FR-AUTH-010; `system_architecture.md` §7.1; `low_level_design.md` §5*

### 3.1 Approach

| Topic | Approach | Status |
|---|---|---|
| Who authenticates | The system itself checks credentials (AD-13). A company login (single sign-on) could replace only the credential check; the rest of the API stays the same. | Proposed; Pending (PD-20, PD-04, PD-64) |
| After login | The client receives a JWT access token and sends it with every protected request in the `Authorization: Bearer <token>` header. | JWT confirmed; token policy pending |
| Token format | JWT is the confirmed token format. Signing algorithm, key management, storage and token lifecycle details must be finalised in security design. | JWT confirmed; details pending (PD-69) |
| Refresh | A **refresh token** gets a new access token without a new login. Whether refresh is used at all, and how tokens are cancelled, is open. | Provisional (PD-69) |
| Login identifier | Work email or employee number. | Pending (PD-74) |
| Session end | After 30 minutes of inactivity and on logout. | Proposed (A-24) |
| Failed logins | After 5 failed attempts the account is blocked for 15 minutes. | Proposed (A-25) |
| Failed login message | One generic message. It never says whether the user name or the password was wrong, or whether the account is blocked or inactive. | Stated (FR-AUTH-001); `low_level_design.md` A-94 |
| Inactive user | A deactivated user cannot log in and every existing token stops working at once. | Derived (GAR-08, FR-AUTH-009) |
| Password rules, reset, lockout detail | Not defined in the PDF. | Pending (PD-20) |

### 3.2 Proposed Token Behaviour (Values Not Final; JWT Confirmed)

| Item | Proposed Value | Reason |
|---|---|---|
| Access token lifetime | 15 minutes | Limits the damage of a stolen token. |
| Refresh token idle limit | 30 minutes (extended on use) | Matches the 30-minute inactivity rule (A-24). |
| Refresh token absolute limit | 8 hours | One working day. Needs approval. |
| What the token proves | Who the user is (user ID) and the issue and expiry times. | Minimum content. |
| What the server rechecks on every request | That the user is still active, and the user's current role and tower, from the data store. | A role change or deactivation takes effect immediately and is not delayed until the token expires. |
| Token content | No personal data beyond the user ID and role code. No contact details. | NFR-PRV-005 |

All values above are **Proposed** and depend on PD-20 and PD-69.

### 3.3 Authentication Endpoints

| ID | Method | Path | Purpose | Permission | Who | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-AUTH-01 | POST | `/auth/login` | Log in | PRM-AUTH-01 | Public (no token) | 200 | Baseline (rules: PD-20) |
| EP-AUTH-02 | POST | `/auth/logout` | End the session | PRM-AUTH-01 | Any logged-in user | 204 | Baseline |
| EP-AUTH-03 | POST | `/auth/refresh` | Get a new access token | PRM-AUTH-01 | Holder of a refresh token | 200 | **Provisional (PD-69)** |
| EP-AUTH-04 | GET | `/auth/me` | Who am I: user, role, tower, permissions | PRM-AUTH-01 | Any logged-in user | 200 | Baseline |
| EP-AUTH-05 | POST | `/auth/change-password` | Change own password | PRM-AUTH-01 | Any logged-in user | 204 | **Provisional (PD-20)** |

*(All paths are relative to the base path in Section 5.1.)*

### 3.4 Login

**Request** (`POST /auth/login`)

| Field | Type | Required | Rules |
|---|---|---|---|
| `loginId` | string | Yes | Work email or employee number (PD-74). 1 to 256 characters. |
| `password` | string | Yes | Never logged, never returned. Length limits pending (PD-20). |

**Response 200**

```json
{
  "data": {
    "accessToken": "<token>",
    "tokenType": "Bearer",
    "expiresInSeconds": 900,
    "refreshToken": "<token>",
    "mustChangePassword": false,
    "user": {
      "employeeId": 1042,
      "fullName": "Employee A",
      "role": { "code": "EMPLOYEE", "name": "Employee" },
      "tower": { "towerId": 3, "towerCode": "QA", "towerName": "Quality Assurance" }
    }
  }
}
```

`refreshToken` is present only if refresh is adopted (PD-69). `mustChangePassword` mirrors `User_Credentials.MustChangePassword`.

**Errors:** 400 (malformed body), 401 `AUTHENTICATION_FAILED` (wrong credentials, inactive, or blocked, all with the same message), 429 `RATE_LIMITED`.

### 3.5 Current User

`GET /auth/me` returns the data the frontend needs to build its menus. The permission list is a convenience for the screens only. **It is never the enforcement point** (GAR-02).

```json
{
  "data": {
    "employeeId": 1042,
    "fullName": "Employee A",
    "workEmail": "employee.a@example.org",
    "role": { "code": "EMPLOYEE", "name": "Employee" },
    "tower": { "towerId": 3, "towerCode": "QA", "towerName": "Quality Assurance" },
    "permissions": [
      { "code": "PRM-SUB-01", "scope": "OWN" },
      { "code": "PRM-PRG-01", "scope": "ASSIGNED" }
    ]
  }
}
```

### 3.6 The System as a Caller

Background workers do not call this API. They run inside the backend with their own service credentials and only the rights they need, and every action they take is logged with the actor `SYSTEM` (`system_architecture.md` §7.4). External providers do not use user tokens either. They call only the callback endpoint (Section 10.7), which has its own verification (Section 15.6).

---

## 4. Authorization and Role-Based Access

*Source: PDF §3.1, §3.2; `user_roles_and_permissions.md` (GAR-01 to GAR-11, PRM matrix); `system_architecture.md` §7.2, §7.3*

### 4.1 Principles

| Principle | Meaning for the API | Source |
|---|---|---|
| Deny by default | An action not granted to the caller's role is refused with 403. | GAR-01 |
| Every request | The role is checked on every request, not only on screens. | GAR-02, FR-AUTH-003 |
| Two checks | The API layer checks the **permission**. The service checks the **data scope**. | `system_architecture.md` §7.3 |
| Role and scope from data | Permissions come from the `Permissions` and `Role_Permissions` tables (reference data). They are not written into endpoints. | AD-12, A-99 |
| One role per user | A user has one role and one tower. | `database_design.md` A-98; Pending (PD-42) |
| Role is recorded | The role used for a decision, assignment, or review is stored with the action. | GAR-11 |
| No self-change of role | A user cannot change their own role. | GAR-07 |
| Audit entries are read-only | No role can edit or delete them. | GAR-10 |

### 4.2 Roles

| Code | Role | Short Form Used Below |
|---|---|---|
| `SUPER_ADMIN` | Super Admin | SA |
| `INNOVATION_MANAGER` | Innovation Manager | IM |
| `TOWER_LEAD` | Tower Lead | TL |
| `EMPLOYEE` | Employee | EMP |
| `PROJECT_MANAGER` | Project Manager | PM |
| `MANAGEMENT` | Management | MGT |

### 4.3 Data Scopes

| Scope Code | Meaning | Applies To |
|---|---|---|
| `ALL` | All towers and all records | Innovation Manager; Management (consolidated); Super Admin (configuration) |
| `OWN_TOWER` | Innovations of the user's own tower | Tower Lead |
| `OWN` | Innovations the user submitted, or is assigned to (directly, or through a team) | Employee |
| `ASSIGNED` | For an Employee: innovations assigned to the user. For a Project Manager: innovations linked to the user (link method pending, PD-46) | Employee; Project Manager |

### 4.4 Role Access by API Group

Symbols follow `user_roles_and_permissions.md`: **✔** allowed; **◐** allowed within a scope; **✖** not allowed; **?** not allowed **until the decision is made**. A "?" has no `Role_Permissions` row, so the API refuses it (Section 4.6).

| API Group | Section | SA | IM | TL | EMP | PM | MGT | Permissions |
|---|---|---|---|---|---|---|---|---|
| Log in, log out, current user | 3 | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | PRM-AUTH-01 |
| View towers and reference lists | 16 | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | PRM-TWR-01 |
| Submit innovation, attachments, resubmit | 6 | ✖ | ✖ | ✖ | ◐ own | ✖ | ✖ | PRM-SUB-01 to 03 |
| Edit or withdraw at other times | 6 | ✖ | ✖ | ✖ | ? PD-22 | ✖ | ✖ | PRM-SUB-04 |
| View innovation records | 6 | ? PD-43 | ✔ | ◐ own tower | ◐ own | ◐ assigned | ? PD-44 | PRM-SUB-05, PRM-TWR-03 |
| Pending approvals, review, decide | 7 | ✖ | ? PD-06 | ◐ own tower | ✖ | ✖ | ✖ | PRM-APR-01 to 05 |
| Decision comment | 7 | ✖ | ✖ | ? PD-21 | ✖ | ✖ | ✖ | PRM-APR-06 |
| View approval history | 7 | ? PD-30 | ? PD-30 | ◐ own tower | ◐ own | ? PD-30 | ? PD-30 | PRM-APR-07 |
| Assign | 8 | ✖ | ? PD-06 | ? PD-06 | ✖ | ✖ | ✖ | PRM-ASN-01 |
| Change assignment | 8 | ✖ | ? PD-06 | ? PD-06 | ✖ | ✖ | ✖ | PRM-ASN-02 |
| Set target date | 8 | ✖ | ? PD-06 | ? PD-06 | ✖ | ✖ | ✖ | PRM-DLN-01 |
| Request extension | 8 | ✖ | ✖ | ✖ | ◐ assigned | ✖ | ✖ | PRM-DLN-02 |
| Decide extension | 8 | ✖ | ? PD-11 | ? PD-11 | ✖ | ? PD-11 | ✖ | PRM-DLN-03 |
| Update progress, submit for review | 9 | ✖ | ✖ | ✖ | ◐ assigned | ✖ | ✖ | PRM-PRG-01, 02 |
| Final review and completion | 9 | ✖ | ? PD-06 | ? PD-06 | ✖ | ? PD-06 | ✖ | PRM-PRG-03 |
| Monitor progress and history | 9 | ? PD-43 | ✔ | ◐ own tower | ◐ own | ◐ assigned | ? PD-44 | PRM-PRG-04 |
| Own notification history | 10 | ✖ | ? PD-30 | ? PD-30 | ◐ own | ? PD-30 | ? PD-30 | PRM-NTF-05 |
| Others' notification history | 10 | ? PD-30 | ? PD-30 | ? PD-30 | ✖ | ? PD-30 | ? PD-30 | PRM-NTF-06 |
| Reminder and escalation rules | 10 | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | PRM-NTF-01, PRM-ESC-01 |
| Channel settings and templates | 10 | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | PRM-NTF-02 |
| View escalation history | 10 | ? PD-30 | ? PD-30 | ? PD-30 | ◐ own | ? PD-30 | ? PD-30 | PRM-ESC-03 |
| Employee dashboard | 11 | ✖ | ✖ | ✖ | ✔ | ✖ | ✖ | PRM-DSH-01 |
| Tower dashboard | 11 | ✖ | ? PD-45 | ◐ own tower | ✖ | ✖ | ✖ | PRM-DSH-02 |
| Management dashboard, tower and employee performance | 11 | ? PD-45 | ? PD-45 | ? PD-45 | ✖ | ? PD-45 | ✔ | PRM-DSH-03 to 05 |
| Reports | 11 | ? PD-45 | ? PD-45 | ? PD-45 | ✖ | ? PD-45 | ✔ | PRM-RPT-01 |
| Overdue report | 11 | ? PD-45 | ✔ | ? PD-45 | ✖ | ? PD-45 | ✔ | PRM-RPT-02 |
| Export reports | 11 | ? PD-14 | ? PD-14 | ? PD-14 | ✖ | ? PD-14 | ? PD-14 | PRM-RPT-03 |
| View audit logs | 12 | ? PD-30 | ✖ | ✖ | ✖ | ✖ | ✖ | PRM-AUD-01 |
| Edit or delete audit entries | 12 | ✖ | ✖ | ✖ | ✖ | ✖ | ✖ | PRM-AUD-02 |
| Users, roles, tower management | 16 | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | PRM-AUTH-02, 03, PRM-TWR-02 |
| System settings | 16 | ✔ | ✖ | ✖ | ✖ | ✖ | ✖ | PRM-AUD-03 |

### 4.5 How the Two Checks Work Together

| Step | Check | Failure Response |
|---|---|---|
| 1 | The caller is authenticated. | 401 |
| 2 | The caller's role holds the permission (PRM-xxx) for this endpoint. | 403 `ACCESS_DENIED` |
| 3 | The record is inside the caller's scope (own tower, own, assigned, all). | 404 `RESOURCE_NOT_FOUND` (**Provisional, PD-97**) |
| 4 | The record-level rules allow the action: status, version, conflict of interest (once decided, PD-47). | 409 |

**Out-of-scope records.** The LLD leaves open whether a record outside the caller's scope shows as "denied" or "not found" (`low_level_design.md` §13.2). **Proposed:** return **404**. This avoids revealing that a record exists to a user who may not see it (OWASP API1). A 403 is used only when the role lacks the permission altogether. This is **Provisional (PD-97)**.

### 4.6 How Provisional Endpoints Stay Disabled

Many actions depend on decisions that are still open (for example, PD-06 for the manager roles). These endpoints are documented now, so that the frontend and the tests can be prepared, but they cannot be used yet. Two mechanisms keep them closed:

| Mechanism | How It Works | Used When |
|---|---|---|
| **Permission not granted** | The matrix shows "?" for the role. A "?" has no row in `Role_Permissions` (`database_design.md` A-99). The permission check fails with 403 `ACCESS_DENIED`. | The open decision is **who** may act (for example, PD-06, PD-11, PD-30, PD-45). |
| **Policy point off** | The service refuses the action because the rule is not decided and answers 403 `FEATURE_NOT_ENABLED`. | The open decision is **what happens** (for example, PD-08, PD-22). Policy points follow AD-14. |

**Enabling later** needs no change to the contract. A decision is recorded, the matching `Role_Permissions` row is added or the policy point is set, and the endpoint starts working. Each Provisional endpoint states the decision that enables it.

### 4.7 Authorization Gaps Found in the Matrix

While mapping endpoints to permissions, three gaps appeared in `user_roles_and_permissions.md`. They are not resolved here. They are listed in Section 18 so you can decide.

| # | Gap | Effect on the API | Decision |
|---|---|---|---|
| 1 | **Assignment authority (PRM-ASN-01) is pending for all roles, and target-date authority (PRM-DLN-01) is also pending.** FR-ASN-005 and RULE-ASN-07 expect a target date at assignment. | The assign endpoint and its target-date field remain **Provisional / disabled** until PD-06 confirms who may assign and set the date. | PD-06, PD-98 |
| 2 | **The Tower Lead needs to list employees and teams to choose an assignee**, but no permission covers it. | EP-ASN-12 (employee lookup) and EP-ASN-13 (teams) are Derived and need a new permission. | PD-99 |
| 3 | **PRM-PRG-03 (final review) is granted to no role.** | Without it no innovation can reach Completed through the API. EP-PRG-04 stays disabled until PD-06. | PD-06 |

---

### Authorization items that remain pending

The following API operations depend on business permissions that the PDF does not assign to a specific role. They must remain **Provisional / disabled** until the role-permission decisions are approved:

- Assign or reassign an innovation.
- Set or change the target completion date.
- Approve or reject a deadline-extension request.
- Perform the final completion review.
- Receive and resolve escalations.

The role-permission matrix is the source of truth. No API endpoint may grant a permission merely because a role is named "manager". Management's confirmed access is consolidated performance dashboards and reports; individual record access beyond that is pending unless separately confirmed.

## 5. API Request and Response Conventions

### 5.1 Base URL and Versioning

| Item | Convention | Status |
|---|---|---|
| Base path | `/api/v1` | **Provisional (PD-95)** |
| Examples in this document | Paths are shown **without** the base path (for example, `/innovations`) to keep tables short. | — |
| Breaking changes | A breaking change creates a new version (`/api/v2`). Adding optional fields is not breaking. | Proposed |
| Transport | HTTPS only (Section 15.1). | Proposed |

### 5.2 Naming

| Item | Convention |
|---|---|
| Resource paths | Plural nouns, lower case, hyphens: `/innovations`, `/reminder-rules`, `/extension-requests` |
| State changes | A verb sub-path under the resource: `/innovations/{id}/approve` (as in the PDF examples) |
| JSON fields | `camelCase` |
| Code values | `UPPER_SNAKE_CASE`, equal to the lookup codes in the database (for example `IN_PROGRESS`, `WHATSAPP`) |
| Query parameters | `camelCase` |

**State-change actions as sub-paths.** The PDF uses `/approve`, `/assign`, and `/updates`. This document keeps that style for state changes because it matches the workflow steps. The alternative (modelling a decision as a `POST /decisions` resource) is equally valid REST and is noted for discussion. **Proposed.**

### 5.3 Identifiers

| Resource | Identifier in the URL | Note |
|---|---|---|
| Innovation | **Innovation Code**, for example `INV-1001` | The internal numeric key is never exposed. The code is treated as an opaque string because the format is pending (PD-05). **Provisional (PD-96).** |
| Other resources | The numeric ID from the table (`userId`, `towerId`, `ruleId`, and so on) | Proposed |

### 5.4 Dates, Times, and Time Zone

| Type | Format | Example | Database Type |
|---|---|---|---|
| Date | `YYYY-MM-DD` | `2026-12-20` | `DATE` |
| Timestamp | ISO 8601, **UTC**, with `Z` | `2026-12-01T09:30:00Z` | `DATETIME2` (UTC, A-93) |

- The PDF sample shows dates as `01-12-2026` (DD-MM-YYYY). That is a **display format** for the screens. The API uses ISO 8601 so that it is unambiguous. Display format is a frontend decision (PD-05).
- The client shows times in the organisation's time zone. The time zone and the cut-off time on a target date are not decided (PD-16, PD-25).

### 5.5 Standard Headers

| Header | Direction | Use | Status |
|---|---|---|---|
| `Authorization: Bearer <token>` | Request | Identifies the caller. Required on every endpoint except login, refresh, and provider callbacks. | Proposed |
| `Content-Type: application/json` | Request | Required on requests with a body (except attachment upload). | Proposed |
| `Accept: application/json` | Request | Default response format. `text/csv` is used only for report export (Provisional, PD-14). | Proposed |
| `X-Correlation-ID` | Both | The client may send one. If absent, the server creates it. The same value is returned and written to every log line of the request (NFR-MNT-007). It is also the "support reference" shown to users after an unexpected error (`low_level_design.md` §13.2). | Proposed |
| `Idempotency-Key` | Request | A unique value (UUID) on state-changing `POST` requests (Section 5.9). | Proposed |
| `ETag` | Response | Version of the record, built from its row version. Returned by `GET` of a single record. | Proposed |
| `If-Match` | Request | The `ETag` the client last saw. Required on `PUT` (Section 5.8). | Proposed |
| `Location` | Response | URL of a newly created resource (`201`). | Proposed |
| `Retry-After` | Response | Seconds to wait. Sent with `429` and `503`. | Proposed |
| `Idempotent-Replayed: true` | Response | Tells the client that the response is a replay of an earlier identical request. | Proposed |

### 5.6 Success Response Format

A single resource:

```json
{ "data": { "...": "..." } }
```

A list:

```json
{
  "data": [ { "...": "..." } ],
  "meta": {
    "page": 1,
    "pageSize": 20,
    "totalItems": 134,
    "totalPages": 7
  }
}
```

- A state-changing action returns the **updated resource** in `data`, so the client does not need a second call.
- An optional `notes` array in `meta` carries short, safe messages (for example, "Reminder schedule will be created by the Notification Engine").
- Responses with no content (logout, password change) return `204` and no body.
- Fields with no value are returned as `null`, not left out.

### 5.7 Paging, Sorting, and Filtering

| Parameter | Meaning | Default | Limit |
|---|---|---|---|
| `page` | Page number, starting at 1 | 1 | — |
| `pageSize` | Items per page | 20 | **Max 100** (Proposed; limit pending, PD-100) |
| `sort` | Comma-separated field names. A leading `-` means descending. Example: `sort=-targetCompletionDate,title` | Endpoint default | Only fields listed for the endpoint |
| Filters | Named parameters listed for each endpoint | None | — |

- An unknown query parameter, or a `sort` field that is not allowed, returns **400** `INVALID_QUERY_PARAMETER`.
- Scope filters (own tower, own, assigned) are applied **by the server**. A client cannot widen them with a parameter.
- Dates in filters use the date or timestamp formats of Section 5.4.

### 5.8 Concurrency Control

Two users must not change the same record at the same time (FR-APR-010). The API uses the row version kept in the database (`RowVersion`, A-107).

| Case | Mechanism | Failure |
|---|---|---|
| `GET` of one innovation, user, or similar record | Response includes an `ETag` | — |
| `PUT` or `PATCH` of that record | Client sends `If-Match: <ETag>` | Missing header: **428** `PRECONDITION_REQUIRED`. Changed since: **412** `STALE_VERSION`. |
| Approval decision | Client sends `submissionVersion` in the body. The decision is accepted only if no decision exists for that version. | **409** `CONFLICT_ALREADY_DECIDED` |

**Proposed.**

### 5.9 Repeat Protection (Idempotency)

`low_level_design.md` (A-96) requires that a repeated state-changing request is ignored, and leaves the mechanism to this document.

| Item | Decision |
|---|---|
| Header | `Idempotency-Key: <UUID>` |
| Required on | Every state-changing `POST` that creates a record or changes a status (submit, approve, reject, request modification, assign, reassign, update progress, submit for review, complete, and the creation `POST`s in Section 16). |
| Not needed on | `GET`, `PUT` (protected by `If-Match`), login, logout. |
| Same key, same request | The server returns the **original response** and the header `Idempotent-Replayed: true`. Nothing is changed again. |
| Same key, different request body | **422** `IDEMPOTENCY_KEY_REUSED`. |
| Key lifetime | 24 hours (Proposed; PD-100). |
| Key scope | Per user and per endpoint. |
| Missing key | **400** `IDEMPOTENCY_KEY_REQUIRED`. |

Idempotency is a **second line of defence**. The business rules still refuse a second decision on the same submission version even if a new key is used (FR-APR-010, Section 7.4). **Proposed.**

### 5.10 HTTP Method Use

| Method | Use in This API | Safe | Repeatable |
|---|---|---|---|
| `GET` | Read a resource or a list. Never changes data. | Yes | Yes |
| `POST` | Create a record, or perform a state change. | No | Only with `Idempotency-Key` |
| `PUT` | Replace the editable fields of a resource (innovation, reminder rule, template, target date, project-manager link set). Requires `If-Match`. | No | Yes |
| `PATCH` | Change some fields of a supporting resource (users, towers). Requires `If-Match`. | No | Yes |
| `DELETE` | Only for removing an attachment from view. Business data is never physically deleted (`database_design.md` A-95). | No | Yes |

There is **no** `DELETE`, `PUT`, or `PATCH` on history and log resources (approval history, progress updates, notification logs, escalation logs, audit logs). They are append-only (`database_design.md` A-96). A write request to them returns **405** `METHOD_NOT_ALLOWED`.

### 5.11 Fields the Client Cannot Set

The server sets these fields. A request that contains them is rejected with **422** `VALIDATION_FAILED` (error code `FIELD_NOT_ALLOWED`), so a client cannot change them by adding them to a body (OWASP API3).

`innovationCode`, `submittedBy`, `submittedAt`, `submissionVersion`, `status`, `progressPercent` (except through the progress endpoint), `overdueSince`, `completedAt`, `verifiedBy`, `decidedBy`, `decidedAt`, `assignedBy`, `assignedAt`, all `createdAt` and `updatedAt` fields, and any role or tower of the caller. **Proposed** (RULE-SUB-06).

### 5.12 Language and Text

Text is UTF-8 (`NVARCHAR`, A-94). Messages in error responses are in English. Message language and templates for notifications are a separate decision (PD-28).

---

## 6. Innovation Management APIs

*Source: FR-SUB-001 to FR-SUB-011, FR-TWR-003, FR-TWR-007, FR-DLN-003, FR-PRG-002; PRM-SUB-01 to 05; `database_design.md` §7; `business_rules.md` §1*
*Owning service: Innovation Management (APP-05)*

### 6.1 Innovation Resource

This is the structure returned by the innovation endpoints. Field sources are shown so that the API stays consistent with `database_design.md` §7.3.

| Field | Type | Source (Table.Column) | Notes |
|---|---|---|---|
| `innovationCode` | string | `Innovations.InnovationCode` | Unique ID shown to users (sample `INV-1001`). Format pending (PD-05). |
| `title` | string | `Title` | 1 to 200 characters. |
| `description` | string or null | `Description` | Optional until PD-05 is decided. |
| `tower` | object | `Towers` | `{ towerId, towerCode, towerName }` |
| `submittedBy` | object | `SubmittedByEmployeeId` → `Employees` | `{ employeeId, fullName }`. Set by the server. |
| `submittedAt` | timestamp | `SubmittedAt` | Submission Date in the PDF sample (§2). |
| `submissionVersion` | integer | `SubmissionVersion` | Starts at 1. Increases on each resubmission. |
| `priority` | object or null | `PriorityId` → `Priorities` | `{ code, name }`. Who sets it and the allowed values are pending (PD-05). |
| `status` | object | `StatusId` → `Innovation_Statuses` | `{ code, name }`. Indicative values in Section 6.2 (PD-05). |
| `targetCompletionDate` | date or null | `TargetCompletionDate` | Empty until set. |
| `progressPercent` | integer | `ProgressPercent` | 0 to 100. |
| `lastProgressUpdateAt` | timestamp or null | `LastProgressUpdateAt` | |
| `isOverdue` | boolean | `OverdueSinceUtc` is not null | Overdue is a marker, not a status (`database_design.md` A-101; PD-05, PD-25). |
| `overdueSince` | timestamp or null | `OverdueSinceUtc` | |
| `submittedForReviewAt` | timestamp or null | `SubmittedForReviewAt` | |
| `completedAt` | timestamp or null | `CompletedAt` | |
| `verifiedBy` | object or null | `VerifiedByEmployeeId` | `{ employeeId, fullName }` |
| `currentAssignment` | object or null | `Innovation_Assignments` (`IsCurrent = 1`) | `{ assignmentId, assigneeType, assignee or team, assignedBy, assignedAt }`. See Section 8.1. |
| `projectManagers` | array | `Innovation_Project_Managers` | **Provisional (PD-46).** Empty until the link method is decided. |
| `attachmentCount` | integer | `Attachments` (not deleted) | |
| `updatedAt` | timestamp or null | `UpdatedAt` | |

The `ETag` response header carries the row version (Section 5.8).

### 6.2 Status Model Used by the API (Indicative)

The final status list and the allowed changes are pending (PD-05, A-10). The API returns the status **code** from the `Innovation_Statuses` lookup. **Clients must not hard-code the list of transitions.** The server refuses a change the status model does not allow, with 409 `INVALID_STATUS_TRANSITION`.

| Indicative Code | Meaning | Source |
|---|---|---|
| `SUBMITTED` | Waiting for Tower Lead review | FRD Common Definitions |
| `MODIFICATION_REQUESTED` | Returned to the employee | FRD Common Definitions |
| `REJECTED` | Rejected by the Tower Lead (next step pending, PD-07) | FRD Common Definitions |
| `APPROVED` | Approved, available for assignment | FRD Common Definitions |
| `ASSIGNED` | Assigned, with a target date | FRD Common Definitions |
| `IN_PROGRESS` | Assignee is working | PDF §2 |
| `SUBMITTED_FOR_REVIEW` | Completed work submitted for final review | FRD Common Definitions |
| `COMPLETED` | Verified by the manager | PDF §4 Step 10 |

**Status changes caused by each action** (indicative, from `business_rules.md` §10.3):

| Action | Endpoint | From | To |
|---|---|---|---|
| Submit | EP-INV-01 | (new) | `SUBMITTED` |
| Approve | EP-APR-02 | `SUBMITTED` | `APPROVED` |
| Reject | EP-APR-03 | `SUBMITTED` | `REJECTED` |
| Request modification | EP-APR-04 | `SUBMITTED` | `MODIFICATION_REQUESTED` |
| Resubmit | EP-INV-05 | `MODIFICATION_REQUESTED` | `SUBMITTED` |
| Assign | EP-ASN-01 | `APPROVED` | `ASSIGNED` |
| First progress update | EP-PRG-01 | `ASSIGNED` | `IN_PROGRESS` |
| Submit for review | EP-PRG-03 | `IN_PROGRESS` | `SUBMITTED_FOR_REVIEW` |
| Complete | EP-PRG-04 | `SUBMITTED_FOR_REVIEW` | `COMPLETED` |
| Return for rework | EP-PRG-05 | `SUBMITTED_FOR_REVIEW` | `IN_PROGRESS` (**Pending PD-08**) |

```mermaid
stateDiagram-v2
    state "Modification Requested" as ModReq
    state "In Progress" as InProgress
    state "Submitted for Review" as InReview
    [*] --> Submitted : POST /innovations
    Submitted --> Approved : approve
    Submitted --> ModReq : request-modification
    Submitted --> Rejected : reject
    ModReq --> Submitted : resubmit
    Approved --> Assigned : assign
    Assigned --> InProgress : first progress update
    InProgress --> InReview : submit-for-review
    InReview --> Completed : complete
    InReview --> InProgress : return-for-rework (PD-08)
    Completed --> [*]
    Rejected --> [*] : next step pending PD-07
```

Overdue is shown as a marker on any assigned or in-progress innovation (`isOverdue = true`) and does not appear in this diagram. It is set by the background overdue job, never by an API call.

### 6.3 Endpoints

| ID | Method | Path | Purpose | Permission | Roles (scope) | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-INV-01 | POST | `/innovations` | Submit an innovation idea | PRM-SUB-01 | EMP | 201 | Baseline (fields: PD-05) |
| EP-INV-02 | GET | `/innovations` | List innovations in the caller's scope | PRM-SUB-05, PRM-TWR-03 | IM (all), TL (own tower), EMP (own), PM (assigned) | 200 | Baseline |
| EP-INV-03 | GET | `/innovations/{id}` | Get innovation details | PRM-SUB-05, PRM-APR-02 | As EP-INV-02 | 200 | Baseline |
| EP-INV-04 | PUT | `/innovations/{id}` | Change a submission after a modification request | PRM-SUB-03 | EMP (own) | 200 | Baseline for `MODIFICATION_REQUESTED`; other statuses **Provisional (PD-22)** |
| EP-INV-05 | POST | `/innovations/{id}/resubmit` | Send the changed submission back for review | PRM-SUB-03 | EMP (own) | 200 | Baseline |
| EP-INV-06 | GET | `/me/innovations` | My Innovations: submitted by me or assigned to me | PRM-SUB-05 | EMP | 200 | Baseline |
| EP-INV-07 | POST | `/innovations/{id}/attachments` | Attach a document | PRM-SUB-02 | EMP (own) | 201 | **Provisional (PD-09, PD-61)** |
| EP-INV-08 | GET | `/innovations/{id}/attachments` | List attachments | PRM-SUB-05 | As EP-INV-03 | 200 | **Provisional (PD-09)** |
| EP-INV-09 | GET | `/innovations/{id}/attachments/{attachmentId}/content` | Download an attachment | PRM-SUB-05 | As EP-INV-03 | 200 | **Provisional (PD-09, PD-37)** |
| EP-INV-10 | DELETE | `/innovations/{id}/attachments/{attachmentId}` | Remove an attachment from view | PRM-SUB-02 | EMP (own) | 204 | **Provisional (PD-09, PD-22)** |
| EP-INV-11 | GET | `/innovations/{id}/status-history` | Status changes of an innovation | PRM-SUB-05 | As EP-INV-03 | 200 | Baseline (visibility: see Section 12.4) |

### 6.4 Submit an Innovation (EP-INV-01)

*FR-SUB-001 to FR-SUB-007; RULE-SUB-01 to RULE-SUB-08*

**Request**

| Field | Type | Required | Rules |
|---|---|---|---|
| `title` | string | Yes | 1 to 200 characters. Not blank. |
| `description` | string | No | Up to 4000 characters (**Proposed**; text limits pending, PD-77). Optional until PD-05. |
| `towerId` | integer | Conditional | Must be an active tower. **Provisional (PD-10):** if omitted, the employee's own tower is used. If the decision is "employee selects", the field is required. |
| `priorityCode` | string | No | **Provisional (PD-05):** allowed values and who sets them are pending. Rejected with `FEATURE_NOT_ENABLED` until decided. |

Headers: `Idempotency-Key` (required).

```json
{
  "title": "AI-Based Test Case Generation",
  "description": "Generate test cases from requirement documents.",
  "towerId": 3
}
```

**Server actions (one transaction):** create the record with a unique Innovation Code; set `submittedBy` and `submittedAt`; set the initial status `SUBMITTED`; set `submissionVersion = 1`; write the status history row; write the audit entry; save the event `InnovationSubmitted`. The innovation then appears in the Pending Approvals list of the Tower Lead of the tower (FR-SUB-007).

**Response 201** (`Location: /api/v1/innovations/INV-1001`, `ETag` set)

```json
{
  "data": {
    "innovationCode": "INV-1001",
    "title": "AI-Based Test Case Generation",
    "description": "Generate test cases from requirement documents.",
    "tower": { "towerId": 3, "towerCode": "QA", "towerName": "Quality Assurance" },
    "submittedBy": { "employeeId": 1042, "fullName": "Employee A" },
    "submittedAt": "2026-12-01T09:30:00Z",
    "submissionVersion": 1,
    "priority": null,
    "status": { "code": "SUBMITTED", "name": "Submitted" },
    "targetCompletionDate": null,
    "progressPercent": 0,
    "isOverdue": false,
    "currentAssignment": null,
    "attachmentCount": 0
  }
}
```

**Errors:** 400, 401, 403 (not an Employee), 422 `VALIDATION_FAILED` (for example, missing title, unknown tower), 409 `DUPLICATE_RESOURCE` only if duplicate handling is decided (PD-49), 429, 500.

**Notes**
- Attachments are added with EP-INV-07 after the innovation exists. A submission is complete without them.
- Duplicate or similar ideas are not checked until PD-49 is decided.

### 6.5 List Innovations (EP-INV-02) and My Innovations (EP-INV-06)

*FR-SUB-009, FR-TWR-003, FR-TWR-007, FR-ESC-008, FR-PRG-010, FR-PRG-011*

The list shows only records inside the caller's scope (Section 4.3). The server applies the scope. A parameter cannot widen it.

| Query Parameter | Type | Meaning |
|---|---|---|
| `towerId` | integer | Only this tower. For a Tower Lead, a tower other than their own gives an empty list. |
| `statusCode` | string, repeatable or comma-separated | One or more status codes. |
| `priorityCode` | string | Priority filter. |
| `submittedByEmployeeId` | integer | Filter by submitter (within scope). |
| `assigneeEmployeeId` | integer | Filter by current assignee (within scope). |
| `assigned` | boolean | `true`: only innovations with a current assignment. Used for **Team Progress** (FR-PRG-010) with `towerId`. |
| `overdue` | boolean | `true`: only overdue innovations (FR-ESC-008). Meaning of overdue: PD-25. |
| `targetDateFrom`, `targetDateTo` | date | Range on `targetCompletionDate`. |
| `submittedFrom`, `submittedTo` | timestamp | Range on `submittedAt`. |
| `q` | string | Words in the title. Up to 100 characters. |
| `page`, `pageSize`, `sort` | — | See Section 5.7. Allowed sort fields: `submittedAt`, `targetCompletionDate`, `title`, `innovationCode`, `progressPercent`. Default: `-submittedAt`. |

`GET /me/innovations` returns the innovations the caller **submitted** and those **assigned to the caller**, directly or through a team the caller belongs to (`database_design.md` §13.4). It accepts the same filters, and adds `relation=submitted|assigned` (default: both).

**Each list item** contains: `innovationCode`, `title`, `tower`, `status`, `priority`, `progressPercent`, `targetCompletionDate`, `isOverdue`, `submittedAt`, and the current assignee name (FR-SUB-009).

**Responses:** 200 with `data` and `meta` (Section 5.6). **Errors:** 400 `INVALID_QUERY_PARAMETER`, 401, 403, 429.

### 6.6 Get Innovation Details (EP-INV-03)

Returns the full resource of Section 6.1 and an `ETag`. This is also the **Innovation Review** call for the Tower Lead (PRM-APR-02, FR-APR-002): the resource shows all details, the attachment count, and the current status.

**Errors:** 401, 403, 404 (also used for records outside the scope, PD-97), 429.

### 6.7 Change After a Modification Request (EP-INV-04) and Resubmit (EP-INV-05)

*FR-SUB-010, FR-SUB-011, RULE-SUB-05, RULE-SUB-12*

**`PUT /innovations/{id}`** replaces the editable fields. Required header: `If-Match`.

| Field | Type | Required | Rules |
|---|---|---|---|
| `title` | string | Yes | 1 to 200 characters. |
| `description` | string or null | Yes | Up to 4000 characters (Proposed). |
| `priorityCode` | string or null | No | Provisional (PD-05). |

The **tower cannot be changed** by this call (`database_design.md` §7.3 service rule). Changing the tower after submission is pending (PD-10, PD-22).

| Caller and status | Result |
|---|---|
| Submitter, status `MODIFICATION_REQUESTED` | Accepted. The record is changed. Status stays `MODIFICATION_REQUESTED` until EP-INV-05. |
| Submitter, any other status | 409 `BUSINESS_RULE_VIOLATION`. **Provisional (PD-22):** editing at other statuses and withdrawal are not available until decided. |
| Any other user | 403 `ACCESS_DENIED` |

**`POST /innovations/{id}/resubmit`** sends the changed submission back to the **same Tower Lead** (FR-SUB-010). Header: `Idempotency-Key`. No body.

Server actions: check the caller is the submitter and the status is `MODIFICATION_REQUESTED`; increase `submissionVersion` by 1; set the status to `SUBMITTED`; write the status history and audit entries; save the event `InnovationSubmitted`. The earlier version and the Tower Lead's earlier decision remain in the approval history.

**Response 200:** the updated innovation (Section 6.1).

**Errors:** 403, 404, 409 `INVALID_STATUS_TRANSITION`, 412 `STALE_VERSION`, 428 `PRECONDITION_REQUIRED`, 422.

### 6.8 Attachments (EP-INV-07 to EP-INV-10)

*FR-SUB-008; PRM-SUB-02; `database_design.md` §7.5. All of this group is **Provisional**: file types, size, number, retention, storage, and scanning are not decided (PD-09, PD-61), and confidentiality is open (PD-37).*

**Upload** (`POST /innovations/{id}/attachments`): `multipart/form-data` with one part named `file`.

| Rule | Behaviour | Status |
|---|---|---|
| Who | The submitter of the innovation | PRM-SUB-02 |
| When | While the innovation is `SUBMITTED` or `MODIFICATION_REQUESTED` | Proposed |
| Allowed types, maximum size, maximum number | Read from System Settings once decided. Until then the endpoint is disabled (403 `FEATURE_NOT_ENABLED`). | Pending (PD-09) |
| File name | Stored as text only. Never used to build a storage path. | NFR-SEC-011; Section 15.5 |
| Content | The file is never run by the system. A scan result may be stored. | NFR-SEC-011; PD-61 |
| Storage | Outside the database (AD-05). Only the metadata is returned by the API. | AD-05 |

**Response 201:**

```json
{
  "data": {
    "attachmentId": 5501,
    "fileName": "test-approach.pdf",
    "contentType": "application/pdf",
    "fileSizeBytes": 248120,
    "uploadedBy": { "employeeId": 1042, "fullName": "Employee A" },
    "uploadedAt": "2026-12-01T09:40:00Z",
    "scanStatus": null
  }
}
```

`storageLocation` and `contentHash` are **never** returned (internal fields).

**Download** (`GET .../content`): the file bytes with `Content-Type` from the stored value, `Content-Disposition: attachment`, and `X-Content-Type-Options: nosniff`. Access follows the rules of the innovation (Section 4.5).

**Remove** (`DELETE ...`): sets `IsDeleted` and keeps the row (`database_design.md` A-95). It returns 204.

**Errors:** 403, 404, 409, 413 `PAYLOAD_TOO_LARGE`, 415 `UNSUPPORTED_MEDIA_TYPE`, 422 `VALIDATION_FAILED` (for example, a file that fails the scan), 429.

### 6.9 Status History (EP-INV-11)

Returns each status change from `Innovation_Status_History` in time order: `fromStatus`, `toStatus`, `changedAt`, `changedBy` (null when the System made the change), `reason`. It follows the same access rule as viewing the innovation. A fuller timeline across all tables is in Section 12 (EP-AUD-03).

---

## 7. Approval APIs

*Source: FR-APR-001 to FR-APR-010; PRM-APR-01 to 07; RULE-APR-01 to RULE-APR-14; `approval_workflow.md`; `database_design.md` §8.1*
*Owning service: Approval Workflow (APP-06)*

### 7.1 Principles

| Principle | Source |
|---|---|
| Only the Tower Lead of the innovation's tower can decide. Other manager roles (the PDF §7.2 says "managers") are not allowed until PD-06 is decided. | FR-APR-004; RULE-APR-01; PRM-APR-03 to 05 |
| A submission version receives **one** decision. A new decision is possible only after the employee resubmits. | FR-APR-010; RULE-APR-07 |
| Only an `APPROVED` innovation can be assigned. | RULE-APR-03 |
| Every decision is recorded with the decision, the decision maker, the role, and the time. The record cannot be changed. | FR-APR-009; RULE-APR-04, 06; GAR-11 |
| A Tower Lead deciding on their own submission is not defined. | RULE-APR-12; PD-47 |
| A tower with no, several, or an absent Tower Lead is not defined. | PD-32 |

### 7.2 Endpoints

| ID | Method | Path | Purpose | Permission | Roles (scope) | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-APR-01 | GET | `/approvals/pending` | Pending Approvals list | PRM-APR-01 | TL (own tower) | 200 | Baseline |
| EP-APR-02 | POST | `/innovations/{id}/approve` | Approve a submission | PRM-APR-03 | TL (own tower) | 200 | Baseline (comment: PD-21) |
| EP-APR-03 | POST | `/innovations/{id}/reject` | Reject a submission | PRM-APR-04 | TL (own tower) | 200 | Baseline (next step: PD-07) |
| EP-APR-04 | POST | `/innovations/{id}/request-modification` | Ask the employee to change the submission | PRM-APR-05 | TL (own tower) | 200 | Baseline (comment: PD-21) |
| EP-APR-05 | GET | `/innovations/{id}/approvals` | Approval history of an innovation | PRM-APR-07 | TL (own tower), EMP (own); others **Provisional (PD-30)** | 200 | Baseline for TL and EMP |

Opening a submission for review uses EP-INV-03 (PRM-APR-02).

### 7.3 Pending Approvals (EP-APR-01)

Lists innovations of the Tower Lead's tower that are `SUBMITTED` and have no decision for the current `submissionVersion` (FR-APR-001).

| Query Parameter | Meaning |
|---|---|
| `page`, `pageSize` | Paging |
| `sort` | `submittedAt` (default, oldest first, **Proposed**), `title`, `priority` |
| `towerId` | Only for roles that see several towers. **Provisional (PD-06)**: no such role is allowed yet. |

Each item: `innovationCode`, `title`, `submittedBy`, `submittedAt`, `submissionVersion`, `tower`, `priority`.

### 7.4 Decide on a Submission (EP-APR-02, 03, 04)

All three endpoints use the same request. Headers: `Idempotency-Key` (required).

| Field | Type | Required | Rules |
|---|---|---|---|
| `submissionVersion` | integer | Yes | Must equal the innovation's current `submissionVersion`. Protects against deciding on a version that changed (FR-APR-010). |
| `comment` | string | No | Up to 1000 characters (matches `Approval_History.Comment`). **Provisional (PD-21):** the matrix grants the Tower Lead no right to enter a comment yet (PRM-APR-06 is "?"). A request that contains `comment` is refused with 403 `FEATURE_NOT_ENABLED` until PD-21 is decided. Whether the comment will be **required** for reject and request modification is part of PD-21. |

```json
{ "submissionVersion": 1 }
```

**Server actions (one transaction):**

1. Check permission (Tower Lead) and scope (the innovation's tower).
2. Check the status is `SUBMITTED` and that `submissionVersion` matches, and that no decision exists for that version.
3. Write the `Approval_History` row (decision, decision maker, role, time).
4. Change the status as in Section 6.2.
5. Write the status history and audit entries.
6. Save the event `InnovationApproved`, `InnovationRejected`, or `ModificationRequested`.

| Endpoint | Decision stored | New status | Effect |
|---|---|---|---|
| EP-APR-02 approve | `APPROVED` | `APPROVED` | Innovation becomes available for assignment (FR-APR-005). |
| EP-APR-03 reject | `REJECTED` | `REJECTED` | Review closes; the employee sees the decision (FR-APR-006). What the employee can do next is pending (PD-07). |
| EP-APR-04 request-modification | `MODIFICATION_REQUESTED` | `MODIFICATION_REQUESTED` | Innovation returns to the employee, who can change and resubmit (FR-APR-007, EP-INV-04 and EP-INV-05). |

**Response 200**

```json
{
  "data": {
    "innovation": {
      "innovationCode": "INV-1001",
      "status": { "code": "APPROVED", "name": "Approved" },
      "submissionVersion": 1
    },
    "decision": {
      "decision": "APPROVED",
      "submissionVersion": 1,
      "decidedBy": { "employeeId": 2001, "fullName": "Tower Lead QA" },
      "decidedByRole": "TOWER_LEAD",
      "decidedAt": "2026-12-02T10:15:00Z",
      "comment": null
    }
  }
}
```

**Errors**

| Status | Code | When |
|---|---|---|
| 403 | `ACCESS_DENIED` | The caller is not a Tower Lead, or holds no decision permission. |
| 403 | `FEATURE_NOT_ENABLED` | `comment` is sent before PD-21 is decided. |
| 404 | `RESOURCE_NOT_FOUND` | The innovation does not exist or is outside the caller's tower. |
| 409 | `CONFLICT_ALREADY_DECIDED` | A decision already exists for this version (including a double click or a second Tower Lead). The response states the existing decision. |
| 409 | `STALE_SUBMISSION_VERSION` | `submissionVersion` is not the current version. |
| 409 | `INVALID_STATUS_TRANSITION` | The innovation is not `SUBMITTED`. |
| 409 | `BUSINESS_RULE_VIOLATION` | **Provisional (PD-47):** a conflict-of-interest rule, once decided (for example, a Tower Lead deciding on their own submission). |
| 422 | `VALIDATION_FAILED` | `submissionVersion` missing or not a whole number. |

### 7.5 Approval History (EP-APR-05)

Returns the decisions of an innovation in time order: `decision`, `submissionVersion`, `decidedBy`, `decidedByRole`, `decidedAt`, and `comment` (**Provisional, PD-21**).

| Role | Access | Status |
|---|---|---|
| Tower Lead | Own tower | PRM-APR-07 ✔† |
| Employee | Own submissions (the employee sees the decision, FR-APR-006) | PRM-APR-07 ✔† |
| Super Admin, Innovation Manager, Project Manager, Management | Not allowed until decided | Pending (PD-30) |

Whether an Employee can read the **comment** is part of PD-21 and PD-30.

---

## 8. Assignment APIs (with Target Date and Extension)

*Source: FR-ASN-001 to FR-ASN-008; FR-DLN-001 to FR-DLN-008; PRM-ASN-01, 02; PRM-DLN-01 to 03; RULE-ASN-01 to 12; RULE-DLN-01 to 16; `database_design.md` §8, §9.3, §9.4*
*Owning services: Assignment Management (APP-07); Deadline Management (APP-08)*

The target date and extension endpoints are placed here because the assignment sets the date (FR-ASN-005) and the date drives the reminders.

### 8.1 Assignment Resource

| Field | Type | Source |
|---|---|---|
| `assignmentId` | integer | `Innovation_Assignments.AssignmentId` |
| `assigneeType` | string | `EMPLOYEE` or `TEAM` |
| `assignee` | object or null | `{ employeeId, fullName }` when the type is `EMPLOYEE` |
| `team` | object or null | `{ teamId, teamName }` when the type is `TEAM` (**Provisional, PD-17**) |
| `assignedBy` | object | `{ employeeId, fullName }` |
| `assignedByRole` | string | Role code used (GAR-11) |
| `assignedAt` | timestamp | Start of the reminder schedule when "Day n" counts from assignment (A-12; PD-29) |
| `isCurrent` | boolean | Only one current assignment per innovation (`database_design.md` A-108) |
| `endedAt`, `endReason` | timestamp, string | `REASSIGNED`, `COMPLETED`, `CANCELLED`, or `USER_DEACTIVATED` |
| `previousAssignmentId` | integer or null | The assignment this one replaced |

### 8.2 Endpoints

| ID | Method | Path | Purpose | Permission | Roles (scope) | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-ASN-01 | POST | `/innovations/{id}/assign` | Assign an approved innovation | PRM-ASN-01 | No role until PD-06 is decided | 200 | **Provisional / disabled (PD-06, PD-17, PD-98)** |
| EP-ASN-02 | POST | `/innovations/{id}/reassign` | Change the assignee | PRM-ASN-02 | None until PD-06 | 200 | **Provisional (PD-06, PD-12)** |
| EP-ASN-03 | GET | `/innovations/{id}/assignments` | Assignment history | PRM-SUB-05 | As EP-INV-03 | 200 | Baseline |
| EP-ASN-04 | PUT | `/innovations/{id}/target-date` | Set or adjust the target date | PRM-DLN-01 | None until PD-06 | 200 | **Provisional (PD-06, PD-25)** |
| EP-ASN-05 | GET | `/innovations/{id}/deadline-history` | Every target date set or changed | PRM-SUB-05 | As EP-INV-03 | 200 | Baseline |
| EP-ASN-06 | POST | `/innovations/{id}/extension-requests` | Request a deadline extension | PRM-DLN-02 | EMP (assigned) | 201 | Baseline for the request; rules **Provisional (PD-11)** |
| EP-ASN-07 | GET | `/innovations/{id}/extension-requests` | List extension requests | PRM-SUB-05 | As EP-INV-03 | 200 | Baseline |
| EP-ASN-08 | POST | `/extension-requests/{requestId}/approve` | Approve an extension | PRM-DLN-03 | None until PD-11 | 200 | **Provisional (PD-11)** |
| EP-ASN-09 | POST | `/extension-requests/{requestId}/reject` | Reject an extension | PRM-DLN-03 | None until PD-11 | 200 | **Provisional (PD-11)** |
| EP-ASN-10 | POST | `/extension-requests/{requestId}/withdraw` | Withdraw own pending request | PRM-DLN-02 | EMP (own request) | 200 | **Provisional (PD-11)** |
| EP-ASN-11 | PUT | `/innovations/{id}/project-managers` | Link Project Managers to an innovation | None | None until PD-46 | 200 | **Provisional (PD-46)** |
| EP-ASN-12 | GET | `/employees/lookup` | Find assignable employees (no contact data) | New permission needed | TL (proposed) | 200 | **Provisional (PD-99)** |
| EP-ASN-13 | GET | `/teams` | List teams that can be assigned | New permission needed | TL (proposed) | 200 | **Provisional (PD-17, PD-99)** |

### 8.3 Assign an Innovation (EP-ASN-01)

*FR-ASN-001 to FR-ASN-005, RULE-ASN-01 to 07*

Header: `Idempotency-Key` (required).

| Field | Type | Required | Rules |
|---|---|---|---|
| `assigneeType` | string | Yes | `EMPLOYEE`. `TEAM` is **Provisional (PD-17)** and refused with `FEATURE_NOT_ENABLED` until decided. |
| `assigneeEmployeeId` | integer | When type is `EMPLOYEE` | Must be an **active** user (RULE-ASN-05). |
| `assigneeTeamId` | integer | When type is `TEAM` | Provisional (PD-17). |
| `targetCompletionDate` | date | Yes | **Provisional (PD-06, PD-98).** Valid calendar date (FR-DLN-002). Whether a past date is allowed, a maximum duration, and the cut-off time are pending (PD-25, PD-52). |

Exactly one assignee field must be given, matching `assigneeType`.

```json
{
  "assigneeType": "EMPLOYEE",
  "assigneeEmployeeId": 1077,
  "targetCompletionDate": "2026-12-20"
}
```

**Why the date is shown in this proposed request.** RULE-DLN-01 requires a target date for an assigned innovation, and FR-ASN-005 expects it at assignment. However, the PDF does not identify who performs either action. The request shape is illustrative only; the endpoint stays disabled until PD-06 and PD-98 are resolved. If another role sets the date separately, the contract must be updated.

**Server actions (one transaction):**

1. Check the approved permission and scope after PD-06 is resolved. Until then, reject the operation as disabled.
2. Check the innovation status is `APPROVED` (RULE-APR-03).
3. Check the assignee is active. Policy points for the open rules: same tower (PD-51); assignee equal to submitter or approver (PD-47).
4. Create the `Innovation_Assignments` row (`IsCurrent = 1`, assigner, role, time).
5. Write the first `Innovation_Deadline_History` row (`ChangeType = INITIAL`) and set `TargetCompletionDate`.
6. Set the status to `ASSIGNED`. Write status history and audit entries.
7. Save the events `InnovationAssigned` and `DeadlineSet`.

The Notification Engine then creates the planned notifications from the reminder rules (A-70, AD-06). This happens **after** the response. The response says so in `meta.notes`.

**Response 200**

```json
{
  "data": {
    "innovationCode": "INV-1001",
    "status": { "code": "ASSIGNED", "name": "Assigned" },
    "targetCompletionDate": "2026-12-20",
    "currentAssignment": {
      "assignmentId": 7001,
      "assigneeType": "EMPLOYEE",
      "assignee": { "employeeId": 1077, "fullName": "Employee B" },
      "assignedBy": { "employeeId": 2001, "fullName": "Tower Lead QA" },
      "assignedAt": "2026-12-03T08:00:00Z",
      "isCurrent": true
    }
  },
  "meta": { "notes": ["The reminder schedule is created by the Notification Engine after this call."] }
}
```

**Errors:** 403 `ACCESS_DENIED`, 403 `FEATURE_NOT_ENABLED` (team assignment), 404, 409 `INVALID_STATUS_TRANSITION` (not approved), 409 `BUSINESS_RULE_VIOLATION` (for example, assignee inactive, or an open innovation already assigned), 412/428 if `If-Match` is used, 422 `VALIDATION_FAILED` (bad date, missing or conflicting assignee fields).

### 8.4 Change an Assignment (EP-ASN-02)

*FR-ASN-006, RULE-ASN-03, RULE-ASN-06, RULE-ASN-08; Provisional (PD-06, PD-12)*

The matrix grants this to no role (PRM-ASN-02 is "?" for the Innovation Manager and Tower Lead). The endpoint stays disabled until PD-06 names the role.

| Field | Type | Required | Rules |
|---|---|---|---|
| `assigneeType`, `assigneeEmployeeId`, `assigneeTeamId` | as EP-ASN-01 | Yes | Same rules. The new assignee must differ from the current one. |
| `reason` | string | No | Up to 500 characters. |

Server actions: end the current assignment (`EndReason = REASSIGNED`), create the new current assignment with `PreviousAssignmentId`, write audit entries, and save the event `AssignmentChanged`. The status does not change. **What happens to the reminders that are already planned is open (PD-12)**: the event is saved, and the policy point decides the action.

Allowed while the innovation is `ASSIGNED` or `IN_PROGRESS`. Errors as EP-ASN-01.

### 8.5 Set or Adjust the Target Date (EP-ASN-04)

*FR-DLN-001, FR-DLN-002, FR-DLN-008, RULE-DLN-06, RULE-DLN-09, RULE-DLN-11; Provisional (PD-06, PD-25)*

Required header: `If-Match`.

| Field | Type | Required | Rules |
|---|---|---|---|
| `targetCompletionDate` | date | Yes | Valid calendar date. Date rules are pending (PD-25, PD-52). |
| `reason` | string | No | Up to 500 characters. |

Server actions: update `TargetCompletionDate`; write an `Innovation_Deadline_History` row with `ChangeType = ADJUSTMENT` (previous date kept, FR-DLN-007); clear the overdue marker if the new date is in the future; save the event `DeadlineSet`. Later reminders and escalation checks use the new date (FR-DLN-008). The treatment of reminders already sent or planned is open (PD-12).

### 8.6 Extension Requests (EP-ASN-06 to EP-ASN-10)

*FR-DLN-006, FR-DLN-007, RULE-DLN-05, RULE-DLN-07, RULE-DLN-08, RULE-DLN-14; `database_design.md` §9.4*

**Create a request** (`POST /innovations/{id}/extension-requests`). Header: `Idempotency-Key`.

| Field | Type | Required | Rules |
|---|---|---|---|
| `requestedTargetDate` | date | Yes | Valid date, later than the current `targetCompletionDate`. |
| `reason` | string | No | Up to 1000 characters. Whether it is required is pending (PD-11). |

Rules: the caller is the current assignee (RULE-DLN-07); the innovation is not `COMPLETED`; there is **no other `PENDING` request** for the innovation (**Proposed**, API-A-05, so that the pending-extension check of PDF §5.3(d) has a clear answer). The number of allowed extensions is pending (PD-11).

**Response 201** (`Location` points to the new request)

```json
{
  "data": {
    "extensionRequestId": 9001,
    "innovationCode": "INV-1001",
    "requestedBy": { "employeeId": 1077, "fullName": "Employee B" },
    "requestedAt": "2026-12-15T07:00:00Z",
    "currentTargetDate": "2026-12-20",
    "requestedTargetDate": "2026-12-31",
    "reason": "Waiting for test environment access.",
    "status": "PENDING",
    "decidedBy": null,
    "decidedAt": null,
    "decisionComment": null
  }
}
```

The event `ExtensionRequested` is saved. The Notification Engine's pending-extension check (PDF §5.3 check d) reads the new `PENDING` request (FR-DLN-006).

**Decide a request** (`approve`, `reject`). **Provisional (PD-11):** who decides is not defined, so the matrix grants it to no role. Body: `decisionComment` (string, up to 1000 characters, optional).

| Endpoint | Request status | Effect |
|---|---|---|
| approve | `PENDING` → `APPROVED` | The target date becomes `requestedTargetDate`. A `Innovation_Deadline_History` row is written (`ChangeType = EXTENSION`, linked to the request). The overdue marker is cleared if the new date is in the future (FR-DLN-005). Event `DeadlineExtended`. |
| reject | `PENDING` → `REJECTED` | The date does not change. Event `ExtensionDecided`. |

**Withdraw** (`POST .../withdraw`): the requester changes a `PENDING` request to `WITHDRAWN`. **Provisional (PD-11).**

**Errors (all of the group):** 403, 404, 409 `BUSINESS_RULE_VIOLATION` (a pending request already exists; request not `PENDING`), 409 `INVALID_STATUS_TRANSITION`, 422.

### 8.7 Assignment and Deadline History (EP-ASN-03, EP-ASN-05)

Both are read-only lists in time order. Assignment history shows the fields of Section 8.1. Deadline history shows `previousTargetDate`, `newTargetDate`, `changeType` (`INITIAL`, `EXTENSION`, `ADJUSTMENT`), `changedBy`, `changedAt`, and `reason`. They follow the access rule of the innovation (PRM-SUB-05).

### 8.8 Project Manager Link (EP-ASN-11)

*PD-46; `database_design.md` §8.5.* The Project Manager's scope "assigned" needs a link between the innovation and the Project Manager. How the link is created is not defined, and no permission exists. The endpoint is documented so the contract is ready. It is disabled until PD-46 decides who creates the link.

Body: `{ "projectManagerEmployeeIds": [3001, 3002] }`. The list replaces the current set. Each ID must be an active user with the role `PROJECT_MANAGER`.

### 8.9 Assignee and Team Lookup (EP-ASN-12, EP-ASN-13)

The Tower Lead needs to choose an assignee, but the matrix has no permission for listing employees or teams (Section 4.7, gap 2). These two read-only lookups are **Derived** and need a **new permission** (PD-99).

- `GET /employees/lookup?q=&towerId=` returns active employees: `employeeId`, `fullName`, `tower`. It returns **no** contact details, e-mail address, or phone number (NFR-PRV-005). Whether the assignee must be in the same tower is open (PD-51), so the filter is optional.
- `GET /teams` lists active teams: `teamId`, `teamName`, `tower`, `memberCount`. **Provisional (PD-17).**

---

## 9. Progress Tracking APIs

*Source: FR-PRG-001 to FR-PRG-011; PRM-PRG-01 to 04; RULE-PRG-01 to 12; RULE-CMP-01 onward; `database_design.md` §9.1, §9.2*
*Owning service: Progress Tracking (APP-09)*

### 9.1 Principles

| Principle | Source |
|---|---|
| Only the assignee updates progress. Others can view it. | FR-PRG-004; RULE-PRG-01 |
| Every update is a **new record**. Earlier updates are never overwritten. | FR-PRG-003; RULE-PRG-06 |
| Progress is a whole number from 0 to 100. | FR-PRG-005; RULE-PRG-05 |
| The date and time of the latest update are stored for the pre-send check (b). | FR-PRG-006; RULE-PRG-07 |
| Reaching 100% does not complete the innovation. Completion needs the manager's verification. | RULE-PRG-08 |
| Progress updates are accepted while the innovation is overdue, until it is completed. | RULE-PRG-09 |
| On completion, all pending reminders and escalations are cancelled. | FR-NTF-015; RULE-CAN-01 |

### 9.2 Endpoints

| ID | Method | Path | Purpose | Permission | Roles (scope) | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-PRG-01 | POST | `/innovations/{id}/updates` | Update progress | PRM-PRG-01 | EMP (assigned) | 200 | Baseline (content rules: PD-23) |
| EP-PRG-02 | GET | `/innovations/{id}/updates` | Progress history | PRM-PRG-04 | IM (all), TL (own tower), EMP (own), PM (assigned) | 200 | Baseline |
| EP-PRG-03 | POST | `/innovations/{id}/submit-for-review` | Submit the completed work | PRM-PRG-02 | EMP (assigned) | 200 | Baseline (100% rule: PD-23) |
| EP-PRG-04 | POST | `/innovations/{id}/complete` | Verify and mark Completed | PRM-PRG-03 | None until PD-06 | 200 | **Provisional (PD-06)** |
| EP-PRG-05 | POST | `/innovations/{id}/return-for-rework` | Return unsatisfactory work to the employee | PRM-PRG-03 | None until PD-06 and PD-08 | 200 | **Provisional (PD-06, PD-08)** |
| EP-PRG-06 | GET | `/innovations/{id}/final-reviews` | Submissions for review and their outcomes | PRM-PRG-04 | As EP-PRG-02 | 200 | Baseline |

### 9.3 Update Progress (EP-PRG-01)

Header: `Idempotency-Key` (required).

| Field | Type | Required | Rules |
|---|---|---|---|
| `progressPercent` | integer | Yes | 0 to 100. |
| `comment` | string | No | Up to 1000 characters. Whether a comment or an attachment is allowed or required is pending (PD-23). |

```json
{ "progressPercent": 40, "comment": "Test generation module designed." }
```

**Checks:** the caller is the **current assignee** (individual assignment). For a team assignment, who may update is open (PD-17), so the endpoint refuses it with 403 `FEATURE_NOT_ENABLED`. The innovation status must be `ASSIGNED` or `IN_PROGRESS`; an `isOverdue` innovation is accepted (RULE-PRG-09). The value is validated as 0 to 100 and nothing else is enforced: whether progress may decrease and how often updates are expected are pending (PD-23).

**Server actions (one transaction):** write an `Innovation_Updates` row (with the current assignment); set `ProgressPercent` and `LastProgressUpdateAt` on the innovation; on the first update move the status from `ASSIGNED` to `IN_PROGRESS`; write status history and audit entries; save the event `ProgressUpdated`.

**Response 200**

```json
{
  "data": {
    "update": {
      "updateId": 880001,
      "progressPercent": 40,
      "comment": "Test generation module designed.",
      "updatedBy": { "employeeId": 1077, "fullName": "Employee B" },
      "updatedAt": "2026-12-08T11:20:00Z"
    },
    "innovation": {
      "innovationCode": "INV-1001",
      "status": { "code": "IN_PROGRESS", "name": "In Progress" },
      "progressPercent": 40,
      "lastProgressUpdateAt": "2026-12-08T11:20:00Z"
    }
  }
}
```

**Errors:** 403, 404, 409 `INVALID_STATUS_TRANSITION` (for example, innovation already `COMPLETED` or in review), 422 `VALIDATION_FAILED` (value outside 0 to 100, not a whole number), 429.

### 9.4 Progress History (EP-PRG-02)

Newest first by default. Items: `updateId`, `progressPercent`, `comment`, `updatedBy`, `updatedAt`. Paged (Section 5.7).

### 9.5 Submit for Review (EP-PRG-03)

*FR-PRG-007, RULE-CMP-01*

Header: `Idempotency-Key`.

| Field | Type | Required | Rules |
|---|---|---|---|
| `evidenceNote` | string | No | Up to 1000 characters. Evidence needed for completion is pending (PD-53). |

Checks: the caller is the current assignee; the status is `IN_PROGRESS`. Whether progress must be 100% first is pending (PD-23): until decided the API does **not** require it.

Server actions: create a `Final_Reviews` row (next `ReviewCycle`, submitter, time); set the status to `SUBMITTED_FOR_REVIEW` and `SubmittedForReviewAt`; write history and audit entries; save the event `SubmittedForReview`. Who is informed (the reviewer) is pending (PD-28).

**Response 200:** the updated innovation. **Errors:** 403, 404, 409 `INVALID_STATUS_TRANSITION`, 422.

### 9.6 Final Review: Complete (EP-PRG-04)

*FR-PRG-008, RULE-CMP-06; Provisional (PD-06)*

PRM-PRG-03 is "?" for every role. Until PD-06 names the role (the PDF says only "the manager"), no one can complete an innovation through the API.

Header: `Idempotency-Key`.

| Field | Type | Required | Rules |
|---|---|---|---|
| `reviewComment` | string | No | Up to 1000 characters. Evidence or criteria required to complete: PD-53. |

Checks: permission (once granted), scope, status `SUBMITTED_FOR_REVIEW`.

Server actions: complete the open `Final_Reviews` row (`Outcome = VERIFIED`, reviewer, role, time); set the status to `COMPLETED`, `CompletedAt`, and `VerifiedBy`; clear the overdue marker; write history and audit entries; save the event `InnovationCompleted`. **That event cancels every pending reminder and escalation** (FR-NTF-015, FR-ESC-006, RULE-CAN-01). This is done by the Notification Engine after the response.

**Response 200:** the updated innovation with `status.code = COMPLETED`. **Errors:** 403, 404, 409 `INVALID_STATUS_TRANSITION`.

### 9.7 Final Review: Return for Rework (EP-PRG-05)

*FR-PRG-009, PD-08. Provisional.* The PDF does not say whether the manager can return unsatisfactory work, or with which status. The endpoint is documented so the contract is ready. It is refused with 403 `FEATURE_NOT_ENABLED` until PD-08 (and PD-06) are decided.

Body: `reviewComment` (string, up to 1000 characters). Whether it is required is part of PD-08. Indicative effect: `Final_Reviews.Outcome = NOT_SATISFACTORY`; status returns to `IN_PROGRESS`.

### 9.8 Final Review History (EP-PRG-06)

Lists each review cycle: `reviewCycle`, `submittedBy`, `submittedForReviewAt`, `reviewedBy`, `reviewedAt`, `outcome` (`VERIFIED`, `NOT_SATISFACTORY`), `reviewComment`, `evidenceNote`.

---

## 10. Notification APIs

*Source: FR-NTF-001 to FR-NTF-018; FR-ESC-001 to FR-ESC-010; FR-RPT-008 to FR-RPT-011; PRM-NTF-01 to 06; PRM-ESC-01 to 03; `notification_workflow.md`; `escalation_workflow.md`; `database_design.md` §10, §11*
*Owning components: Notification Engine configuration and history (NE-02, NE-04, NE-10); Provider Callback Endpoint (APP-14)*

### 10.1 What the Notification APIs Do and Do Not Do

| Topic | Position | Source |
|---|---|---|
| Sending | **No endpoint sends a notification.** Messages are sent only by the Notification Engine, in the background, from events and the stored schedule. A user does not need to be logged in (FR-NTF-003). | PDF §5.4; AD-06, AD-07 |
| Configuration | The Super Admin configures reminder rules, escalation steps, and templates through the API. | FR-NTF-007, FR-ESC-004 |
| History | Users read the notification history through the API. | FR-RPT-008 |
| Escalation rules | An escalation is a **step of kind `ESCALATION`** inside a reminder rule (`database_design.md` A-100). There is no separate escalation-rule endpoint. PRM-ESC-01 and PRM-NTF-01 use the same endpoints. | A-100; PD-27 |
| Overdue list | Use `GET /innovations?overdue=true` (EP-INV-02) or the overdue report (EP-RPT-05). | FR-ESC-008 |
| Contact data | Phone numbers and e-mail addresses are **never** returned in notification history. Only a masked value is shown. | `database_design.md` A-103; NFR-PRV-005 |
| Message text | The history stores the template and key values, not the full message. Whether to store the full text is open (PD-75). | A-103; PD-75 |
| Secrets | Provider credentials are never set or read through the API (Section 15.7). | NFR-SEC-009, NFR-SEC-012 |

### 10.2 Endpoints

| ID | Method | Path | Purpose | Permission | Roles (scope) | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-NTF-01 | GET | `/notifications` | Notification history | PRM-NTF-05 | EMP (own). Others: **Provisional (PD-30)**. | 200 | Baseline for EMP |
| EP-NTF-02 | GET | `/notifications/{notificationId}` | One notification record | PRM-NTF-05 | As EP-NTF-01 | 200 | Baseline for EMP |
| EP-NTF-03 | GET | `/reminder-rules` | List reminder rule sets | PRM-NTF-01 | SA | 200 | Baseline |
| EP-NTF-04 | POST | `/reminder-rules` | Create a rule set | PRM-NTF-01, PRM-ESC-01 | SA | 201 | Baseline (scope options: **PD-29**) |
| EP-NTF-05 | GET | `/reminder-rules/{ruleId}` | Get a rule set with its steps | PRM-NTF-01 | SA | 200 | Baseline |
| EP-NTF-06 | PUT | `/reminder-rules/{ruleId}` | Change a rule set and its steps | PRM-NTF-01, PRM-ESC-01 | SA | 200 | Baseline (effect on planned notifications: **PD-73**) |
| EP-NTF-07 | POST | `/reminder-rules/{ruleId}/activate` | Activate a rule set | PRM-NTF-01 | SA | 200 | Baseline |
| EP-NTF-08 | POST | `/reminder-rules/{ruleId}/deactivate` | Deactivate a rule set | PRM-NTF-01 | SA | 200 | Baseline |
| EP-NTF-09 | GET | `/notification-templates` | List message templates | PRM-NTF-02 | SA | 200 | **Provisional (PD-28)** |
| EP-NTF-10 | POST | `/notification-templates` | Create a template | PRM-NTF-02 | SA | 201 | **Provisional (PD-28, PD-65)** |
| EP-NTF-11 | PUT | `/notification-templates/{templateId}` | Change a template (including `isActive`) | PRM-NTF-02 | SA | 200 | **Provisional (PD-28, PD-65)** |
| EP-NTF-12 | GET | `/notification-types` | List notification types | PRM-TWR-01 style (any logged-in user) | All | 200 | Baseline |
| EP-NTF-13 | GET | `/notification-channels` | List the three channels | Any logged-in user | All | 200 | Baseline |
| EP-NTF-14 | GET | `/escalations` | Escalation history in the caller's scope | PRM-ESC-03 | EMP (own). Others: **Provisional (PD-30)**. | 200 | Baseline for EMP |
| EP-NTF-15 | GET | `/innovations/{id}/escalations` | Escalations of one innovation | PRM-ESC-03 | As EP-NTF-14 | 200 | Baseline for EMP |
| EP-NTF-16 | POST | `/integrations/callbacks/{channelCode}` | Provider delivery-status callback | None (provider verification) | External provider | 200 | **Provisional (PD-62, PD-65, PD-15)** |

> EP-NTF-12 and EP-NTF-13 are reference lists needed by the configuration screens and are readable by any logged-in user, like the tower list (PRM-TWR-01). **Derived.**

### 10.3 Notification History (EP-NTF-01, EP-NTF-02)

*FR-RPT-008 to FR-RPT-011; A-13 (history shows the notification log)*

The list shows records from `Notification_Logs`, **newest first** (FR-RPT-008). An Employee sees only notifications **sent to them** (PRM-NTF-05). What other roles can see is open (PRM-NTF-06, PD-30), so they receive 403 until it is decided.

| Query Parameter | Type | Meaning |
|---|---|---|
| `innovationCode` | string | Notifications about one innovation. |
| `channelCode` | string | `WHATSAPP`, `EMAIL`, or `PHONE`. |
| `typeCode` | string | Notification type code (EP-NTF-12). |
| `outcome` | string | `ACCEPTED`, `DELIVERED`, `FAILED`, `SKIPPED`, `CANCELLED`. |
| `from`, `to` | timestamp | Range on the attempt time. |
| `recipientEmployeeId` | integer | **Provisional (PD-30):** only for roles allowed to see other users' history. |
| `page`, `pageSize`, `sort` | — | Section 5.7. Sort fields: `attemptedAt` (default `-attemptedAt`), `outcome`. |

**Each item**

```json
{
  "notificationId": 123456,
  "innovationCode": "INV-1001",
  "type": { "code": "PROGRESS_REMINDER", "name": "Progress Reminder" },
  "channel": { "code": "WHATSAPP", "name": "WhatsApp" },
  "outcome": "DELIVERED",
  "reasonCode": null,
  "attemptNumber": 1,
  "attemptedAt": "2026-12-04T09:00:00Z",
  "contactMasked": "+91******210",
  "providerStatus": null
}
```

| Rule | Detail |
|---|---|
| Hidden fields | `ProviderMessageId`, `ErrorCode`, and `ErrorMessage` are **not** returned to an Employee. They are internal (support and monitoring). Who may see them is part of PD-30. |
| `providerStatus` | Present only if the level of delivery tracking is decided (PD-62). Otherwise `null`. |
| After completion | Records stay available after the innovation is completed (FR-RPT-011). The retention period is pending (PD-19). |
| Type codes | The list of type codes is **Provisional (PD-28)**. The PDF names nine types in §5.2: Assignment Confirmation, Progress Reminder, Follow-up Reminder, Progress Update Request, Formal Reminder, Personal Follow-up, Final Reminder, Deadline Notification (manager alert), Overdue Escalation. |

**Errors:** 400 `INVALID_QUERY_PARAMETER`, 401, 403, 404 (single record outside scope), 429.

### 10.4 Reminder Rules (EP-NTF-03 to EP-NTF-08)

*FR-NTF-007 to FR-NTF-010; FR-ESC-003, FR-ESC-004; PRM-NTF-01; PRM-ESC-01; `database_design.md` §10.3 to §10.5*

A **reminder rule** is a named set of **steps**. Each step says when a notification is sent, what type it is, who receives it, and by which channels. The PDF §5.2 schedule is an **example only**. The administrator must be able to change intervals and escalation rules (PDF §5.2, FR-NTF-007).

**Rule resource**

| Field | Type | Required | Source | Rules |
|---|---|---|---|---|
| `ruleId` | integer | Server | `ReminderRuleId` | |
| `ruleName` | string | Yes | `RuleName` | 1 to 150 characters. Unique. |
| `description` | string | No | `Description` | Up to 500 characters. |
| `scopeType` | string | Yes | `ScopeType` | `GLOBAL` (baseline). `TOWER` and `PRIORITY` are **Provisional (PD-29)**. |
| `towerId` | integer | When `TOWER` | `TowerId` | Provisional (PD-29). |
| `priorityCode` | string | When `PRIORITY` | `PriorityId` | Provisional (PD-29, PD-05). |
| `validFrom`, `validTo` | date | No | `ValidFrom`, `ValidTo` | `validTo` not before `validFrom`. |
| `isActive` | boolean | No | `IsActive` | Default `true`. |
| `steps` | array | Yes | `Reminder_Rule_Steps` | At least one step. |

**Step**

| Field | Type | Required | Rules |
|---|---|---|---|
| `stepNumber` | integer | Yes | Unique and ascending within the rule. |
| `offsetBasis` | string | Yes | `FROM_ASSIGNMENT`, `BEFORE_DEADLINE`, or `AFTER_DEADLINE`. |
| `dayOffset` | integer | Yes | Number of days from the basis. Whether "Day 1" means offset 0 or 1, and how weekends and holidays count, are open (PD-29). |
| `notificationTypeCode` | string | Yes | A code from EP-NTF-12. |
| `stepKind` | string | Yes | `REMINDER`, `MANAGER_ALERT`, or `ESCALATION`. |
| `recipientType` | string | Yes | `ASSIGNEE`, `MANAGER`, or `ASSIGNEE_AND_MANAGER`. **Provisional (PD-06):** which role "manager" means is not decided. A rule may be saved, but a step with a manager recipient cannot be delivered until PD-06 is decided. |
| `escalationLevel` | integer | When `ESCALATION` | **Provisional (PD-27):** whether levels exist and whether escalation repeats are open. |
| `channels` | array of strings | Yes | One or more of `WHATSAPP`, `EMAIL`, `PHONE` (a step can use several, as Day 14 in the PDF). |
| `isActive` | boolean | No | Default `true`. |

**Illustrative request** (a shortened shape only; **not an approved schedule**)

```json
{
  "ruleName": "Default follow-up (illustration)",
  "scopeType": "GLOBAL",
  "steps": [
    { "stepNumber": 1, "offsetBasis": "FROM_ASSIGNMENT", "dayOffset": 0,
      "notificationTypeCode": "ASSIGNMENT_CONFIRMATION", "stepKind": "REMINDER",
      "recipientType": "ASSIGNEE", "channels": ["WHATSAPP"] },
    { "stepNumber": 2, "offsetBasis": "BEFORE_DEADLINE", "dayOffset": 1,
      "notificationTypeCode": "FINAL_REMINDER", "stepKind": "REMINDER",
      "recipientType": "ASSIGNEE", "channels": ["WHATSAPP", "EMAIL"] },
    { "stepNumber": 3, "offsetBasis": "AFTER_DEADLINE", "dayOffset": 1,
      "notificationTypeCode": "OVERDUE_ESCALATION", "stepKind": "ESCALATION",
      "recipientType": "ASSIGNEE_AND_MANAGER", "channels": ["EMAIL"] }
  ]
}
```

**Behaviour**

| Item | Behaviour |
|---|---|
| Create (EP-NTF-04) | `201`, `Location` set. The rule applies to **new** assignments from the time it is active. |
| Change (EP-NTF-06) | `PUT` replaces the rule and its steps as one unit. Header `If-Match` required. What happens to notifications **already planned** for existing assignments is open (PD-73). The response `meta.notes` states that existing planned notifications follow the policy point. |
| Activate and deactivate | Rule sets and steps are never deleted (`database_design.md` A-95). They are deactivated. |
| Which rule applies | When several active rules could apply, the most specific scope is used. This priority order is **Proposed** (API-A-07) and depends on PD-29. |
| Validation | Every step needs a valid type, at least one channel, and a valid offset. A step of kind `ESCALATION` must not use `BEFORE_DEADLINE`. A `MANAGER_ALERT` step must not use `FROM_ASSIGNMENT` before the deadline logic is confirmed. (**Proposed**, API-A-08.) |
| Audit | Every change is recorded in the audit log (GAR-09, FR-AUD-001). |

**Errors:** 403, 404, 409 `DUPLICATE_RESOURCE` (rule name exists), 412, 428, 422 `VALIDATION_FAILED`.

### 10.5 Notification Templates (EP-NTF-09 to EP-NTF-11)

*FR-NTF-011; PRM-NTF-02; RULE-REM-11; `database_design.md` §10.6. **Provisional (PD-28, PD-65):** message content, language, the phone-call script, and WhatsApp template approval are not decided.*

| Field | Type | Required | Rules |
|---|---|---|---|
| `templateId` | integer | Server | |
| `notificationTypeCode` | string | Yes | From EP-NTF-12. |
| `channelCode` | string | Yes | From EP-NTF-13. |
| `languageCode` | string | Yes | Up to 10 characters (for example `en`). Languages in scope: PD-04, PD-28. |
| `subject` | string | For `EMAIL` | Up to 200 characters. |
| `bodyText` | string | Yes | Up to 2000 characters. May contain **only** the placeholders for Innovation ID, title, deadline, and required action (RULE-REM-11, NFR-PRV-005). Any other placeholder is refused with 422. |
| `externalTemplateName` | string | For `WHATSAPP` | Up to 100 characters. Name of the template approved by the provider (PD-65). |
| `externalApprovalStatus` | string | Server (read-only) | Set from the provider's approval. Not writable by the client. |
| `isActive` | boolean | No | Default `true`. |

Only one active template per type, channel, and language is allowed (**Proposed**, API-A-09). A template change does not alter notifications already sent, because the history stores the template reference and key values (A-103).

### 10.6 Reference Lists (EP-NTF-12, EP-NTF-13)

Return `typeCode`, `typeName`, `category` (`CONFIRMATION`, `REMINDER`, `MANAGER_ALERT`, `ESCALATION`, and others once decided) for types, and `channelCode` (`WHATSAPP`, `EMAIL`, `PHONE`), `channelName` for channels. Inactive items are included with `isActive = false` for administrators only.

### 10.7 Escalation History (EP-NTF-14, EP-NTF-15)

*FR-ESC-005, FR-ESC-009; PRM-ESC-03; `database_design.md` §11.1*

| Field | Type | Source |
|---|---|---|
| `escalationLogId` | integer | `EscalationLogId` |
| `innovationCode` | string | Innovation |
| `escalationLevel` | integer or null | `EscalationLevel` (**Provisional, PD-27**) |
| `triggeredAt` | timestamp | `TriggeredAtUtc` |
| `targetDateAtTrigger` | date | `TargetDateAtTrigger` |
| `daysOverdue` | integer | `DaysOverdue` (meaning of overdue: PD-25) |
| `assignee` | object | The employee assigned at that time |
| `responsibleManager` | object or null | The manager who was notified (**Provisional, PD-06**) |
| `outcome` | string | `TRIGGERED`, `NOTIFIED`, `FAILED`, `CANCELLED` |
| `cancelReason` | string or null | For example `INNOVATION_COMPLETED` |

An Employee sees escalations of innovations **assigned to them** (PRM-ESC-03 ◐†). Other roles are refused until PD-30 is decided. Filters: `innovationCode`, `outcome`, `from`, `to`, plus paging and sorting (`triggeredAt`, default `-triggeredAt`).

### 10.8 Provider Delivery Callback (EP-NTF-16)

*AD-10, APP-14, FR-NTF-017, FR-NTF-018; `system_architecture.md` §11.3; **Provisional (PD-62, PD-65, PD-15)***

This is the **only** endpoint that accepts calls from outside the organisation's users. It exists so a provider can report whether a message was delivered, failed, or (for calls) answered. It is **not** called by the portals and does not use a user token.

| Item | Decision |
|---|---|
| Path | `POST /integrations/callbacks/{channelCode}` where `channelCode` is `WHATSAPP`, `EMAIL`, or `PHONE`. |
| Caller | The external provider only. |
| Authentication | **Provider verification** instead of a user token: a signature or shared-secret check, defined by the provider (Section 15.6). A call that fails verification gets 401 and nothing is changed. |
| Body | Provider-specific. The API contract fixes **behaviour**, not the provider's format. The adapter for each channel reads the provider's format (AD-09). |
| Matching | The call is matched to a notification by the provider's message identifier (`ProviderMessageId`). |
| Effect | Updates `ProviderStatus` and `ProviderStatusAtUtc` on the notification record, and the outcome (`DELIVERED` or `FAILED`) where the provider says so. May schedule a retry (FR-NTF-018; PD-13). |
| Repeats | The same status for the same message is processed once. Providers repeat calls, so the endpoint is safe to repeat. |
| Response | `200` with an empty body for a verified call, **including** a call about an unknown message (so the provider stops retrying; the event is logged). `401` if verification fails. `429` if the provider exceeds its limit. |
| Registration handshake | If a provider needs a verification request when the callback address is registered, a `GET` on the same path answers it. Details are provider-specific (PD-65). |
| Level of detail | Which statuses are tracked (accepted, delivered, read, answered) is open (PD-62). Email bounce handling is open (PD-62). |

---

## 11. Dashboard and Reporting APIs

*Source: FR-DSH-001 to FR-DSH-010; FR-RPT-001 to FR-RPT-007; FR-TWR-006; PRM-DSH-01 to 05; PRM-RPT-01 to 03; `database_design.md` §13*
*Owning service: Reporting (APP-10)*

### 11.1 Principles

| Principle | Source |
|---|---|
| Every dashboard and report is limited to the caller's scope. Management sees consolidated data. | FR-RPT-006; `database_design.md` §13.4 |
| Dashboards and reports are **read-only** and read from base tables and read-only views. | `database_design.md` A-105, §13.5 |
| The meaning of "Pending", "Approved", "Overdue", "performance", and the completion rate is **not decided**. The API returns each result with the definition it used, so no number is silently wrong. | PD-24, PD-25, PD-14 |
| Every response carries `meta.generatedAt`. Refresh frequency is open (PD-26). | FR-DSH-009 |
| Target response times (proposed): dashboard within 5 seconds, standard report within 30 seconds, at baseline volume. | `database_design.md` §13.6 (A-17, proposed) |
| Employee-level performance involves personal data. Who may see it is open (PD-30, PD-44). | PRM-DSH-05 |

### 11.2 Endpoints

| ID | Method | Path | Purpose | Permission | Roles (scope) | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-DSH-01 | GET | `/dashboard` | Dashboard for the caller's role | PRM-DSH-01, 02, 03 | EMP (own), TL (own tower), MGT (all). Others: **Provisional (PD-45)** | 200 | Baseline (content: PD-26) |
| EP-DSH-02 | GET | `/dashboard/tower-performance` | Tower-wise performance | PRM-DSH-04 | MGT | 200 | Baseline for MGT (measure: **PD-14**) |
| EP-DSH-03 | GET | `/dashboard/employee-performance` | Employee-wise performance | PRM-DSH-05 | MGT | 200 | Baseline for MGT (measure: **PD-14**; visibility: **PD-30, PD-44**) |
| EP-RPT-01 | GET | `/reports/innovation-statistics` | Counts by tower, status, priority | PRM-RPT-01 | MGT. Others: **Provisional (PD-45)** | 200 | Baseline for MGT (content: **PD-14**) |
| EP-RPT-02 | GET | `/reports/completion-rate` | Completion rates | PRM-RPT-01 | MGT | 200 | Baseline for MGT (formula: **PD-14**) |
| EP-RPT-03 | GET | `/reports/pending-activities` | Activities not yet completed | PRM-RPT-01 | MGT | 200 | Baseline for MGT (meaning: **PD-24**) |
| EP-RPT-04 | GET | `/reports/performance` | Performance by tower or by employee | PRM-RPT-01 | MGT | 200 | Baseline for MGT (measure: **PD-14**) |
| EP-RPT-05 | GET | `/reports/overdue` | Overdue innovations | PRM-RPT-02 | IM (all), MGT (all). Others: **Provisional (PD-45)** | 200 | Baseline (meaning: **PD-25**) |

**Export.** Every report endpoint accepts `format=csv` (or `Accept: text/csv`). **Provisional (PD-14):** PRM-RPT-03 is "?" for every role, so the server answers 403 `ACCESS_DENIED` until export is decided. No other format (spreadsheet, PDF) is proposed.

### 11.3 Common Query Parameters

| Parameter | Type | Meaning | Status |
|---|---|---|---|
| `towerId` | integer | Limit to one tower. Roles with a fixed tower scope cannot widen it. | Baseline |
| `from`, `to` | date | Period on the submission date (and on the completion date where a report says so). | **Provisional (PD-26)** |
| `statusCode`, `priorityCode` | string | Filters where the report supports them. | **Provisional (PD-14)** |
| `page`, `pageSize`, `sort` | — | List-type reports and employee-wise views. | Baseline |

### 11.4 Dashboard (EP-DSH-01)

`GET /dashboard` returns the dashboard that suits the **caller's role** (FR-DSH-010). The role decides the content, not a client parameter.

| Role | `dashboardType` | Content | Source |
|---|---|---|---|
| Employee | `EMPLOYEE` | Counts of the employee's own innovations by status, the overdue count, and the nearest target dates. Content is **Proposed**; the PDF only names the screen. | PRM-DSH-01; PD-26 |
| Tower Lead | `TOWER` | Counts of the tower's innovations by status, the number of pending approvals, and the overdue count. | PRM-DSH-02; FR-TWR-006; PD-26 |
| Management | `MANAGEMENT` | The five totals of FR-DSH-002 to FR-DSH-006. | PRM-DSH-03 |
| Super Admin, Innovation Manager, Project Manager | — | 403 `ACCESS_DENIED` until PD-45 is decided. | PD-45 |

**Management response (example)**

```json
{
  "data": {
    "dashboardType": "MANAGEMENT",
    "totals": {
      "totalInnovations": 134,
      "approvedInnovations": 88,
      "completedInnovations": 41,
      "pendingInnovations": 53,
      "overdueInnovations": 9
    }
  },
  "meta": {
    "generatedAt": "2026-12-09T06:00:00Z",
    "scope": "ALL",
    "provisionalDefinitions": [
      { "measure": "approvedInnovations", "decision": "PD-24" },
      { "measure": "pendingInnovations", "decision": "PD-24" },
      { "measure": "overdueInnovations", "decision": "PD-25" }
    ]
  }
}
```

The figures above are **illustrative**. `provisionalDefinitions` lists each measure that uses a **proposed** definition, so the screen can show a notice until the decisions are made.

**Proposed baseline definitions** (`database_design.md` §13.2, subject to PD-24 and PD-25):

| Measure | Proposed Calculation |
|---|---|
| `totalInnovations` | All innovations in scope. |
| `approvedInnovations` | Innovations whose current status is `APPROVED` or any later status. The alternative (only those not yet completed) is part of PD-24. |
| `completedInnovations` | Status is `COMPLETED`. |
| `pendingInnovations` | Not in a final status. The alternative (only those waiting for review) is part of PD-24. |
| `overdueInnovations` | Overdue marker is set and the status is not final. |

### 11.5 Tower-Wise and Employee-Wise Performance (EP-DSH-02, EP-DSH-03)

**Tower-wise:** one row per tower: `tower`, `totalInnovations`, counts by status, `overdueInnovations`, and the completion rate. **Employee-wise:** one row per employee: `employee`, `tower`, `assigned`, `completed`, `overdue`, and the completion rate.

| Open Point | Effect |
|---|---|
| What "performance" means (counts, completion rate, on-time rate) | PD-14. Until decided, the endpoints return **counts only**, and `meta.provisionalDefinitions` lists the rate fields as not available. |
| Employee-wise: by assignee, by submitter, or both | PD-14, PD-44 |
| Whether employee-level rows are visible at all | PD-30, PD-44 |

### 11.6 Reports (EP-RPT-01 to EP-RPT-05)

| Report | Parameters | Result | Requirement |
|---|---|---|---|
| Innovation statistics | `groupBy` = `tower`, `status`, or `priority`; `from`, `to`; `towerId` | Counts per group | FR-RPT-001 |
| Completion rate | `towerId`, `from`, `to` | Completed compared with total, and the formula used in `meta.formula`. **Proposed formula:** completed ÷ total submitted in the period. | FR-RPT-002; PD-14 |
| Pending activities | `towerId`, `sort`, paging | Per innovation: `innovationCode`, `title`, `tower`, `assignee`, `targetCompletionDate`, `status`, `progressPercent` | FR-RPT-003; PD-24 |
| Performance | `by` = `tower` or `employee`; `from`, `to` | As Section 11.5 | FR-RPT-004; PD-14 |
| Overdue | `towerId`, `sort`, paging | Per innovation: `innovationCode`, `title`, `assignee`, `targetCompletionDate`, `daysOverdue`, `lastEscalation` (`triggeredAt`, `outcome`) | FR-RPT-005; PD-25 |

Month-by-month trends and "state on a past date" reports are **not** included. They depend on PD-77. The status history supports them later without changing these endpoints.

**Errors (dashboards and reports):** 400 `INVALID_QUERY_PARAMETER`, 401, 403, 429, 503 `DEPENDENCY_UNAVAILABLE`.

---

## 12. Audit Log APIs

*Source: FR-AUD-001 to FR-AUD-004; PRM-AUD-01 to 03; GAR-09, GAR-10; NFR-AUD-003, NFR-AUD-006, NFR-AUD-008; `database_design.md` §12.1*
*Owning service: Audit (APP-11)*

### 12.1 Principles

| Principle | Source |
|---|---|
| The audit log is **append-only**. No endpoint can change or delete an entry. Any write request to an audit resource returns 405. | FR-AUD-002; PRM-AUD-02; NFR-AUD-003 |
| Entries are created by the system as part of each use case, not by a client call. | `low_level_design.md` §12 |
| Reading the audit log is for authorised users only. **No role is granted yet.** | PRM-AUD-01; PD-30, PD-31 |
| Entries made by background workers show the actor `SYSTEM`. | FR-AUD-001 |
| Access that is **denied** is also logged (`Result = DENIED`). | NFR-SEC-013 |

### 12.2 Endpoints

| ID | Method | Path | Purpose | Permission | Roles | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-AUD-01 | GET | `/audit-logs` | Search the audit log | PRM-AUD-01 | None until PD-30 (Super Admin is the likely candidate) | 200 | **Provisional (PD-30, PD-31)** |
| EP-AUD-02 | GET | `/audit-logs/{auditLogId}` | One audit entry with before and after values | PRM-AUD-01 | As EP-AUD-01 | 200 | **Provisional (PD-30, PD-31)** |
| EP-AUD-03 | GET | `/innovations/{id}/timeline` | All events of one innovation in time order | PRM-AUD-01 | As EP-AUD-01 | 200 | **Provisional (PD-30, PD-31)** |

No `POST`, `PUT`, `PATCH`, or `DELETE` is defined for these paths.

### 12.3 Search the Audit Log (EP-AUD-01)

*FR-AUD-003; NFR-AUD-006 (search by user, action, record, and date range)*

| Query Parameter | Type | Meaning |
|---|---|---|
| `actorType` | string | `USER` or `SYSTEM`. |
| `actorEmployeeId` | integer | The user who acted. |
| `actionCode` | string | For example `INNOVATION_APPROVED`, `ASSIGNMENT_CHANGED`. The list of codes follows PD-31. |
| `entityType`, `entityId` | string, integer | The affected record. |
| `innovationCode` | string | Entries about one innovation. |
| `result` | string | `SUCCESS`, `DENIED`, or `FAILURE`. |
| `correlationId` | string | All entries of one request. |
| `from`, `to` | timestamp | Range on `occurredAt`. |
| `page`, `pageSize`, `sort` | — | Default sort `-occurredAt`. A time range is **required** (**Proposed**, API-A-10) so that a search cannot scan the whole log. |

**Each item**

```json
{
  "auditLogId": 99120044,
  "occurredAt": "2026-12-02T10:15:00.123Z",
  "actorType": "USER",
  "actor": { "employeeId": 2001, "fullName": "Tower Lead QA" },
  "actorRole": "TOWER_LEAD",
  "actionCode": "INNOVATION_APPROVED",
  "entityType": "Innovation",
  "entityId": 1001,
  "innovationCode": "INV-1001",
  "result": "SUCCESS",
  "correlationId": "0f2c9b1e-7a54-4b0f-9d58-3a6e1f0b7c21",
  "details": null
}
```

| Rule | Detail |
|---|---|
| List vs detail | The list omits `oldValues` and `newValues`. EP-AUD-02 returns them. They hold only the fields needed for audit and never a password, token, or secret (`database_design.md` §12.1). |
| `clientAddress` | Returned only if storing the network address is decided (PD-76). |
| Reading is audited | A read of the audit log is itself an audit entry (**Proposed**, API-A-11). |

### 12.4 Innovation Timeline (EP-AUD-03)

*NFR-AUD-008; `database_design.md` §13.3 (innovation timeline)*

Combines, in time order, the events of one innovation from: status history, approval history, assignments, progress updates, deadline history, extension requests, final reviews, notification log, escalation log, and the audit log. Each item has `occurredAt`, `eventType`, `actor` (or `SYSTEM`), and a short `summary`. Paged and sorted by `occurredAt`.

**Visibility.** The timeline includes records whose visibility is still open (PD-30), so the whole endpoint is Provisional. When PD-30 is decided, a restricted form (without notification and audit items) may be offered to roles that can view the innovation. The simpler status history (EP-INV-11) is available to those who can view the innovation.

### 12.5 Errors

401, 403 `ACCESS_DENIED` (no role is granted yet), 404, 405 `METHOD_NOT_ALLOWED` (any write method), 400 `INVALID_QUERY_PARAMETER` (including a missing time range), 429, 503.

---

## 13. HTTP Status Codes

### 13.1 Codes Used

| Code | Name | Used For |
|---|---|---|
| **200** | OK | Successful `GET`; a successful state change that returns the updated resource and has no individually addressable new record. |
| **201** | Created | A successful `POST` that creates an individually retrievable resource: innovation, attachment, extension request, user, tower, reminder rule, template, team. Includes a `Location` header. |
| **204** | No Content | Logout, password change, attachment removal. No body. |
| **304** | Not Modified | A `GET` with `If-None-Match` and an unchanged record (**Proposed**, optional for the first release). |
| **400** | Bad Request | Malformed JSON, wrong type, unknown or unsupported query parameter, missing `Idempotency-Key`. |
| **401** | Unauthorized | Missing, invalid, or expired token; failed login; failed provider verification. |
| **403** | Forbidden | The role lacks the permission; a Provisional feature that is not enabled (`FEATURE_NOT_ENABLED`). |
| **404** | Not Found | The resource does not exist **or is outside the caller's scope** (Provisional, PD-97). |
| **405** | Method Not Allowed | A write method on a read-only or append-only resource (for example, audit logs). |
| **406** | Not Acceptable | The client asked for a format the endpoint does not provide. |
| **409** | Conflict | A conflicting or already-handled request; the current status does not allow the action; a business rule blocks the action. |
| **412** | Precondition Failed | `If-Match` does not match: the record was changed by someone else. |
| **413** | Payload Too Large | An attachment or request body above the limit (limit pending, PD-09). |
| **415** | Unsupported Media Type | Wrong `Content-Type`, or a file type not allowed. |
| **422** | Unprocessable Content | The request is well formed but a field fails validation, a field is not allowed, or an idempotency key was reused with a different body. |
| **428** | Precondition Required | `If-Match` is required and missing. |
| **429** | Too Many Requests | Rate limit exceeded. Includes `Retry-After`. |
| **500** | Internal Server Error | An unexpected failure. The message is generic and carries the correlation ID. |
| **503** | Service Unavailable | The database, queue, or another dependency is unavailable. Includes `Retry-After`. |

**Not used:** 202 (all operations are synchronous), 3xx redirects (other than 304), 423, 501.

### 13.2 400 or 422?

| Situation | Code |
|---|---|
| The request cannot be read: bad JSON, a number where text is expected, an unknown query parameter | **400** |
| The request is readable but the **values** fail the rules: required field empty, value out of range, not-allowed field, bad date | **422** |

**Proposed** (PD-100). Some teams use 400 for both. Using two codes lets the frontend tell a coding fault from a form problem.

### 13.3 409 or 422 for Business Rules?

| Situation | Code | Error code |
|---|---|---|
| The record's **state** blocks the action (not approved yet, already completed, already decided) | **409** | `INVALID_STATUS_TRANSITION`, `CONFLICT_ALREADY_DECIDED`, `STALE_SUBMISSION_VERSION`, `BUSINESS_RULE_VIOLATION` |
| The submitted **values** break a rule (progress above 100, bad date) | **422** | `VALIDATION_FAILED` |

### 13.4 Mapping from the Error Categories in the LLD

`low_level_design.md` §13.2 proposes seven error categories. This is how each maps to a response.

| LLD Category | Status | Error Code |
|---|---|---|
| Validation | 400 or 422 | `MALFORMED_REQUEST`, `INVALID_QUERY_PARAMETER`, `VALIDATION_FAILED` |
| Authentication | 401 | `AUTHENTICATION_FAILED`, `TOKEN_INVALID`, `TOKEN_EXPIRED` |
| Authorization | 403 (permission) or 404 (scope) | `ACCESS_DENIED`, `FEATURE_NOT_ENABLED`, `RESOURCE_NOT_FOUND` |
| Conflict | 409, 412 | `CONFLICT_ALREADY_DECIDED`, `STALE_SUBMISSION_VERSION`, `STALE_VERSION`, `DUPLICATE_RESOURCE` |
| Business rule | 409 | `INVALID_STATUS_TRANSITION`, `BUSINESS_RULE_VIOLATION` |
| Dependency | 503 | `DEPENDENCY_UNAVAILABLE` |
| Unexpected | 500 | `INTERNAL_ERROR` |

---

## 14. Validation and Error Responses

*Source: NFR-SEC-010, NFR-REL-008; FR-SUB-006; `low_level_design.md` §13, §14*

### 14.1 Validation Layers

Validation is done on the **server for every request**. Checks on the screen are only a convenience (NFR-SEC-002, NFR-SEC-010). The layers follow `low_level_design.md` §14.1, and each layer has its own response.

| Layer | What Is Checked | Response on Failure |
|---|---|---|
| 1. Request format | Valid JSON, required fields present, types correct, lengths within limits, no unknown fields, allowed query parameters | 400 or 422 |
| 2. Access | Authenticated, permission held, record in scope | 401, 403, 404 |
| 3. Business | Status allows the action, record-level rules, allowed values | 409 or 422 |
| 4. Consistency | No conflicting decision, no duplicate request, unique values, current version | 409, 412 |
| 5. Data constraints | Unique keys and other database rules, as a last safeguard | 409 (mapped from the database error, never shown raw) |

The first failing layer ends the request. Layers 1 and 2 never reveal whether a record exists beyond what Section 4.5 allows.

### 14.2 Error Response Format

Every error uses the same body. **Proposed (PD-102).**

```json
{
  "error": {
    "code": "VALIDATION_FAILED",
    "message": "The request contains invalid values.",
    "status": 422,
    "correlationId": "0f2c9b1e-7a54-4b0f-9d58-3a6e1f0b7c21",
    "timestamp": "2026-12-08T11:20:00Z",
    "details": [
      {
        "field": "progressPercent",
        "code": "OUT_OF_RANGE",
        "message": "Progress must be a whole number from 0 to 100."
      }
    ]
  }
}
```

| Field | Meaning |
|---|---|
| `code` | Stable, machine-readable code (Section 14.3). The frontend uses it. It does not change when the message changes. |
| `message` | A short, safe sentence in English for the user. |
| `status` | The HTTP status code, repeated for convenience. |
| `correlationId` | The request's correlation ID. Shown to the user as a **support reference** after an unexpected error. |
| `timestamp` | UTC time of the error. |
| `details` | List of field problems (400 and 422). For 409 it may hold the **current state** the client needs (for example, the existing decision). Omitted when empty. |

**What an error never contains** (NFR-REL-008, FR-AUTH-001):

- stack traces, SQL text, file paths, server or framework names
- table or column names
- tokens, passwords, secrets
- whether a user name exists, or whether an account is blocked or inactive
- the existence of a record outside the caller's scope

### 14.3 Error Code Catalogue

| Error Code | Status | Meaning | Example Message |
|---|---|---|---|
| `MALFORMED_REQUEST` | 400 | Body cannot be read as the expected JSON. | "The request could not be read." |
| `INVALID_QUERY_PARAMETER` | 400 | Unknown or invalid query parameter, or a disallowed `sort` field. | "A query parameter is not valid." |
| `IDEMPOTENCY_KEY_REQUIRED` | 400 | A state-changing `POST` has no `Idempotency-Key`. | "An Idempotency-Key header is required." |
| `AUTHENTICATION_FAILED` | 401 | Login failed (any reason). | "The sign-in details are not correct." |
| `TOKEN_INVALID` | 401 | Token missing, malformed, or revoked. | "Please sign in again." |
| `TOKEN_EXPIRED` | 401 | Token expired. | "Your session has ended. Please sign in again." |
| `ACCESS_DENIED` | 403 | The role lacks the permission. | "You are not allowed to do this." |
| `FEATURE_NOT_ENABLED` | 403 | A Provisional feature that is not enabled (Section 4.6). | "This function is not available yet." |
| `RESOURCE_NOT_FOUND` | 404 | The record does not exist, or is outside the caller's scope. | "The item was not found." |
| `METHOD_NOT_ALLOWED` | 405 | A write method on a read-only or append-only resource. | "This method is not allowed." |
| `NOT_ACCEPTABLE` | 406 | Response format not available. | "That format is not available." |
| `CONFLICT_ALREADY_DECIDED` | 409 | A decision exists for this submission version. | "This submission has already been decided." |
| `STALE_SUBMISSION_VERSION` | 409 | The submission version is not the current one. | "This submission was changed. Please reload." |
| `INVALID_STATUS_TRANSITION` | 409 | The current status does not allow the action. | "This action is not possible in the current status." |
| `BUSINESS_RULE_VIOLATION` | 409 | Another business rule blocks the action. | A rule-specific safe sentence. |
| `DUPLICATE_RESOURCE` | 409 | A unique value already exists (for example, a rule name). | "An item with this name already exists." |
| `STALE_VERSION` | 412 | `If-Match` does not match. | "The item was changed by someone else. Please reload." |
| `PAYLOAD_TOO_LARGE` | 413 | Body or file too large. | "The file is too large." |
| `UNSUPPORTED_MEDIA_TYPE` | 415 | Wrong content type or file type. | "This file type is not allowed." |
| `VALIDATION_FAILED` | 422 | One or more field values are invalid. | "The request contains invalid values." |
| `IDEMPOTENCY_KEY_REUSED` | 422 | Same key, different request. | "This key was already used for a different request." |
| `PRECONDITION_REQUIRED` | 428 | `If-Match` is required. | "The current version is required." |
| `RATE_LIMITED` | 429 | Too many requests. | "Too many requests. Please try again later." |
| `INTERNAL_ERROR` | 500 | Unexpected failure. | "Something went wrong. Reference: `<correlationId>`." |
| `DEPENDENCY_UNAVAILABLE` | 503 | Database, queue, or provider unavailable. | "The service is temporarily unavailable. Please try again." |

### 14.4 Field-Level Error Codes (inside `details`)

| Code | Meaning |
|---|---|
| `REQUIRED` | A required field is missing or blank. |
| `INVALID_TYPE` | Wrong data type (text where a number is expected, and so on). |
| `TOO_LONG` / `TOO_SHORT` | Length outside the allowed range. |
| `OUT_OF_RANGE` | Number outside the allowed range (for example, progress). |
| `INVALID_DATE` | Not a valid calendar date, or not in `YYYY-MM-DD` form. |
| `INVALID_DATE_ORDER` | A date is not later than the date it must follow (for example, an extension request). |
| `INVALID_VALUE` | Not one of the allowed values. |
| `REFERENCE_NOT_FOUND` | A referenced ID (tower, user, team) does not exist or is not active. |
| `FIELD_NOT_ALLOWED` | A field the client cannot set (Section 5.11), or an unknown field. |
| `DUPLICATE_VALUE` | A value that must be unique already exists. |
| `EXACTLY_ONE_REQUIRED` | Exactly one of several fields is required (for example, the assignee fields). |

### 14.5 Validation Rules by Function

Limits that match a database column use that column's length. Limits that are not in the database are **Proposed** and depend on PD-100 and PD-77.

| Function | Field | Rule | Status |
|---|---|---|---|
| Login | `loginId`, `password` | Both present. `loginId` up to 256 characters. | Derived |
| Submit | `title` | Required, 1 to 200 characters, not blank. | Stated (FR-SUB-002) |
| Submit | `description` | Up to 4000 characters. | Proposed (PD-77) |
| Submit | `towerId` | Active tower. One tower only (RULE-SUB-08). | Proposed; PD-10 |
| Submit | other fields, allowed priority values | Not defined. | Pending (PD-05) |
| Change after modification request | `If-Match`, `title`, `description` | As submit. Status must be `MODIFICATION_REQUESTED`. Caller is the submitter. | Stated (FR-SUB-010) |
| Attachment | file type, size, count | Not defined. | Pending (PD-09) |
| Decision | `submissionVersion` | Required, whole number, equal to the current version. No earlier decision. | Proposed (FR-APR-010) |
| Decision | `comment` | Up to 1000 characters. Refused until PD-21 is decided. | Pending (PD-21) |
| Assign | assignee fields | Exactly one, matching `assigneeType`. Active user. | Stated; Proposed (RULE-ASN-05) |
| Assign | `targetCompletionDate` | Valid calendar date. Other rules pending. | Proposed; PD-25, PD-52 |
| Assign | status | Innovation is `APPROVED`. | Stated (RULE-APR-03) |
| Target date | `targetCompletionDate`, `reason` | Valid date. `reason` up to 500 characters. | Proposed; PD-25 |
| Extension request | `requestedTargetDate` | Valid date, later than the current target date. | Proposed |
| Extension request | `reason` | Up to 1000 characters. Whether required: PD-11. | Pending (PD-11) |
| Progress update | `progressPercent` | Whole number, 0 to 100. | Proposed (RULE-PRG-05) |
| Progress update | `comment` | Up to 1000 characters. | Pending (PD-23) |
| Progress update | caller and status | Current assignee; innovation not `COMPLETED`. | Stated (RULE-PRG-01) |
| Submit for review | `evidenceNote` | Up to 1000 characters. | Pending (PD-53) |
| Final review | `reviewComment` | Up to 1000 characters. | Pending (PD-53, PD-08) |
| Reminder rule | `ruleName` | 1 to 150 characters, unique. | `database_design.md` §10.3 |
| Reminder rule | `steps` | At least 1 and at most 50 steps (50 is Proposed). Unique ascending `stepNumber`. Valid type and offset. At least one channel. | Proposed |
| Template | `bodyText` | Up to 2000 characters. Only allowed placeholders. | Stated (RULE-REM-11) |
| User | `fullName`, `workEmail`, `jobTitle` | 1 to 150, valid unique email up to 256, up to 100 characters. | `database_design.md` §6.5 |
| User | `roleCode`, `towerId` | Valid role. Tower given where the role needs one. A user cannot change their own role. | Stated (FR-AUTH-009, GAR-07) |
| Text fields (all) | — | Leading and trailing spaces are trimmed. A field that is blank after trimming counts as empty. | Proposed |

### 14.6 Example Error Responses

**422 validation failure**

```json
{
  "error": {
    "code": "VALIDATION_FAILED",
    "message": "The request contains invalid values.",
    "status": 422,
    "correlationId": "c1a6a2c4-4a37-4d1c-8e5e-0d3f6c9a1b11",
    "timestamp": "2026-12-08T11:20:00Z",
    "details": [
      { "field": "title", "code": "REQUIRED", "message": "Title is required." },
      { "field": "towerId", "code": "REFERENCE_NOT_FOUND", "message": "The tower was not found or is not active." }
    ]
  }
}
```

**409 already decided** (note the `details` entry that gives the current state)

```json
{
  "error": {
    "code": "CONFLICT_ALREADY_DECIDED",
    "message": "This submission has already been decided.",
    "status": 409,
    "correlationId": "7d1c4b5e-0e0a-4f43-9c8b-2f1e8c4d9a55",
    "timestamp": "2026-12-02T10:15:02Z",
    "details": [
      { "field": "submissionVersion", "code": "INVALID_VALUE",
        "message": "Version 1 was decided as APPROVED at 2026-12-02T10:15:00Z." }
    ]
  }
}
```

**401 login failure** (the same body for every cause)

```json
{
  "error": {
    "code": "AUTHENTICATION_FAILED",
    "message": "The sign-in details are not correct.",
    "status": 401,
    "correlationId": "5a3b9f12-8c21-4c9b-b7de-6a0e3d1f4c88",
    "timestamp": "2026-12-08T08:00:00Z"
  }
}
```

**403 and 500**

```json
{ "error": { "code": "ACCESS_DENIED", "message": "You are not allowed to do this.", "status": 403,
  "correlationId": "e3f1d5a0-9c4b-4a7e-8d62-1b0c7f9a2e44", "timestamp": "2026-12-08T09:10:00Z" } }
```

```json
{ "error": { "code": "INTERNAL_ERROR", "message": "Something went wrong. Reference: 9b6d4e7a-2f31-4a5c-8e90-7c1d3b5a6f02.", "status": 500,
  "correlationId": "9b6d4e7a-2f31-4a5c-8e90-7c1d3b5a6f02", "timestamp": "2026-12-08T09:11:00Z" } }
```

### 14.7 Error Handling Rules

| Rule | Detail |
|---|---|
| Nothing is saved on error | A failed request leaves no partial change (one use case, one transaction; NFR-REL-007). |
| Entered data is kept | The frontend keeps what the user typed. The server returns **all** field problems of the request together, not one at a time (FR-SUB-006). |
| Log level | Validation and business errors are logged as information. Authentication and authorization failures are **security events** (NFR-SEC-013). Dependency and unexpected errors are logged as errors with full detail, **in the log only**. |
| Retry guidance | 429 and 503 carry `Retry-After`. 5xx on a state-changing request can be retried safely **only with the same `Idempotency-Key`** (Section 5.9). |
| Background errors | Errors in background jobs and provider calls are not API errors. They are handled by retry rules and logs (`low_level_design.md` §13.4; PD-13). |

---

## 15. API Security Considerations

*Source: PDF §7.3 (Security), §13 (Security Testing), §21 Rule 8; NFR-SEC-001 onward; NFR-PRV; `system_architecture.md` §7, §13; `low_level_design.md` §5*

Security rules apply to the confirmed ASP.NET Core Web API backend. Numbers marked Proposed need approval (PD-100).

### 15.1 Transport

| Control | Decision |
|---|---|
| HTTPS only | Every call, including provider callbacks, uses TLS. Plain HTTP is refused or redirected at the edge and never serves data. |
| Strict transport | `Strict-Transport-Security` is sent on every response. |
| TLS version and certificates | Decided with hosting (PD-36). |
| Tokens | Sent only in the `Authorization` header. **Never in a URL or query string**, because URLs appear in logs and history. |

### 15.2 Authentication and Session

| Control | Decision | Source |
|---|---|---|
| Brute-force protection | After 5 failed logins, the account or source is blocked for 15 minutes. The response is the same generic 401. | A-25; NFR-SEC-005 |
| Rate limit on login | Also limited per source address (Section 15.8). | Proposed |
| Password storage | Salted hash only. Never stored or logged in readable form. | NFR-SEC-004 |
| Session end | 30 minutes of inactivity, and on logout. | NFR-SEC-006; A-24 |
| Logout | Cancels the refresh token or session (PD-69) so it cannot be reused. | Proposed |
| Role change or deactivation | Takes effect on the next request because the server rechecks the user (Section 3.2). | GAR-08 |
| Password change | Requires the current password. Invalidates other sessions of that user. | Provisional (PD-20) |
| Browser storage of the token | Decided with the frontend (React) and PD-69. The risk of each choice is part of that decision. | Pending (PD-69) |

### 15.3 Authorization

| Control | Decision |
|---|---|
| Deny by default | A permission with no `Role_Permissions` row is refused (GAR-01, A-99). |
| Object-level checks | Every endpoint that takes an `{id}` checks scope inside the service. The Innovation Code `INV-1001` is guessable, so scope checks are the protection, **not secrecy of the ID**. |
| Function-level checks | The permission check is on every endpoint, including read endpoints and configuration endpoints. |
| Out-of-scope answer | 404, so existence is not revealed (PD-97). |
| Mass assignment | Server-set fields cannot be written (Section 5.11). Unknown fields are rejected. |
| Privilege changes | Only a Super Admin changes roles. Nobody changes their own role (GAR-07). Changes are audited (GAR-09). |
| Conflict of interest | Self-approval and self-assignment rules are open (PD-47). The check point exists in the service and is configurable. |

### 15.4 Input Handling and Injection

| Control | Decision | Source |
|---|---|---|
| Server-side validation | Always, for every field of every request. | NFR-SEC-010 |
| Strict schemas | The API accepts only documented fields, types, and sizes. Unknown fields are rejected. | Proposed |
| Query construction | Data access never builds queries by joining user text into command strings. Values are always passed as parameters. | NFR-SEC-010 (common web risks) |
| Size limits | Maximum request body size; maximum array size (for example, 50 steps in a reminder rule); maximum page size (100). | Proposed (PD-100) |
| Output | Text returned by the API is data, not markup. The frontend encodes it when it displays it. | NFR-SEC-010 |
| Dates and numbers | Parsed strictly. Invalid values are errors, never "corrected". | Proposed |

### 15.5 File Upload and Download

*Applies when attachments are enabled (PD-09, PD-61).*

| Control | Decision |
|---|---|
| Not executed | Uploaded files are never run or interpreted by the system (NFR-SEC-011). |
| File name | Stored as text. Never used to build a path. Path characters are removed from the download name. |
| Type check | The allowed list (PD-09) is checked against the file **content**, not only the extension or the declared content type. |
| Limits | Size and number limits from System Settings. 413 or 415 on failure. |
| Scan | A harmful-content scan, if adopted (PD-61), runs before the file becomes available. Files not yet scanned or failed are not downloadable. |
| Storage | Outside the database and outside any public location (AD-05). The API never returns storage locations or direct storage links. |
| Download | Always through the API, with the permission and scope check. Headers: `Content-Disposition: attachment` and `X-Content-Type-Options: nosniff`. |
| Confidentiality | Attachment access follows the innovation. Confidentiality classes are open (PD-37). |

### 15.6 Provider Callback Security

The callback endpoint (EP-NTF-16) is the most exposed part of the API (`system_architecture.md` §11.3). It is protected as follows. **Provisional (PD-62, PD-65).**

| Control | Decision |
|---|---|
| Verification | Every call is verified with the provider's signature or shared secret before anything is read. Comparison is done in constant time. A failed check is a 401 and changes nothing. |
| Replay | The provider's timestamp or message identifier is checked. A call outside an accepted time window is refused. The same status for the same message is processed once. |
| Network | Where the provider publishes source address ranges, calls from other addresses are refused at the edge. |
| Scope of effect | The call can only update the status fields of one known notification record. It cannot read data, create users, or change business records. |
| Limits | Its own rate limit, separate from user limits. Small maximum body size. |
| Response | Does not reveal whether a message identifier exists. |
| Secrets | The verification secret is held in configuration or a secret store, never in code or in an API response (Section 15.7). |

### 15.7 Secrets and Configuration

| Control | Decision | Source |
|---|---|---|
| No secrets in responses or logs | API keys, provider credentials, signing keys, and passwords never appear in any response, error, or log line. | NFR-SEC-009 |
| System Settings | Hold **non-secret** values only (`database_design.md` §12.3). A request to store a value that looks like a secret is refused. | Proposed |
| Provider credentials | Separate credential per provider, with minimum rights. Never set or read through this API. Replaceable without changing application functions. | NFR-SEC-012 |
| Environments | Debug features, sample users, and test endpoints are not enabled in production. | Proposed |

### 15.8 Rate Limiting and Abuse Protection

All values are **Proposed** (PD-100).

| Target | Proposed Limit | Response |
|---|---|---|
| Login, per source address | 10 requests per minute | 429 |
| Login, per account | 5 failures, then 15 minutes blocked (A-25) | 401 (generic) |
| All authenticated endpoints, per user | 300 requests per minute | 429 |
| Report and dashboard endpoints, per user | 30 requests per minute | 429 |
| Attachment upload, per user | 20 requests per minute | 429 |
| Provider callback, per provider | Set with the provider | 429 |

Sensitive business flows (decisions, assignments, extension requests, progress updates) are also protected by idempotency (Section 5.9), by status rules, and by the audit log, so that repeated or automated misuse is both blocked and visible.

### 15.9 Cross-Origin Access and Response Headers

| Control | Decision |
|---|---|
| CORS | Only the organisation's own frontend origin or origins are allowed (hosting: PD-36). No wildcard origin together with credentials. |
| `Cache-Control: no-store` | On responses that carry personal or confidential data (users, notifications, audit, reports). |
| `X-Content-Type-Options: nosniff` | On every response. |
| Error pages | Never include server or framework details. |

### 15.10 Privacy and Logging

| Control | Decision | Source |
|---|---|---|
| Data minimisation | A response contains only the fields the screen needs. Contact details are returned only in masked form. | NFR-PRV-005 |
| Contact channels | Phone and e-mail values are write-only for the full value. Reads return a masked value. Who may see a full value is open (PD-16, PD-30). | A-103 |
| Message content | Only Innovation ID, title, deadline, and required action may be placed in a message. | RULE-REM-11 |
| Request logs | Method, path, status, duration, actor, correlation ID. **No** request bodies for login, password, or contact endpoints, and no tokens. | NFR-SEC-013; NFR-MNT-007 |
| External AI tools | Confidential data, credentials, and API keys must not be sent to external AI tools without authorisation. This applies to the documentation work as well as the product. | NFR-PRV-011; PDF §21 Rule 8 |
| Laws and retention | Applicable data-protection rules and retention periods are not yet decided. | PD-33, PD-19 |

### 15.11 Auditing and Monitoring

| Control | Decision | Source |
|---|---|---|
| Security events | Login success and failure, logout, and access denied are logged. | NFR-SEC-013 |
| Business audit | Every state change writes an audit entry in the same transaction. | FR-AUD-001 |
| Tamper protection | The application account cannot change or delete log tables. | NFR-AUD-003; `database_design.md` A-96 |
| Monitoring | Alerts on unusual rates of 401, 403, 429, and 5xx. The alert owner is open (PD-40). | Proposed |

### 15.12 Reliability and Integrity

| Control | Decision | Source |
|---|---|---|
| One use case, one transaction | Data change, history, audit entry, and outbox event are saved together or not at all. | NFR-REL-007; NFR-REL-002 |
| Optimistic concurrency | `ETag` and `If-Match`; `submissionVersion` for decisions. | FR-APR-010 |
| Idempotency | `Idempotency-Key` on state-changing `POST`. | A-96 (LLD) |
| Generic errors | Details only in logs. | NFR-REL-008 |

### 15.13 API Inventory and Change Control

| Control | Decision |
|---|---|
| Only documented endpoints are exposed. An endpoint that is not in `api_endpoints.md` is not deployed. | Proposed |
| Provisional endpoints are deployed disabled (Section 4.6) so they cannot be reached before their decisions are made. | Proposed |
| A breaking change creates a new version (Section 5.1). An old version is retired only after a notice period. | Proposed |
| The OpenAPI description, once produced, is not published to unauthenticated users. | Provisional (PD-36) |

### 15.14 OWASP API Security Top 10 (2023): Coverage

| Risk | How This Design Responds | Where |
|---|---|---|
| API1 Broken object-level authorization | Scope check in the service for every record; 404 outside scope | 4.5, 15.3 |
| API2 Broken authentication | Generic failures, lockout, short tokens, no tokens in URLs | 3, 15.2 |
| API3 Broken object property-level authorization | Server-set fields rejected; contact data masked; hidden internal fields | 5.11, 10.3, 15.10 |
| API4 Unrestricted resource consumption | Page size, body and array limits, rate limits, required time range on audit search | 5.7, 15.4, 15.8 |
| API5 Broken function-level authorization | Permission check on every endpoint; deny by default; Provisional endpoints disabled | 4, 15.3 |
| API6 Unrestricted access to sensitive business flows | Idempotency, status rules, one decision per version, audit | 5.9, 7.4, 15.8 |
| API7 Server-side request forgery | The API does not fetch URLs supplied by clients. Provider addresses are fixed configuration. | 15.6 |
| API8 Security misconfiguration | HTTPS, CORS allow-list, headers, no secrets, no debug in production | 15.1, 15.7, 15.9 |
| API9 Improper inventory management | Only documented endpoints deployed; versioning | 15.13 |
| API10 Unsafe consumption of APIs | Provider callbacks verified; adapters validate provider data; outbound calls use separate credentials | 15.6, 10.8 |

### 15.15 Link to Security Testing

PDF §13 lists authentication testing, role-based access testing, and security testing. The controls above give the cases for `test_plan.md` and `test_cases.md` (later documents): wrong credentials and lockout; access to each endpoint with each role; access to a record outside the scope; a second decision on the same version; a repeated request with the same key; a forged callback; an unsupported file; and requests with extra fields.

---

## 16. Supporting APIs (Users, Towers, Reference Data, Settings)

*Source: FR-AUTH-007, FR-AUTH-009, FR-TWR-001 to 005, FR-NTF-012, FR-NTF-013, FR-AUD-004; PRM-AUTH-02, 03; PRM-TWR-01, 02; PRM-AUD-03; PDF §12 (Admin Portal)*
*Owning service: Administration (APP-04)*

These endpoints are not in your list of fifteen sections, but the approved requirements need them: without them there would be no way to create users, keep the tower list, or read the lookups used by the forms.

### 16.1 Endpoints

| ID | Method | Path | Purpose | Permission | Roles | Success | Availability |
|---|---|---|---|---|---|---|---|
| EP-ADM-01 | GET | `/users` | List users | PRM-AUTH-02 | SA | 200 | Baseline |
| EP-ADM-02 | POST | `/users` | Create a user | PRM-AUTH-02 | SA | 201 | Baseline (initial credential: **PD-20**) |
| EP-ADM-03 | GET | `/users/{userId}` | Get a user | PRM-AUTH-02 | SA | 200 | Baseline |
| EP-ADM-04 | PATCH | `/users/{userId}` | Change name, job title, role, tower | PRM-AUTH-02, 03 | SA | 200 | Baseline (open work: **PD-48**; several roles: **PD-42**) |
| EP-ADM-05 | POST | `/users/{userId}/deactivate` | Deactivate a user | PRM-AUTH-02 | SA | 200 | Baseline (open work: **PD-48**) |
| EP-ADM-06 | POST | `/users/{userId}/reactivate` | Reactivate a user | PRM-AUTH-02 | SA | 200 | **Provisional (not stated in the FRD)** |
| EP-ADM-07 | POST | `/users/{userId}/reset-password` | Start a password reset | PRM-AUTH-02 | SA | 204 | **Provisional (PD-20)** |
| EP-ADM-08 | GET | `/users/{userId}/contact-channels` | Contact channels, masked | PRM-AUTH-02 | SA | 200 | **Provisional (PD-16, PD-64)** |
| EP-ADM-09 | PUT | `/users/{userId}/contact-channels` | Set contact channels and consent | PRM-AUTH-02 | SA | 200 | **Provisional (PD-16, PD-64)** |
| EP-ADM-10 | GET | `/towers` | List towers | PRM-TWR-01 | All | 200 | Baseline |
| EP-ADM-11 | POST | `/towers` | Add a tower | PRM-TWR-02 | SA | 201 | Baseline (**PD-10**) |
| EP-ADM-12 | GET | `/towers/{towerId}` | Get a tower, with its Tower Leads | PRM-TWR-01 | All | 200 | Baseline |
| EP-ADM-13 | PATCH | `/towers/{towerId}` | Rename or deactivate a tower | PRM-TWR-02 | SA | 200 | Baseline (effect on existing innovations: **PD-10**) |
| EP-ADM-14 | GET | `/roles` | List the six roles | PRM-AUTH-02 | SA | 200 | Baseline |
| EP-ADM-15 | GET | `/roles/{roleId}/permissions` | Permissions and scopes of a role (read-only) | PRM-AUTH-02 | SA | 200 | Baseline |
| EP-ADM-16 | GET | `/innovation-statuses` | Status lookup | Any logged-in user | All | 200 | Baseline (values: **PD-05**) |
| EP-ADM-17 | GET | `/priorities` | Priority lookup | Any logged-in user | All | 200 | Baseline (values: **PD-05**) |
| EP-ADM-18 | POST | `/teams` | Create a team | None until PD-17 | None | 201 | **Provisional (PD-17)** |
| EP-ADM-19 | PUT | `/teams/{teamId}` | Change a team | None until PD-17 | None | 200 | **Provisional (PD-17)** |
| EP-ADM-20 | PUT | `/teams/{teamId}/members` | Set team members | None until PD-17 | None | 200 | **Provisional (PD-17)** |
| EP-ADM-21 | GET | `/system-settings` | List system settings (non-secret) | PRM-AUD-03 | SA | 200 | **Provisional (PD-28)** |
| EP-ADM-22 | PUT | `/system-settings/{settingKey}` | Change a setting | PRM-AUD-03 | SA | 200 | **Provisional (PD-28)** |

### 16.2 Users (EP-ADM-01 to EP-ADM-09)

*FR-AUTH-009, GAR-07 to GAR-09; `database_design.md` §6.5*

**User resource**

| Field | Type | Source |
|---|---|---|
| `userId` | integer | `Employees.EmployeeId` |
| `employeeNumber` | string or null | `EmployeeNumber` (whether one exists: PD-74) |
| `fullName` | string | `FullName` (up to 150) |
| `workEmail` | string | `WorkEmail` (unique, up to 256) |
| `jobTitle` | string or null | `JobTitle` (up to 100) |
| `role` | object | `{ code, name }` (one role per user, `database_design.md` A-98; PD-42) |
| `tower` | object or null | `{ towerId, towerCode, towerName }`. Given where the role needs a tower. |
| `isActive` | boolean | `IsActive` |
| `deactivatedAt` | timestamp or null | `DeactivatedAt` |
| `createdAt`, `updatedAt` | timestamp | |

**Create** (`POST /users`): fields `fullName`, `workEmail`, `employeeNumber` (optional), `jobTitle` (optional), `roleCode`, `towerId` (where the role needs one). The way the user receives a first credential (temporary password, invitation, or company login) depends on PD-20 and PD-64, so the response does **not** contain a password.

**Change** (`PATCH`): `If-Match` required. Rules: only a Super Admin; a Super Admin cannot change their own role (GAR-07) and cannot deactivate their own account (**Proposed**, API-A-12, to avoid locking everyone out). Changing the role or tower of a user who has open assignments is a policy point (PD-48): until decided the API refuses with 409 `BUSINESS_RULE_VIOLATION`.

**Deactivate:** sets `isActive = false` and `deactivatedAt`. The user cannot log in and every token stops working at once (GAR-08). The event `UserDeactivated` is saved. What happens to the user's open assignments is open (PD-48).

**List filters:** `roleCode`, `towerId`, `isActive`, `q` (name or email), plus paging and sorting. All user actions are audited (GAR-09).

**Contact channels (Provisional):** `GET` returns, per channel (`WHATSAPP`, `EMAIL`, `PHONE`), the **masked** value, `isPrimary`, `isVerified`, `consentStatus` (`GRANTED`, `WITHDRAWN`, `NOT_RECORDED`), `consentRecordedAt`, and `consentSource`. `PUT` sets them; the full value is accepted on write and never returned. Where contact data comes from, consent rules, contact hours, and the time zone are open (PD-16, PD-64). Who maintains contact data is not in the matrix.

### 16.3 Towers (EP-ADM-10 to EP-ADM-13)

*FR-TWR-001, FR-TWR-002, FR-TWR-005; PRM-TWR-01, 02; `database_design.md` §6.1*

- **Tower resource:** `towerId`, `towerCode` (up to 20), `towerName` (up to 100), `description` (up to 250), `isActive`, and, on the single-tower read, `towerLeads` (users with the role `TOWER_LEAD` in that tower).
- The seven initial towers come from the PDF (FR-TWR-001).
- **Create and change** need `If-Match`. Code and name must be unique (409 `DUPLICATE_RESOURCE`).
- **Deactivating** a tower stops new submissions to it. It does not change existing innovations. Whether a tower can be deactivated while it has open innovations is open (PD-10).
- **Tower Lead of a tower:** the Tower Lead is the user with the role `TOWER_LEAD` and that tower (`database_design.md` A-106). It is set through the user endpoints (PRM-AUTH-03). A tower with no Tower Lead, or several, is open (PD-32): `towerLeads` shows what exists, and the Pending Approvals routing follows the decision.

### 16.4 Roles and Permissions (EP-ADM-14, EP-ADM-15)

Read-only. The six roles are fixed (AD-12). The permission matrix is reference data that changes only through a controlled, documented change (a new approved version of `user_roles_and_permissions.md`), **not** through this API. EP-ADM-15 returns, for a role, the granted permissions (`PRM-xxx`) and their scope. A permission with no row does not appear (A-99).

### 16.5 Lookups (EP-ADM-16, EP-ADM-17)

Return the status codes and priority codes with names and sort order. The values are **indicative** until PD-05 is decided. These lists let the frontend avoid fixing them in code.

### 16.6 Teams (EP-ADM-18 to EP-ADM-20)

**Provisional (PD-17).** What a team is, who is accountable, and who updates progress and receives reminders are not defined, and no role has permission to manage teams. The endpoints show the intended shape (`teamName` up to 150, optional `towerId`, optional `leadEmployeeId`, member list) so the contract is ready. They are disabled until PD-17.

### 16.7 System Settings (EP-ADM-21, EP-ADM-22)

*PRM-AUD-03; `database_design.md` §12.3; **Provisional (PD-28):** the content of the System Settings and Notification Configuration screens is not defined.*

`GET` returns `settingKey`, `settingValue`, `valueType` (text, number, flag), `description`, `updatedAt`, `updatedBy`. `PUT` changes one value. Only **non-secret** values are stored. Each key has its own validation rule once the list of keys is decided. Every change is audited. Attachment limits (PD-09), the retention periods (PD-19), and similar values are expected here.

---

## 17. Assumptions

These assumptions are made by this document and are **not confirmed**. They extend the assumptions of the earlier documents. The prefix **API-A-** avoids the numbering clash described in the introduction.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| API-A-01 | The base path is `/api/v1`. | Allows the contract to grow without breaking clients. | PD-95 |
| API-A-02 | The Innovation Code (for example `INV-1001`) is the public identifier of an innovation in the URL. The internal number is not exposed. | The code is already shown to users (PDF §2). | PD-96, PD-05 |
| API-A-03 | A record outside the caller's scope returns 404, not 403. | Does not reveal that the record exists. | PD-97 |
| API-A-04 | Tower Lead approval/rejection/modification is supported by the PDF. Tower Lead assignment is a proposal based on the portal screen, not a confirmed permission; assignment remains disabled pending PD-06. | PDF §4 Step 2–3, §12; FRD A-09; role matrix. | PD-06 |
| API-A-05 | An innovation can have only one `PENDING` extension request at a time. | Gives the pending-extension check (PDF §5.3 d) a clear answer. | PD-11 |
| API-A-06 | Lists default to 20 items and allow at most 100. | Protects performance. | PD-100 |
| API-A-07 | When several active reminder rules could apply, the most specific scope is used. | Needed once scope types other than `GLOBAL` exist. | PD-29 |
| API-A-08 | A step of kind `ESCALATION` uses `AFTER_DEADLINE`. | An escalation is for innovations past their date (PDF §5.2, Day 16). | PD-27 |
| API-A-09 | One active template per notification type, channel, and language. | Avoids two texts for the same message. | PD-28 |
| API-A-10 | An audit search must include a time range. | Prevents full-log scans. | PD-31 |
| API-A-11 | Reading the audit log is itself recorded. | Auditability. | PD-30 |
| API-A-12 | A Super Admin cannot deactivate or change the role of their own account. | Prevents loss of all administrators. | GAR-07 |
| API-A-13 | An `Idempotency-Key` is valid for 24 hours, per user and endpoint. | Covers retries and slow networks. | PD-100 |
| API-A-14 | 400 is used for requests that cannot be read, and 422 for values that fail validation. | Lets the frontend tell the two apart. | PD-100 |
| API-A-15 | The rate-limit numbers in Section 15.8 are starting values. | Typical for a business application. Not from the PDF. | PD-100 |
| API-A-16 | Access token 15 minutes; refresh token 30 minutes idle and 8 hours absolute. | Matches the 30-minute inactivity rule (A-24). | PD-20, PD-69 |
| API-A-17 | `description` allows up to 4000 characters. | The database allows more; a limit protects the screens. | PD-77 |
| API-A-18 | The `ETag` is built from the row version where the table has one, and from the last-update time where it does not. | Not every table has a row version (Section 18.3). | PD-101 |
| API-A-19 | Notification effects of an API call happen after the response, through events. | The Notification Engine is independent (PDF §5.4; AD-07). | — |
| API-A-20 | The Employee Dashboard content (own counts, nearest deadlines) is a proposal. | The PDF names the screen only. | PD-26 |
| API-A-21 | The **Team Progress** screen uses `GET /innovations?assigned=true&towerId=...`. There is no separate endpoint. | The same data and scope as the list. | FR-PRG-010 |
| API-A-22 | The notification history endpoint returns the notification log records. | FRD A-13. | — |

---

## 18. Pending Decisions and Open Questions

### 18.1 Earlier Decisions That Affect the API

The full definitions are in the earlier documents. This table shows which endpoints each one changes.

| ID | Topic | Endpoints Affected |
|---|---|---|
| PD-03 | Backend selection is confirmed as ASP.NET Core Web API using C#; no longer an open decision. |
| PD-04 | Single sign-on, languages | EP-AUTH-01; EP-NTF-09 to 11 |
| PD-05 | Innovation fields, statuses, priorities, ID format | EP-INV-01, 04; EP-ADM-16, 17; all innovation responses |
| PD-06 | Which role approves, assigns, sets dates, decides extensions, reviews, receives alerts | EP-APR-*, EP-ASN-01, 02, 04, EP-PRG-04, 05, EP-NTF-04 |
| PD-07 | Action after rejection | EP-APR-03 |
| PD-08 | Action after an unsatisfactory final review | EP-PRG-05 |
| PD-09, PD-61, PD-37 | Attachment rules, storage, scanning, confidentiality | EP-INV-07 to 10 |
| PD-10 | Tower selection, tower changes, several towers | EP-INV-01; EP-ADM-11, 13 |
| PD-11 | Extension process | EP-ASN-06 to 10 |
| PD-12 | Action for each pre-send check result | EP-ASN-02, 04, 08 (effect on planned notifications) |
| PD-13 | Retry rules | EP-NTF-16 |
| PD-14 | Meaning of performance; report content, export | EP-DSH-02, 03; EP-RPT-*; export |
| PD-15, PD-62, PD-65 | Delivery tracking, provider route and template approval | EP-NTF-16; EP-NTF-10, 11 |
| PD-16, PD-64 | Contact details, consent, time zone, employee master data | EP-ADM-08, 09 |
| PD-17 | Team assignments | EP-ASN-01 (`TEAM`), EP-ASN-13, EP-ADM-18 to 20, EP-PRG-01 |
| PD-19 | Data retention | EP-NTF-01; EP-AUD-* |
| PD-20, PD-69 | Authentication rules, token mechanism, refresh and cancellation | EP-AUTH-01, 03, 05; EP-ADM-02, 07 |
| PD-21 | Decision comment | EP-APR-02 to 05 |
| PD-22 | Edit or withdraw after submission | EP-INV-04, 10 |
| PD-23 | Progress update content and rules | EP-PRG-01, 03 |
| PD-24, PD-25 | Definitions of counts and overdue | EP-DSH-01; EP-RPT-03, 05; EP-INV-02 (`overdue`) |
| PD-26 | Job frequency, dashboard refresh, filters, content | EP-DSH-01; EP-NTF-01 filters |
| PD-27 | Escalation levels and repetition | EP-NTF-04, 06, 14 |
| PD-28 | Message content, templates, system settings content | EP-NTF-09 to 11; EP-ADM-21, 22 |
| PD-29 | Reminder rule scope, "Day n", weekends | EP-NTF-04, 06 |
| PD-30 | Who sees histories, logs, personal data | EP-NTF-01, 14, 15; EP-APR-05; EP-AUD-* |
| PD-31 | Audit scope and retention | EP-AUD-* |
| PD-32 | Tower with no or several Tower Leads | EP-APR-01; EP-ADM-12 |
| PD-36 | Hosting and environments | CORS, HTTPS settings, OpenAPI exposure |
| PD-40 | Alert owner | Monitoring (Section 15.11) |
| PD-41 | Screens for Innovation Manager and Project Manager | Dashboards for those roles |
| PD-42 | Several roles per user | EP-ADM-02, 04 |
| PD-43, PD-44, PD-45 | Super Admin and Management access to records; who sees which dashboards and reports | EP-INV-02, 03; EP-DSH-*; EP-RPT-* |
| PD-46 | Link between innovation and Project Manager | EP-ASN-11; Project Manager scope |
| PD-47 | Conflict-of-interest rules | EP-APR-02 to 04; EP-ASN-01 |
| PD-48 | Open work when a user changes role or tower, or leaves | EP-ADM-04, 05 |
| PD-49 | Duplicate ideas | EP-INV-01 |
| PD-51, PD-52 | Same-tower assignment; default or maximum duration | EP-ASN-01, 04 |
| PD-53, PD-54 | Evidence for completion; reopening | EP-PRG-03 to 05 |
| PD-73 | Effect of a rule change on planned notifications | EP-NTF-06 |
| PD-74 | Login identifier and employee number | EP-AUTH-01; EP-ADM-02 |
| PD-75, PD-76 | Full message text stored; client address in audit | EP-NTF-01; EP-AUD-01, 02 |
| PD-77 | Text limits; trend reports | Field limits; Section 11.6 |

### 18.2 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-95 | Use the version prefix `/api/v1`, or the exact PDF paths `/api/...`? | Affects every URL (Section 5.1). | `api_endpoints.md` | Open |
| PD-96 | Use the Innovation Code (`INV-1001`) as `{id}` in URLs, or the internal numeric ID? | Affects every innovation URL. The code format is itself pending (PD-05). | `api_endpoints.md` | Open |
| PD-97 | For a record outside the caller's scope, return 404 (proposed) or 403? | Affects every record endpoint (Section 4.5). Left open in `low_level_design.md` §13.2. | `api_endpoints.md` | Open |
| PD-98 | Who has authority to assign an innovation and who sets its target completion date? Should the target date be part of the assignment request or a separate action? | The assign endpoint remains disabled until both permissions are confirmed. | `api_endpoints.md` | Open |
| PD-99 | Which permission lets the Tower Lead list employees and teams to choose an assignee? | EP-ASN-12 and EP-ASN-13 have no permission in the matrix. | `user_roles_and_permissions.md` update | Open |
| PD-100 | Approve the API conventions: page size limits, 400 versus 422, the idempotency key lifetime, rate-limit values, and text length limits. | Sections 5, 13, 14, and 15.8 use proposed values. | `api_endpoints.md` | Open |
| PD-101 | Concurrency tokens: `database_design.md` lists a row version only on Innovations, Employees, and Planned_Notifications. Add one to Towers, Reminder_Rules, Notification_Templates, Teams, and System_Settings, or build the `ETag` from the last-update time? | `If-Match` is used on updates of these resources (Section 5.8). | `database_schema.sql` | Open |
| PD-102 | Use the proposed own error format (Section 14.2), or the standard "problem details" format for HTTP APIs? | Affects every error response. | `api_endpoints.md` | Open |

### 18.3 Issues Found in the Earlier Documents

These were found while mapping endpoints. **They are listed, not corrected.** No approved decision has been changed. Each needs your decision or a correction in the earlier document.

| # | Issue | Where | Effect on the API |
|---|---|---|---|
| 1 | Assumption numbers A-92 to A-108 are used with different meanings in `low_level_design.md` and `database_design.md` (for example, A-96 is "request key" in one and "append-only logs" in the other). | `low_level_design.md` §17; `database_design.md` §17 | References such as "A-96" are ambiguous. This document uses the prefix API-A- for its own and names the document when it cites an A-number from another. |
| 2 | The matrix grants neither assignment (PRM-ASN-01) nor target-date setting (PRM-DLN-01) to a role until the authority decision is made, although a date is required at assignment. | `user_roles_and_permissions.md` §5.2 | PD-06, PD-98. |
| 3 | The Tower Lead's right to enter a decision comment (PRM-APR-06) is "?". Rejecting or asking for modification **without being able to say why** is hard to use. | `user_roles_and_permissions.md` §5.2; PD-21 | The `comment` field is documented but refused until PD-21. Deciding PD-21 early is recommended. |
| 4 | The final review (PRM-PRG-03) is granted to no role, so no innovation can be completed through the API. | `user_roles_and_permissions.md` §5.2; PD-06 | EP-PRG-04 is disabled. PD-06 is the most blocking decision. |
| 5 | No permission covers listing employees or teams for assignment. | `user_roles_and_permissions.md` | PD-99. |
| 6 | A row version (for `If-Match`) is defined for only three tables. | `database_design.md` A-107 | PD-101. |
| 7 | All documents are "Draft v0.1, Pending review and approval". The decisions marked "approved" in the project instructions are treated as the baseline. | All | This document follows them. If a document changes after approval, this one is reviewed. |

---

## Appendix A: Traceability from Functional Requirements to Endpoints

"Background" means the behaviour is done by the Notification Engine or a scheduled job and has no API endpoint. "Policy" means the behaviour is part of how several endpoints work.

| Module | Requirement | Endpoint(s) or Section |
|---|---|---|
| AUTH | FR-AUTH-001 | EP-AUTH-01 |
| AUTH | FR-AUTH-002 | EP-AUTH-04; Section 4 |
| AUTH | FR-AUTH-003 | Section 4 (every endpoint) |
| AUTH | FR-AUTH-004 | EP-INV-02, EP-INV-03, EP-APR-01 (scope own tower) |
| AUTH | FR-AUTH-005 | EP-INV-02, EP-INV-03, EP-INV-06 (scope own) |
| AUTH | FR-AUTH-006 | EP-INV-02 (scope all) |
| AUTH | FR-AUTH-007 | EP-NTF-03 to 11, EP-ADM-01 to 22 |
| AUTH | FR-AUTH-008 | EP-DSH-01 to 03, EP-RPT-01 to 05 |
| AUTH | FR-AUTH-009 | EP-ADM-01 to 07 |
| AUTH | FR-AUTH-010 | EP-AUTH-01, 03, 05; EP-ADM-07 (Provisional, PD-20) |
| SUB | FR-SUB-001 to 007 | EP-INV-01 |
| SUB | FR-SUB-008 | EP-INV-07 to 10 (Provisional, PD-09) |
| SUB | FR-SUB-009 | EP-INV-06 |
| SUB | FR-SUB-010 | EP-INV-04, EP-INV-05 |
| SUB | FR-SUB-011 | EP-INV-04 (Provisional, PD-22) |
| TWR | FR-TWR-001, 002 | EP-ADM-10, 11, 12, 13 |
| TWR | FR-TWR-003 | EP-INV-02 (`towerId`) |
| TWR | FR-TWR-004, 005 | EP-ADM-02, 04, 12 |
| TWR | FR-TWR-006 | EP-DSH-01 (Tower dashboard) |
| TWR | FR-TWR-007 | EP-INV-02 |
| APR | FR-APR-001 | EP-APR-01 |
| APR | FR-APR-002 | EP-INV-03 |
| APR | FR-APR-003, 004 | EP-APR-02, 03, 04 |
| APR | FR-APR-005, 006, 007 | EP-APR-02, 03, 04 respectively |
| APR | FR-APR-008 | EP-APR-02 to 04 `comment` (Provisional, PD-21) |
| APR | FR-APR-009 | EP-APR-05 |
| APR | FR-APR-010 | `submissionVersion`; `CONFLICT_ALREADY_DECIDED` (Section 7.4) |
| ASN | FR-ASN-001 to 005 | EP-ASN-01 |
| ASN | FR-ASN-006 | EP-ASN-02 (Provisional, PD-06, PD-12) |
| ASN | FR-ASN-007 | EP-INV-02, EP-INV-03, EP-INV-06 |
| ASN | FR-ASN-008 | EP-ASN-13, EP-ADM-18 to 20 (Provisional, PD-17) |
| DLN | FR-DLN-001 | EP-ASN-01, EP-ASN-04 |
| DLN | FR-DLN-002 | Section 14.5 |
| DLN | FR-DLN-003 | EP-INV-02, 03, 06 |
| DLN | FR-DLN-004 | Background |
| DLN | FR-DLN-005 | `isOverdue`; EP-INV-02 `overdue`; EP-RPT-05 |
| DLN | FR-DLN-006 | EP-ASN-06, 07, 10 |
| DLN | FR-DLN-007 | EP-ASN-08, EP-ASN-05 |
| DLN | FR-DLN-008 | EP-ASN-04, EP-ASN-08 (events) |
| PRG | FR-PRG-001 to 006 | EP-PRG-01, EP-PRG-02 |
| PRG | FR-PRG-007 | EP-PRG-03 |
| PRG | FR-PRG-008 | EP-PRG-04 (Provisional, PD-06) |
| PRG | FR-PRG-009 | EP-PRG-05 (Provisional, PD-08) |
| PRG | FR-PRG-010 | EP-INV-02 (`assigned=true`) |
| PRG | FR-PRG-011 | EP-INV-02, EP-PRG-02 |
| NTF | FR-NTF-001 | EP-NTF-04, EP-NTF-13 |
| NTF | FR-NTF-002, 003 | Background |
| NTF | FR-NTF-004 to 006 | Background (channel adapters); EP-NTF-16 (delivery status) |
| NTF | FR-NTF-007 | EP-NTF-03 to 08 |
| NTF | FR-NTF-008 | EP-NTF-04, 06; events from EP-ASN-01 |
| NTF | FR-NTF-009 | EP-NTF-04, EP-NTF-12 |
| NTF | FR-NTF-010 | EP-NTF-04 (`MANAGER_ALERT` step; Provisional, PD-06) |
| NTF | FR-NTF-011 | EP-NTF-09 to 11 (Provisional, PD-28) |
| NTF | FR-NTF-012, 013 | EP-ADM-08, 09 (Provisional, PD-16) |
| NTF | FR-NTF-014 to 016 | Background (events `ProgressUpdated`, `DeadlineExtended`, `AssignmentChanged`, `InnovationCompleted`) |
| NTF | FR-NTF-017 | EP-NTF-01, EP-NTF-02 |
| NTF | FR-NTF-018 | Background; EP-NTF-16 |
| ESC | FR-ESC-001 | Background |
| ESC | FR-ESC-002, 003 | EP-NTF-04 (`ESCALATION` step) |
| ESC | FR-ESC-004 | EP-NTF-04, EP-NTF-06 |
| ESC | FR-ESC-005, 009 | EP-NTF-14, EP-NTF-15 |
| ESC | FR-ESC-006 | Background (`InnovationCompleted`) |
| ESC | FR-ESC-007 | EP-NTF-04 `escalationLevel` (Provisional, PD-27) |
| ESC | FR-ESC-008 | EP-INV-02 (`overdue=true`), EP-RPT-05 |
| ESC | FR-ESC-010 | Background (policy, PD-12) |
| DSH | FR-DSH-001 to 009 | EP-DSH-01, EP-DSH-02, EP-DSH-03 |
| DSH | FR-DSH-010 | EP-DSH-01 |
| RPT | FR-RPT-001 to 005 | EP-RPT-01 to 05 |
| RPT | FR-RPT-006 | Scope on every report |
| RPT | FR-RPT-007 | Section 11.2 (export, Provisional, PD-14), Section 11.3 |
| RPT | FR-RPT-008 to 011 | EP-NTF-01, EP-NTF-02 |
| AUD | FR-AUD-001 | Created by the system in every use case; read through EP-AUD-01 |
| AUD | FR-AUD-002 | `405` on write methods (Section 12) |
| AUD | FR-AUD-003 | EP-AUD-01 to 03 (Provisional, PD-30, PD-31) |
| AUD | FR-AUD-004 | EP-ADM-01 to 22, EP-NTF-03 to 11 |

Every functional requirement with an API effect is covered. Requirements that are fully background behaviour (scheduling, sending, pre-send checks, overdue detection, cancellation) have no endpoint by design, because the PDF requires them to run without a logged-in user (PDF §5.4).

---
