# Open Questions and Assumptions Register

**Status:** Open-item register; no unresolved value in this document is an approved default.

## 1. Confirmed baseline
- Primary business source: original 28-page project requirement PDF.
- Clarified business decisions: BQ-01 to BQ-46 in [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md).
- Selected stack: React JS, Bootstrap, C# / ASP.NET Core Web API, SQL Server, EF Core, JWT, RBAC and REST.
- Approved roles: Super Admin, Innovation Manager, Tower Lead, Employee, Project Manager and Management.
- A Team Lead is a designation for a team assignment, not a seventh system role.

## 2. Decisions still required
| ID | Open question | Why it matters | Owner to confirm |
|---|---|---|---|
| OQ-01 | Multiple-role permission composition, conflict precedence and self-approval prevention | Secure authorization | Project owner/security reviewer |
| OQ-02 | Exact Tower Lead scope for secondary tower memberships and cross-tower records | Record visibility and review routing | Business owner |
| OQ-03 | Who creates the initial assignment after approval | Workflow and API authorization | Business owner |
| OQ-04 | Team membership lifecycle and how a Team Lead is appointed/replaced | Team assignment accountability | Business owner |
| OQ-05 | Withdrawal approval result, resulting status and notification behavior | Lifecycle completeness | Business owner |
| OQ-06 | Whether modification requests count toward the configurable resubmission limit | Attempt counting | Business owner |
| OQ-07 | Complete status catalogue and allowed transitions | Database/API consistency | Business owner |
| OQ-08 | Whether Innovation Manager override requires a reason | Audit and accountability | Business owner |
| OQ-09 | Default maximum resubmission attempts | Configuration seed | Admin/business owner |
| OQ-10 | Default progress update frequency | Reminder and monitoring configuration | Admin/business owner |
| OQ-11 | Default WhatsApp retry count and retry interval | Delivery behavior | Admin/business owner |
| OQ-12 | Default system time zone | Schedule calculation | Admin/business owner |
| OQ-13 | Administrator role/recipient for missing-phone and ultimate-delivery-failure alerts | Escalation routing | Business owner |
| OQ-14 | Responsible-manager resolution and post-Day-16 escalation sequence/frequency | Escalation routing | Business owner |
| OQ-15 | Reporting treatment of rejected, withdrawn, resubmitted and zero-denominator records | KPI correctness | Business owner |
| OQ-16 | JWT access/refresh lifetimes, lockout thresholds and password-expiration settings | Security configuration | Security owner |
| OQ-17 | Attachment storage, file type/size limits, malware scanning and retention | Secure file handling | Technical/security owner |
| OQ-18 | Email and telephony vendors, callback authentication and phone-call retry rules | Integration implementation | Technical owner |
| OQ-19 | Hosting, CI/CD, backup, RPO/RTO, availability and performance targets | Production readiness | Operations owner |
| OQ-20 | AI provider, credentials, runtime purpose and approved AI features | AI scope/privacy | Business/security owner |
| OQ-21 | Category, business-impact, estimated-effort and priority value catalogues | Data validation/reporting | Business owner |
| OQ-22 | Whether the initial sample reminder schedule values are seeded as defaults or merely examples | Configuration behavior | Business owner |

## 3. Explicit assumptions that must not be mistaken for decisions
- The sample Day 1–Day 16 schedule is the initial example schedule from the PDF; BQ-24 makes the schedule configurable.
- The SQL schema uses extensible text/reference fields where the approved catalogue is not supplied.
- A database constraint can enforce at most one primary tower membership; service-level transactional validation must ensure each active employee has exactly one.
- Permission checks must fail closed when role composition or record scope is unresolved.
- AI integration remains disabled until a runtime use case and provider are approved.

## 4. Decision control
For each OQ, record decision ID, selected answer, decision maker, approval date, affected documents, implementation impact and test cases. Update all affected documents in the same change set. Do not close an item by guessing.
