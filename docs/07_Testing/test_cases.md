# Test Cases

## Test conventions
These are planned tests, not executed results. Expected outcomes follow the PDF and BQ-01 to BQ-46. Cases with unresolved rules are marked blocked.

## Submission and review
| ID | Scenario | Expected result |
|---|---|---|
| TC-001 | Submit all eight mandatory fields | Accepted |
| TC-002 | Omit any mandatory field | Validation blocks submission |
| TC-003 | Submit without attachment | Allowed |
| TC-004 | Edit after submission without reviewer request | Denied |
| TC-005 | Edit after reviewer requests modification | Allowed within workflow window |
| TC-006 | Request withdrawal | Await Tower Lead approval |
| TC-007 | Possible duplicate found | Flagged for Tower Lead disposition |
| TC-008 | Reject without reason | Blocked |
| TC-009 | Reject with reason | Rejection recorded |
| TC-010 | Resubmit rejected item | Allowed within configured attempt limit |
| TC-011 | Innovation Manager override | Permitted; original and override decisions retained |

## Assignment and progress
| ID | Scenario | Expected result |
|---|---|---|
| TC-020 | Assign to one employee | Accepted |
| TC-021 | Assign to one team with Team Lead | Accepted |
| TC-022 | Assign employee and team simultaneously | Rejected |
| TC-023 | Project Manager changes assignment | Forbidden |
| TC-024 | Tower Lead/Innovation Manager changes assignment | Allowed within scope |
| TC-025 | Reassignment occurs | Deadline and reminder schedule unchanged |
| TC-026 | Assigned employee/Team Lead updates progress | Manual update recorded |

## Deadline and completion
| ID | Scenario | Expected result |
|---|---|---|
| TC-030 | Non-Project Manager decides extension | Forbidden |
| TC-031 | Project Manager decides extension | Decision recorded |
| TC-032 | Extension pending | Normal reminders continue; overdue escalation pauses |
| TC-033 | Completion summary omitted | Blocked |
| TC-034 | Completion summary supplied, no attachment | Allowed |
| TC-035 | Employee submits completion | Pending Project Manager review, not Completed |
| TC-036 | Return-for-rework without reason | Blocked |
| TC-037 | Project Manager approves completion | Status becomes Completed |

## Notifications
| ID | Scenario | Expected result |
|---|---|---|
| TC-040 | Completed innovation has pending reminders | Reminders stop |
| TC-041 | WhatsApp transient failure | Configured retry occurs |
| TC-042 | WhatsApp retries exhausted | Email fallback attempted |
| TC-043 | Phone number missing | Email only plus administrator warning |
| TC-044 | Ultimate delivery failure | Administrator and responsible manager alerted; failure logged |
| TC-045 | Same due event is processed twice | Duplicate send prevented |
| TC-046 | Day 15 and Day 16 events | Manager alert and overdue escalation are distinct |

## Roles and reporting
| ID | Scenario | Expected result |
|---|---|---|
| TC-050 | Management attempts edit | Denied; permitted viewing remains read-only |
| TC-051 | Innovation Manager manages user roles | Denied |
| TC-052 | Super Admin creates seventh role | Denied |
| TC-053 | User holds multiple roles | Effective permissions follow approved precedence/scope rule; blocked pending clarification |
| TC-054 | Apply all ten report filters | Correct filtering within RBAC scope |
| TC-055 | Calculate three completion rates | Matches BQ-42 formulas |

## Blocked edge cases
Zero denominator; rejected/withdrawn/cancelled/resubmitted metric treatment; historical attribution after reassignment/tower change; numeric retry defaults; administrator recipient role; exact security thresholds. Approve rules before locking expected results.