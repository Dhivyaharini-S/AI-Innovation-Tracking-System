# Notification Workflow

## 1. Purpose
Send automated follow-up messages independently of browser sessions, while checking live workflow state before each send.

## 2. Initial configurable schedule
| Timing | Channel/action |
|---|---|
| Day 1 | WhatsApp assignment confirmation |
| Day 3 | WhatsApp progress reminder |
| Day 5 | Email follow-up |
| Day 8 | WhatsApp progress request |
| Day 10 | Email formal reminder |
| Day 12 | Automated phone call |
| Day 14 | WhatsApp + Email final reminder |
| Day 15 | Manager alert |
| Day 16 | Overdue escalation to assigned employee and responsible manager (PDF) |

One common schedule applies across towers and priorities. Day 15 target-period alert and Day 16 overdue escalation are distinct. The PDF specifies the Day 16 employee + manager recipients; BQ-31 makes later escalation recipient(s) configurable. Schedule is configurable.

## 3. Pre-send checks
Before every notification, verify: innovation is not completed; whether the employee has updated progress; whether deadline has been extended; whether extension is pending; whether assignment changed; and whether the notification was already sent. Completed innovations stop all pending reminders.

## 4. Extension and assignment behavior
Pending extension: normal reminders continue against existing deadline; pause overdue escalation only. Assignment change: preserve existing deadline and schedule; new assignee follows the existing schedule; do not restart.

## 5. WhatsApp retry and fallback
On WhatsApp failure, retry according to configured maximum count and interval. After configured retries are exhausted, use email fallback. Retry count and interval are configurable; defaults unresolved.

## 6. Missing phone and final failure
Missing phone: email only and warn administrator; exact approved role receiving warning remains unresolved. Ultimate delivery failure: alert administrator and responsible manager and record failure in notification logs; exact administrator role remains unresolved.

## 7. Calendar and retention
Admin-configurable calendar-day/working-day mode, holiday calendar and system time zone. Super Admin configures notification-history retention. Audit-log retention is a separate decision.

## 8. Mermaid processing flow
```mermaid
flowchart TD
 A[Scheduler finds due event] --> B[Reload current innovation state]
 B --> C{Completed?}
 C -->|Yes| Z[Stop pending reminders]
 C -->|No| D{Extension pending and event is overdue escalation?}
 D -->|Yes| P[Pause overdue escalation]
 D -->|No| E{Already sent?}
 E -->|Yes| Q[Skip duplicate]
 E -->|No| F{Channel}
 F -->|WhatsApp| G[Send WhatsApp]
 G --> H{Success?}
 H -->|Yes| I[Log delivered]
 H -->|No| J[Retry configured count/interval]
 J --> K{Retries exhausted?}
 K -->|No| G
 K -->|Yes| L[Email fallback]
 F -->|Email| L
 F -->|Phone| M[Call provider]
 L --> N[Log outcome]
 M --> N
 N --> O{Final delivery failure?}
 O -->|Yes| R[Alert admin and responsible manager]
 O -->|No| S[Complete event]
```

## 9. Open points
Provider selection for email/telephony, retry numeric defaults, recipient mapping, template content/consent, callback verification, phone-call retry policy and exact time-zone scheduling semantics remain open.

## Document control

- Project: AI Innovation Tracking & Automated Follow-up Management System
- Status: Draft baseline for project-owner review
- Primary source: Original 28-page AI ALIA project requirement PDF
- Business-rule source: [Business Decision & Assumptions Register](business_decision_and_assumptions_register.md) (BQ-01–BQ-46)
- Implementation stack: React JS, Bootstrap, C# / ASP.NET Core Web API, Microsoft SQL Server, Entity Framework Core, JWT, RBAC, REST API.

**Interpretation rule:** The PDF establishes the business scenario and capabilities. The BQ register adds confirmed decisions. Items not settled by either source are labelled open; do not silently invent defaults. This document is a design baseline, not evidence that the feature has been implemented or tested.
