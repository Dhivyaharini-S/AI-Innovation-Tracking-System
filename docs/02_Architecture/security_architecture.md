# Security Architecture

## 1. Scope
This is a security design baseline for the React, ASP.NET Core Web API and SQL Server solution. It is not a completed threat model, penetration test or security certification.

## 2. Security boundaries
- Browser: React application; never trusted to enforce permissions.
- API: authentication, authorization, validation and workflow enforcement.
- Database: private application data store; never accessed directly by the browser.
- Background worker: trusted server-side process with least-privilege database/provider access.
- External providers: Meta WhatsApp Cloud API and configurable email/telephony services.
- Optional AI provider: disabled until use case and data-sharing approval.

## 3. Identity and authentication
- Use JWT access tokens for API authentication and refresh-token support as selected in BQ-40.
- Store password hashes using a supported ASP.NET Core Identity/password-hashing implementation; never store plaintext passwords.
- Enforce strong password policy, account lockout, access-token expiry, refresh-token lifecycle and password-expiration rules.
- Exact token lifetimes, lockout thresholds and password-expiration values remain open.
- Derive actor identity from validated token claims, never from a request-supplied actor ID.

## 4. Authorization
- Enforce authorization in ASP.NET Core policies/services for every protected operation.
- Use the six approved roles only.
- Support multiple roles per user (BQ-35), but permission composition/precedence and self-approval rules remain open. Until approved, apply deny-by-default and do not infer permission from a role combination.
- Apply record-level and tower-level scope in addition to role permission.
- Management is read-only (BQ-38).
- Super Admin alone manages employee accounts and role assignments (BQ-39).
- Innovation Manager permissions and exclusions follow BQ-36.
- Project Manager permissions and exclusions follow BQ-37.
- Tower Lead scope and secondary-tower behavior require the open decision register.
- Team Lead is an assignment responsibility, not a system role.

## 5. API and application protection
- Validate all input server-side, including lengths, required values, identifiers and state transitions.
- Use explicit workflow commands; reject arbitrary status changes.
- Return consistent 400, 401, 403, 404 and 409 responses without exposing stack traces or secrets.
- Apply pagination and bounded filters to collection endpoints.
- Use anti-abuse/rate limiting for authentication and sensitive endpoints.
- Use concurrency control for competing approvals, assignment changes and extension decisions.
- Protect file upload/download with authorization, type/size checks, malware scanning and non-public storage. Exact upload limits/provider remain open.

## 6. Secrets and integrations
- Keep JWT signing keys and provider credentials in environment/secret-management services, not source control.
- Validate provider webhook signatures/tokens before processing callbacks.
- Minimise personal and confidential information in notification payloads.
- Apply least-privilege provider scopes and rotate credentials.
- Do not transmit company-confidential data to an AI provider without explicit organisational approval.

## 7. Data protection and audit
- Record actor, action, target, timestamp and relevant outcome for sensitive workflow transitions.
- Protect audit and notification logs with role/scope checks.
- Do not log passwords, access/refresh tokens, API keys or unnecessary personal data.
- Notification-history retention is configurable by Super Admin (BQ-43); audit-log retention requires a separate approved policy.
- Use encrypted transport; encryption-at-rest configuration depends on the selected SQL Server hosting/environment.

## 8. Threats and mitigations
| Threat | Minimum mitigation |
|---|---|
| Broken object-level authorization | Check role and record/tower scope on every request |
| Privilege escalation via multiple roles | Deny by default until permission-composition rules are approved |
| Token theft/replay | Short-lived access tokens, refresh-token rotation/revocation, HTTPS |
| SQL injection | EF Core parameterization; avoid unsafe dynamic SQL |
| Stored/reflected XSS | Output encoding and safe UI rendering |
| Malicious attachments | Type/size validation, malware scanning, private storage |
| Duplicate notification sends | Durable idempotency key and atomic claim/processing |
| Forged provider callbacks | Verify provider signatures/tokens |
| Secret leakage | Secret manager/environment settings and log redaction |
| Unauthorized AI data disclosure | AI runtime disabled pending explicit approval |

## 9. Security verification
Test all six roles, multi-role combinations, cross-tower access, direct object-ID access, read-only Management, Super Admin-only user administration, Innovation Manager exclusions, Project Manager exclusions, token expiry/revocation, lockout, upload abuse and webhook validation.

## 10. Open items
See [Open Questions and Assumptions](../01_Requirements/open_questions_and_assumptions.md), especially OQ-01, OQ-02, OQ-16 to OQ-20. Numeric security settings and hosting controls must be approved before production.
