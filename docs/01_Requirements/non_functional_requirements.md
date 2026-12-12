# Non-Functional Requirements

## 1. Purpose
Define quality attributes and operational controls. The PDF identifies security, performance, scalability, reliability, availability, maintainability, auditability and data privacy as NFR topics, but does not supply numeric service-level targets.

## 2. Security
- NFR-SEC-01: Enforce authentication and server-side authorization on every protected API.
- NFR-SEC-02: Apply least privilege and enforce tower/data scope in addition to role membership.
- NFR-SEC-03: Use strong password policy, repeated-failure lockout, expiring JWT access tokens, refresh tokens and password-expiration rules (BQ-40).
- NFR-SEC-04: Store secrets outside source control; never commit connection strings with credentials, JWT signing keys or provider tokens.
- NFR-SEC-05: Validate and safely store uploaded attachments; enforce access checks on download.
- NFR-SEC-06: Protect provider callbacks and verify authenticity before updating delivery status.

## 3. Performance and scalability
- NFR-PERF-01: UI and API operations should be designed for responsive interaction under the organisation's expected load.
- NFR-PERF-02: Reports must use appropriate indexes and bounded queries.
- NFR-SCALE-01: Background notifications must operate independently of an employee browser session.
- NFR-SCALE-02: The design should allow independent scaling of web/API and background processing components.
- Numeric latency, throughput, concurrency and user-volume targets are not specified; obtain approval before performance acceptance testing.

## 4. Reliability and availability
- NFR-REL-01: Notification attempts, retries and final outcomes must be persisted so process restarts do not silently lose work.
- NFR-REL-02: Prevent duplicate sends when scheduled work is retried or runs concurrently.
- NFR-REL-03: A provider outage must not corrupt the innovation workflow; record failure and follow approved retry/fallback behavior.
- NFR-AVAIL-01: Define availability target and maintenance window before production deployment; the PDF gives no numeric SLA.

## 5. Maintainability and extensibility
- NFR-MAINT-01: Separate presentation, application/business logic, data access and external integrations.
- NFR-MAINT-02: Keep provider-specific email/telephony logic behind replaceable adapters.
- NFR-MAINT-03: Use configuration for approved reminder schedules, retries, time zone and retention settings.
- NFR-MAINT-04: Keep runtime AI-provider integration modular and disabled until approved.

## 6. Auditability and privacy
- NFR-AUD-01: Record actor, action and timestamp for sensitive workflow transitions.
- NFR-AUD-02: Restrict audit and notification logs to authorised users.
- NFR-PRIV-01: Minimise personal data in notification payloads and external-provider calls.
- NFR-PRIV-02: Do not send confidential company data to external AI tools without explicit organisational authorisation.
- NFR-PRIV-03: Apply configurable notification-history retention; other data-retention periods require separate approval.

## 7. Backup, recovery and operations
- Define backup frequency, retention, recovery point objective (RPO), recovery time objective (RTO), monitoring, alerting and operational ownership before production. These values are not stated in the PDF and remain open.
- Use structured application logs and health checks; avoid logging passwords, tokens or sensitive content.

## 8. Accessibility and compatibility
The PDF does not prescribe browser/device support or accessibility conformance. Define supported browsers, responsive breakpoints, keyboard behavior and accessibility target during UI design approval.

## 9. Acceptance
Each NFR requires measurable acceptance criteria before release. Do not invent numeric targets and present them as approved.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
