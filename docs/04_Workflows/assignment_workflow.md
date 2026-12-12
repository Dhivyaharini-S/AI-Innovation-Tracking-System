# Assignment Workflow

## 1. Purpose
Define the assignment rules after Tower Lead review and preserve the original deadline/reminder schedule when assignment changes.

## 2. Confirmed business rules
- An approved innovation is assigned to either one employee or one team, never both at the same time (BQ-12).
- Multiple individual assignees are not supported as a substitute for a team.
- A team assignment must have exactly one designated Team Lead coordinating the team and submitting progress updates (BQ-13). Team Lead is a responsibility/designation, not a seventh system role.
- Tower Lead and Innovation Manager may change assignments (BQ-14).
- Project Manager does not receive assignment-change permission (BQ-37).
- Reassignment preserves the existing deadline and reminder schedule; the new assignee follows the original schedule (BQ-18).

## 3. Workflow
1. Tower Lead reviews and approves an innovation.
2. Assignment is initiated by an authorized actor. The exact initial assignment actor remains open (OQ-03).
3. Actor selects exactly one target: an individual employee OR a team.
4. If a team is selected, exactly one active Team Lead designation must exist for that team assignment.
5. System validates the target, actor permission, tower scope and absence of another active assignment.
6. System records assignment history and activates the new assignment.
7. Existing target completion date and reminder schedule remain unchanged.
8. Assigned employee or Team Lead submits progress updates according to configurable frequency.
9. Tower Lead or Innovation Manager may change the assignment; Project Manager may not.
10. Every change records actor, timestamp, previous target, new target and reason if required by approved policy.

## 4. Validation and exception handling
- Reject requests containing both EmployeeId and TeamId.
- Reject requests containing neither EmployeeId nor TeamId.
- Reject a team assignment without one designated Team Lead.
- Reject unauthorized assignment changes.
- Prevent more than one active assignment per innovation.
- Do not restart or recalculate the original deadline/reminder sequence during reassignment.
- Preserve old assignment history for audit and reporting.

## 5. Mermaid diagram
```mermaid
flowchart TD
 A[Innovation approved] --> B[Authorized assignment actor]
 B --> C{Target type}
 C -->|Employee| D[Select one employee]
 C -->|Team| E[Select one team]
 E --> F{Exactly one Team Lead designated?}
 F -->|No| X[Reject assignment]
 F -->|Yes| G[Validate actor and scope]
 D --> G
 G --> H{Valid and no active assignment?}
 H -->|No| X
 H -->|Yes| I[Record assignment history]
 I --> J[Activate assignment]
 J --> K[Preserve deadline and reminder schedule]
 K --> L[Assigned employee or Team Lead updates progress]
```

## 6. Open items
Initial assignment authority, team membership management, Team Lead appointment/replacement, team assignment changes during active work, and whether a change reason is mandatory remain open. See OQ-03 and OQ-04.
