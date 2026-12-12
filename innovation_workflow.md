# Innovation Workflow

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `innovation_workflow.md`
**Location in repository:** `docs/04_Workflows/innovation_workflow.md`
**Stage:** Stage 4 – Workflow and Sequence Diagrams
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§4 Business Workflow, §5, §12, §15)
**Parent documents:** Stage 1 requirement documents (`business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md`), `system_architecture.md`, `database_design.md`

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
| 0.1 | 05-12-2026 | First draft prepared for review |

### Table of Contents

- [About This Document](#about-this-document)
- [1. Workflow Overview](#1-workflow-overview)
- [2. Complete Innovation Lifecycle Flowchart](#2-complete-innovation-lifecycle-flowchart)
- [3. Step Details](#3-step-details)
- [4. Alternate and Exception Flows](#4-alternate-and-exception-flows)
- [5. Status, Data, and Event Summary by Step](#5-status-data-and-event-summary-by-step)
- [6. Role Participation by Step](#6-role-participation-by-step)
- [7. Assumptions](#7-assumptions)
- [8. Pending Clarifications](#8-pending-clarifications)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Review and Approval](#appendix-b-review-and-approval)

---

## About This Document

### Purpose

This document describes the **complete lifecycle of an innovation** in the system, from the moment an employee submits an idea to reporting. For each of the 12 steps it states the **responsible role**, the **action performed**, the **input**, the **output**, and the **possible next steps**. It is the base for the other Stage 4 workflow documents (`approval_workflow.md`, `notification_workflow.md`, `escalation_workflow.md`) and for the activity and sequence diagrams.

### What This Document Does Not Do

- **It adds no approval rule that is not supported.** The PDF describes one review step by the Tower Lead with three possible decisions. This document does not add review levels, time limits, automatic approval, limits on resubmission, or any other approval policy. Where the PDF is silent, the point is marked **pending clarification**.
- It contains no source code.
- The technology stack is confirmed in `technology_stack.md`; this workflow document remains focused on business behavior.

### Labels

| Label | Meaning |
|---|---|
| **CONFIRMED** | The project PDF states it. The PDF section is shown. |
| **PROPOSED** | The PDF does not state it. It is the minimum behaviour needed to deliver a confirmed step, and it is an assumption that needs approval (Section 7). |
| **PENDING (PD-xx)** | The PDF does not give enough information. No rule exists yet. A decision is needed (Section 8). |

These labels follow `business_rules.md`. **Confirmed** is the same as *Stated*, and **Proposed** is the same as *Derived* in the earlier documents.

### Statuses Used

The PDF shows only one status in its sample record ("In Progress") and uses Approved, Completed, Pending, and Overdue as dashboard terms. The other status names in this document are **indicative** (A-10, PD-05): Submitted, Modification Requested, Rejected, Approved, Assigned, In Progress, Submitted for Review, Completed. Overdue is shown as a marker, and whether it is a status is pending (PD-05, PD-25).

### Identifiers Used from Other Documents

| Identifier | Meaning |
|---|---|
| BR, FR, NFR | Business, functional, and non-functional requirements |
| PRM-xxx-nn | Permissions in `user_roles_and_permissions.md` |
| RULE-xxx-nn | Rules in `business_rules.md` |
| APP-xx, NE-xx | Components in `system_architecture.md` |
| A-01 to A-114, PD-01 to PD-80 | Existing assumptions and pending decisions |
| WF-01 to WF-12 | The 12 workflow steps in this document |
| ALT-01 and onward | Alternate and exception flows in this document |
| A-115 onward, PD-81 onward | New in this document |

---

## 1. Workflow Overview

### 1.1 Purpose and Scope

The workflow covers one innovation from submission to reporting. It includes the manual steps done by users (submit, review, decide, assign, update progress, verify) and the automatic steps done by the system in the background (follow-up, overdue identification, escalation). The automatic steps run **without a user being logged in** (RULE-REM-02, RULE-DLN-03).

### 1.2 The 12 Steps at a Glance

| Step | Name | Responsible Role | Role Status | PDF §4 Step |
|---|---|---|---|---|
| WF-01 | Employee submits an innovation idea | Employee | CONFIRMED | Step 1 |
| WF-02 | Initial review | Tower Lead of the tower | CONFIRMED | Step 2 |
| WF-03 | Approval, rejection, or request for modification | Tower Lead of the tower | CONFIRMED (other manager roles PENDING, PD-06) | Step 3 |
| WF-04 | Innovation assignment | Tower Lead | PROPOSED (A-09); other roles PENDING (PD-06) | Step 4 |
| WF-05 | Target completion date allocation | Not stated in the PDF | PENDING (PD-06) | Step 5 |
| WF-06 | Progress updates | Assigned Employee | CONFIRMED | Step 6 |
| WF-07 | Follow-up monitoring | System (Automated Follow-up Engine); Super Admin configures the rules | CONFIRMED | Step 7 |
| WF-08 | Overdue identification | System | PROPOSED (A-115) | Steps 7 and 8 |
| WF-09 | Escalation | System, to the responsible manager | CONFIRMED (manager role PENDING, PD-06) | Step 8 |
| WF-10 | Completion (submission for review) | Assigned Employee | CONFIRMED | Step 9 |
| WF-11 | Final review | Manager (role not named in the PDF) | CONFIRMED (role PENDING, PD-06) | Step 10 |
| WF-12 | Reporting | Management (and other roles by scope) | CONFIRMED (other roles PENDING, PD-45) | Step 11 |

### 1.3 Mapping to the PDF Workflow

The PDF describes **11 steps** (§4). This document uses **12 steps**, as requested. The difference is one added step, "Overdue identification" (A-115). The table shows how the 12 steps map to the PDF.

| This Document | PDF §4 | Note |
|---|---|---|
| WF-01 Submission | Step 1 Innovation Submission | Same |
| WF-02 Initial review | Step 2 Initial Review | Same |
| WF-03 Decision | Step 3 Approval | Same. The PDF names the three decisions. |
| WF-04 Assignment | Step 4 Assignment | Same |
| WF-05 Target date | Step 5 Deadline Definition | Same |
| WF-06 Progress updates | Step 6 Progress Monitoring | The PDF says "the assigned employee updates the progress regularly". |
| WF-07 Follow-up monitoring | Step 7 Automated Follow-up | Same. Includes the deadline monitoring of PDF §4 Step 7. |
| WF-08 Overdue identification | Step 7 (monitoring) and Step 8 (escalation condition) | **Not a separate step in the PDF.** The PDF uses "overdue" (§5.2 Day 16, §12). Identifying it is a system action that precedes escalation (A-115). |
| WF-09 Escalation | Step 8 Escalation | Same |
| WF-10 Completion | Step 9 Completion | The PDF defines completion as the employee submitting the completed innovation for review. |
| WF-11 Final review | Step 10 Final Review | Same |
| WF-12 Reporting | Step 11 Reporting | Same |

### 1.4 Actors

*Source: PDF §3.1; `user_roles_and_permissions.md`*

| Actor | Part in the Lifecycle |
|---|---|
| Employee | Submits ideas (WF-01), updates progress (WF-06), submits the completed innovation (WF-10), and receives reminders (WF-07). |
| Tower Lead | Reviews and decides (WF-02, WF-03). Assigns (WF-04, assumption A-09). Sees tower progress. |
| Super Admin | Configures users, towers, reminder rules, escalation rules, and settings. Does not act on individual innovations in the PDF. |
| Innovation Manager | Monitors all innovation activities. Approval, assignment, deadline, and final review roles are pending (PD-06). |
| Project Manager | Monitors assigned innovations and deadlines. Other actions are pending (PD-06, PD-46). |
| Management | Views overall performance (WF-12). |
| "Manager" (role not named) | The PDF uses "manager" for the final review (Step 10), for escalation (Step 8), and for the manager alert (§5.2). The role is **pending** (PD-06). |
| System (Automated Follow-up Engine) | Runs WF-07, WF-08, and WF-09 in the background. It is not a user role. |
| External services | WhatsApp, Email, and Telephony/Voice providers that deliver the notifications. |

### 1.5 Indicative Status Lifecycle

The diagram shows how the status of an innovation could change as the steps are carried out. It is **indicative**. The status names are placeholders (A-10), and the two transitions marked "pending" have no decision yet. It is the same as the diagram in `business_rules.md` Section 10.3.

```mermaid
stateDiagram-v2
    state "Modification Requested" as ModReq
    state "In Progress" as InProgress
    state "Submitted for Review" as InReview
    [*] --> Submitted : WF-01 Employee submits
    Submitted --> Approved : WF-03 Tower Lead approves
    Submitted --> ModReq : WF-03 Tower Lead requests modification
    Submitted --> Rejected : WF-03 Tower Lead rejects
    ModReq --> Submitted : Employee resubmits
    Approved --> Assigned : WF-04 and WF-05 Assigned with a target date
    Assigned --> InProgress : WF-06 Progress updates start
    InProgress --> InReview : WF-10 Employee submits completed work
    InReview --> Completed : WF-11 Manager verifies
    InReview --> InProgress : Not satisfactory - pending PD-08
    Assigned --> Overdue : WF-08 Target date passes
    InProgress --> Overdue : WF-08 Target date passes
    Overdue --> InProgress : Deadline extended
    Overdue --> InReview : Employee submits completed work
    Completed --> [*]
    Rejected --> [*] : Next step pending PD-07
```

### 1.6 Confirmed Principles of the Lifecycle

These principles are stated in the PDF and run through all steps.

| # | Principle | Rule | Source |
|---|---|---|---|
| 1 | Only a logged-in employee submits an idea. | RULE-SUB-01 | PDF §4 Step 1 |
| 2 | Every innovation is linked to a tower, and goes to the Tower Lead of that tower. | RULE-SUB-02, RULE-SUB-04 | PDF §4 Step 2 |
| 3 | The Tower Lead decides: approve, reject, or request modification. | RULE-APR-02 | PDF §4 Step 3 |
| 4 | Only an approved innovation is assigned. | RULE-APR-03 | PDF §4 Step 4 |
| 5 | Every assigned innovation has a target completion date. | RULE-DLN-01 | PDF §4 Step 5 |
| 6 | Reminders and monitoring run in the background. | RULE-REM-02, RULE-DLN-03 | PDF §5.4 |
| 7 | An innovation not completed within its timeline is overdue and is escalated to the responsible manager. | RULE-DLN-04, RULE-ESC-01 | PDF §4 Step 8 |
| 8 | The manager verifies the implementation and marks the innovation as Completed. | RULE-CMP-02 | PDF §4 Step 10 |
| 9 | When an innovation is completed, all pending reminders stop automatically. | RULE-CMP-03, RULE-CAN-01 | PDF §5.3 |
| 10 | Every decision, notification, and escalation is recorded. | RULE-APR-04, RULE-REM-06, RULE-ESC-04 | PDF §9.1 |

---

## 2. Complete Innovation Lifecycle Flowchart

### 2.1 Lifecycle Flowchart

The flowchart shows all 12 steps, the decisions, and the loops. **Dotted lines and dashed boxes mark points that are pending clarification.** Steps 7 to 9 run in the background, at the same time as Step 6.

```mermaid
flowchart TD
    START(["Start"]) --> S1["WF-01 Employee submits innovation idea"]
    S1 --> S2["WF-02 Initial review by the Tower Lead"]
    S2 --> D3{"WF-03 Tower Lead decision"}
    D3 -->|"Request modification"| MOD["Returned to the Employee with status Modification Requested"]
    MOD --> RES["Employee changes the submission and resubmits"]
    RES --> S2
    D3 -->|"Reject"| REJ["Rejected - next step pending PD-07"]
    D3 -->|"Approve"| S4["WF-04 Assign to an employee or a team"]
    S4 --> S5["WF-05 Allocate the target completion date - role pending PD-06"]
    S5 --> S6["WF-06 Assigned Employee updates progress"]
    S5 --> S7

    subgraph BG["Background - Automated Follow-up Engine"]
        S7["WF-07 Follow-up monitoring - checks and reminders"]
        D8{"WF-08 Target date passed and not completed?"}
        OD["Mark the innovation Overdue and show it in overdue lists"]
        S9["WF-09 Escalate to the responsible manager - role pending PD-06"]
        S7 --> D8
        D8 -->|"No - keep monitoring"| S7
        D8 -->|"Yes"| OD
        OD --> S9
    end

    S6 --> Q6{"Work finished?"}
    Q6 -->|"No - continue"| S6
    Q6 -->|"Yes"| S10["WF-10 Employee submits the completed innovation for review"]
    S10 --> S11{"WF-11 Final review by the manager - role pending PD-06"}
    S11 -->|"Verified"| DONE["Innovation marked Completed and closed"]
    S11 -.->|"Not satisfactory - pending PD-08"| S6
    DONE --> STP["All pending reminders and escalations stop"]
    STP -.-> S7
    DONE --> S12["WF-12 Reporting - dashboards and reports"]
    S12 --> FIN(["End"])

    S9 --> ACT["Responsible manager informed - follow-up action not defined PD-27"]
    ACT -.->|"Reassign - function available"| S4
    ACT -.->|"Extend deadline - function available"| S5
    S6 -.->|"Employee requests an extension - process pending PD-11"| EXT["Extension decision - role pending PD-06 and PD-11"]
    EXT -.-> S5

    classDef pending stroke-dasharray: 5 5
    class REJ,S5,S9,S11,ACT,EXT pending
```

**How to read the flowchart**

- The **main path** is WF-01, WF-02, WF-03 (Approve), WF-04, WF-05, WF-06, WF-10, WF-11, WF-12.
- The **modification loop** returns the innovation to the Employee, who resubmits it to the same review (RULE-SUB-05, RULE-APR-05).
- **Rejection** is a possible outcome of WF-03. The PDF does not say what happens next (PD-07).
- The **background loop** (WF-07 to WF-09) starts when the innovation has an assignee and a target date (RULE-REM-10, proposed). It stops when the innovation is completed (RULE-CMP-03).
- The manager's actions after an escalation are not defined (PD-27). The dotted lines show that **reassignment** (RULE-ASN-03) and **deadline extension** (RULE-DLN-05) are functions the PDF names, not required responses.
- The "Not satisfactory" path from WF-11 is pending (PD-08). The flowchart shows the return to WF-06 only as a possibility, as in the indicative status lifecycle.

### 2.2 Role-Based Lifecycle (Who Does What)

The same lifecycle by role. Steps in the lane "Manager - role not named in the PDF" cannot be given to a role until PD-06 is decided.

```mermaid
flowchart TD
    subgraph EMP["Employee"]
        E1["WF-01 Submit idea"]
        E6["WF-06 Update progress"]
        E10["WF-10 Submit completed innovation for review"]
    end
    subgraph TLD["Tower Lead"]
        T2["WF-02 Initial review"]
        T3{"WF-03 Decision"}
        T4["WF-04 Assign to employee or team - assumption A-09"]
    end
    subgraph UNK["Role not named in the PDF - PD-06"]
        U5["WF-05 Allocate target date"]
        M11{"WF-11 Final review"}
    end
    subgraph SYS["System - Automated Follow-up Engine"]
        Y7["WF-07 Follow-up monitoring"]
        Y8["WF-08 Overdue identification"]
        Y9["WF-09 Escalation"]
    end
    subgraph MGT["Management and other roles by scope"]
        G12["WF-12 Reporting"]
    end

    E1 --> T2
    T2 --> T3
    T3 -->|"Modification requested"| E1
    T3 -->|"Reject - next step pending PD-07"| X1(["Rejected"])
    T3 -->|"Approve"| T4
    T4 --> U5
    U5 --> E6
    U5 --> Y7
    E6 --> E10
    Y7 --> Y8
    Y8 -->|"Overdue"| Y9
    Y9 -.->|"Responsible manager - role pending"| U5
    E10 --> M11
    M11 -->|"Verified"| X2(["Completed"])
    M11 -.->|"Not satisfactory - pending PD-08"| E6
    X2 --> G12
    X2 -.->|"Stops reminders"| Y7
```

### 2.3 Follow-up Loop in Detail (WF-07 to WF-09)

The diagram shows what the System does for each due notification and how overdue identification and escalation use the same path. The actions marked pending are policy points that have no decision yet.

```mermaid
flowchart TD
    A["Scheduled time of a planned notification is reached"] --> B["Run the six checks of PDF section 5.3"]
    B --> C{"Is the innovation completed?"}
    C -->|"Yes"| X["Stop all pending reminders - confirmed"]
    C -->|"No"| D{"Was this notification already sent?"}
    D -->|"Yes"| Y["Do not send again - confirmed"]
    D -->|"No"| E{"Progress updated, deadline extended, extension request pending, or assignment changed?"}
    E -->|"Yes"| Z["Action pending PD-12"]
    E -->|"No"| F["Resolve the recipient, consent, and message - rules pending PD-16 and PD-28"]
    F --> G["Send through WhatsApp, Email, or phone call"]
    G --> H{"Did the send fail?"}
    H -->|"Yes"| R["Retry - rules pending PD-13"]
    R --> G
    H -->|"No"| L["Record the result in the notification history"]
    Z -.-> L
    Y --> L
    X --> L

    O["Deadline monitoring - target date passed and not completed"] --> P["WF-08 Mark the innovation Overdue - cut-off pending PD-25"]
    P --> Q["WF-09 Create the escalation for the responsible manager - role pending PD-06"]
    Q --> B
    Q --> M["Record the escalation"]

    classDef pending stroke-dasharray: 5 5
    class Z,R,F,P,Q pending
```

---

## 3. Step Details

Each step lists the responsible role, the action, the input, the output, and the possible next steps. The "Rules" row shows the rule IDs from `business_rules.md`. Rules marked PENDING are decisions that are needed, not rules that can be applied.

### 3.1 WF-01 – Employee Submits an Innovation Idea

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 1; §12 (Employee Portal: Submit Innovation) |
| **Responsible role** | **Employee** – CONFIRMED (PDF §3.1, RULE-SUB-01). Whether other roles may also submit is PENDING (PD-42). |
| Trigger | The employee logs in and chooses Submit Innovation. |
| **Action performed** | The employee enters the innovation details, selects the tower, adds attachments if wanted, and submits. The system checks the input, creates the record, generates a unique Innovation ID, records the submitter and the submission date automatically, sets the initial status, and sends the innovation to the Tower Lead of the tower for review. |
| **Input** | Innovation details entered by the employee (at least the title and the tower; the full list of fields is PENDING, PD-05). Attachments (rules PENDING, PD-09). The logged-in employee. |
| **Output** | A new innovation record with a unique Innovation ID (sample format INV-1001, final format PENDING, PD-05). Initial status Submitted (indicative). An entry in the Pending Approvals list of the Tower Lead. A status history entry and an audit entry. |
| Possible next step | **WF-02** Initial review. If the input is not valid, the submission is not saved and the employee corrects it (the employee stays in WF-01). |
| Notifications and events | Event InnovationSubmitted. A notification of the submission is **not defined** in the PDF (PD-28). |
| Data (tables) | Innovations, Innovation_Status_History, Attachments, Audit_Logs |
| Rules | CONFIRMED: RULE-SUB-01, RULE-SUB-02, RULE-SUB-03, RULE-SUB-04. PROPOSED: RULE-SUB-06 (submitter and date recorded automatically), RULE-SUB-07 (invalid submissions are not accepted), RULE-SUB-08 (one tower for each innovation). PENDING: RULE-SUB-09 to RULE-SUB-15. |
| Requirements and permissions | FR-AUTH-001, FR-SUB-001 to FR-SUB-009, FR-TWR-003; PRM-AUTH-01, PRM-SUB-01, PRM-SUB-02 |

**Pending clarification**

- Required fields, allowed values, and the Innovation ID format (PD-05).
- Whether the employee selects the tower or the system uses the employee's own tower (PD-10).
- Attachment rules (PD-09), and whether and until when a submission can be edited or withdrawn (PD-22).
- Handling of duplicate or similar ideas (PD-49).
- Whether a Tower Lead can submit an idea in their own tower and who then reviews it (PD-47).

---

### 3.2 WF-02 – Initial Review

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 2; §12 (Tower Lead Portal: Pending Approvals, Innovation Review) |
| **Responsible role** | **Tower Lead of the respective tower** – CONFIRMED (PDF §3.2, RULE-APR-01). Other roles, an absent or missing Tower Lead, and a Tower Lead who is the submitter are PENDING (PD-06, PD-32, PD-47). |
| Trigger | A submission appears in the Pending Approvals list of the Tower Lead. |
| **Action performed** | The Tower Lead opens the submission on the Innovation Review screen and reads the details and attachments. |
| **Input** | The submitted innovation: details, attachments, submitter, tower. |
| **Output** | The Tower Lead is ready to decide. **No status change is defined** by the PDF for this step. The PDF has no "under review" status, so none is added (A-116). |
| Possible next step | **WF-03** Decision. |
| Notifications and events | None defined. Whether the Tower Lead is reminded of pending approvals, and whether there is a time limit for the review, are **not defined** (PD-50). |
| Data (tables) | Innovations, Attachments (read) |
| Rules | CONFIRMED: RULE-APR-01. PENDING: RULE-APR-12 (own submission), RULE-APR-13 (review time limit and reminders), RULE-APR-14 (no Tower Lead, several, or absent). |
| Requirements and permissions | FR-APR-001, FR-APR-002, FR-APR-004; PRM-APR-01, PRM-APR-02 |

**Pending clarification**

- A review time limit and reminders for pending approvals. The PDF names pending ideas as a problem (§1.1) but gives no review rule (PD-50).
- What happens when a tower has no Tower Lead, has several, or the Tower Lead is absent (PD-32, PD-48).

---

### 3.3 WF-03 – Approval, Rejection, or Request for Modification

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 3; §15 (workflow example) |
| **Responsible role** | **Tower Lead of the respective tower** – CONFIRMED (RULE-APR-02). The PDF §7.2 says "managers" may approve or reject. Whether other manager roles (for example the Innovation Manager) may decide is PENDING (PD-06). |
| Trigger | The Tower Lead has reviewed the submission (WF-02). |
| **Action performed** | The Tower Lead chooses **one** of three decisions: **Approve**, **Reject**, or **Request Modification**. The system records the decision in the approval history with the decision maker, the role used, and the time, and updates the status. |
| **Input** | The reviewed innovation. The decision. A comment or reason (optional or required is PENDING, PD-21). |
| **Output** | **Approve:** status Approved. The innovation becomes available for assignment. **Reject:** status Rejected. The decision is shown to the submitting employee. **Request Modification:** status Modification Requested. The innovation returns to the employee. In every case: an approval history entry, a status history entry, and an audit entry. |
| Possible next step | **Approve → WF-04** Assignment. **Request Modification →** the employee changes and resubmits (RULE-SUB-05) and the innovation returns to **WF-02**. **Reject →** no further step is defined by the PDF (PD-07). |
| Notifications and events | Events InnovationApproved, InnovationRejected, or ModificationRequested. The employee sees the decision on screen. A notification of the decision is **not defined** (PD-28). |
| Data (tables) | Approval_History, Innovations, Innovation_Status_History, Audit_Logs |
| Rules | CONFIRMED: RULE-APR-02, RULE-APR-03, RULE-APR-04, RULE-APR-05, RULE-SUB-05. PROPOSED: RULE-APR-06 (history shows decision, decision maker, time), RULE-APR-07 (one decision for each submission version), RULE-APR-08 (a rejected innovation does not go to assignment). PENDING: RULE-APR-09 to RULE-APR-14. |
| Requirements and permissions | FR-APR-003 to FR-APR-010, FR-SUB-010; PRM-APR-03, PRM-APR-04, PRM-APR-05, PRM-APR-06, PRM-APR-07, PRM-SUB-03 |

**Pending clarification**

- Which roles other than the Tower Lead may decide (PD-06).
- Whether a decision comment is optional or required, and who can read it (PD-21).
- What happens after a rejection, for example whether the employee can resubmit (PD-07).
- Whether a Tower Lead can approve their own submission (PD-47).
- The PDF sets **no limit** on the number of modification requests and no further approval level. None is added.

---

### 3.4 WF-04 – Innovation Assignment

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 4; §12 (Tower Lead Portal: Assign Innovation) |
| **Responsible role** | **Tower Lead of the innovation's tower** – PROPOSED (A-09), because the Assign Innovation screen is in the Tower Lead Portal. The PDF §4 Step 4 does not name the role. Other roles, and the role that may change an assignment, are PENDING (PD-06). |
| Trigger | The innovation has the status Approved. Only an approved innovation can be assigned (RULE-APR-03). |
| **Proposed action** | If the Tower Lead is confirmed as the authorised assigner, the Tower Lead selects an **employee or a team** as the assignee. The system checks the approved assignment rules, records the assignment, sets the status Assigned, and shows the innovation to the assignee. |
| **Input** | The approved innovation. The selected assignee (employee or team). |
| **Output** | A current assignment record. Status Assigned. The innovation appears on the assignee's My Innovations screen. Once a target date exists, the reminder schedule is created (RULE-REM-10). |
| Possible next step | **WF-05** Target date allocation. Later, a manager can **change the assignment** (ALT-03). |
| Notifications and events | Event InnovationAssigned. The PDF's example schedule starts with an Assignment Confirmation on Day 1 by WhatsApp (example only, RULE-REM-03). |
| Data (tables) | Innovation_Assignments, Innovations, Innovation_Status_History, Audit_Logs, Planned_Notifications (when the date exists) |
| Rules | CONFIRMED: RULE-ASN-01, RULE-ASN-02, RULE-ASN-03. PROPOSED: RULE-ASN-04 (Tower Lead assigns, A-09), RULE-ASN-05 (active assignee), RULE-ASN-06 (change history), RULE-ASN-07 (status and schedule after assignment). PENDING: RULE-ASN-08 to RULE-ASN-12. |
| Requirements and permissions | FR-ASN-001 to FR-ASN-008; PRM-ASN-01, PRM-ASN-02 |

**Pending clarification**

- Which roles other than the Tower Lead may assign or change an assignment (PD-06).
- How a team assignment works: who is accountable, who updates progress, who receives reminders (PD-17).
- Whether the assignee must be in the same tower (PD-51).
- Whether the assignee may be the same person as the submitter or the approver (PD-47).
- What happens to an assignment when the assignee changes role or tower, leaves, or is deactivated (PD-48).

---

### 3.5 WF-05 – Target Completion Date Allocation

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 5; §2 (sample record: Target Completion Date) |
| **Responsible role** | **Not stated in the PDF.** PENDING (PD-06). The PDF says only that "a target completion date is configured". |
| Trigger | The innovation is assigned (WF-04). |
| **Action performed** | The target completion date is set. The system checks that it is a valid calendar date, stores it, keeps it in the deadline history, and creates the planned notifications from the reminder rules. |
| **Input** | The assigned innovation. The target completion date. |
| **Output** | The target date on the innovation record. A deadline history entry. The reminder schedule (planned notifications) for the assignee, created from the active reminder rules. |
| Possible next step | **WF-06** Progress updates and **WF-07** Follow-up monitoring (they run in parallel). A later change of the date is ALT-04. |
| Notifications and events | Event DeadlineSet. |
| Data (tables) | Innovations, Innovation_Deadline_History, Planned_Notifications, Audit_Logs |
| Rules | CONFIRMED: RULE-DLN-01, RULE-DLN-02. PROPOSED: RULE-DLN-06 (valid date), RULE-REM-10 (reminders only when both assignee and date exist). PENDING: RULE-DLN-11 (who sets the date), RULE-DLN-12 (date rules and cut-off time), RULE-DLN-13 (standard or maximum duration), RULE-DLN-15 (weekends and holidays), RULE-DLN-16 (time zone). |
| Requirements and permissions | FR-DLN-001 to FR-DLN-003, FR-NTF-008; PRM-DLN-01 |

**Pending clarification**

- Which role sets the target date (PD-06).
- Date rules: past dates, maximum duration, the cut-off time on the target date (PD-25).
- Whether there is a default or maximum duration, and whether Priority affects it (PD-52).
- When the innovation moves from Assigned to In Progress is not defined (PD-05).

---

### 3.6 WF-06 – Progress Updates

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 6; §2 (Status, Progress); §12 (Update Progress) |
| **Responsible role** | **Assigned Employee** – CONFIRMED (PDF §3.1, RULE-PRG-01). For a team assignment, who updates is PENDING (PD-17). |
| Trigger | The innovation is assigned and has a target date. The employee works on the innovation. |
| **Action performed** | The employee records progress on the Update Progress screen. The system checks the value, records the update, and updates the current progress and the time of the last update. Updates are repeated "regularly". |
| **Input** | The assigned innovation. The progress percentage. A comment or attachment if allowed (PENDING, PD-23). |
| **Output** | A progress update record. The current progress and status (for example In Progress, 40%). The time of the last update, which the pre-send check (b) reads. |
| Possible next step | **WF-06** again (more updates). **WF-10** when the work is finished. The employee can also request a deadline extension (ALT-04). WF-07 to WF-09 continue in the background. |
| Notifications and events | Event ProgressUpdated. The reminders in WF-07 include Progress Reminders and Progress Update Requests (example schedule). |
| Data (tables) | Innovation_Updates, Innovations, Audit_Logs |
| Rules | CONFIRMED: RULE-PRG-01, RULE-PRG-02, RULE-PRG-03, RULE-PRG-04. PROPOSED: RULE-PRG-05 (0 to 100), RULE-PRG-06 (updates never overwritten), RULE-PRG-07 (last update time), RULE-PRG-08 (100% does not complete the innovation), RULE-PRG-09 (updates accepted while overdue). PENDING: RULE-PRG-10 to RULE-PRG-12. |
| Requirements and permissions | FR-PRG-001 to FR-PRG-006, FR-PRG-010, FR-PRG-011; PRM-PRG-01, PRM-PRG-04 |

**Pending clarification**

- How often an update is expected, and what happens when updates are missed (PD-23).
- What an update contains, whether progress can decrease, and whether 100% is needed before submitting for review (PD-23).
- Who updates for a team assignment (PD-17).

---

### 3.7 WF-07 – Follow-up Monitoring (Automated)

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 7; §5.1 to §5.4 |
| **Responsible role** | **System (Automated Follow-up Engine)** – CONFIRMED (PDF §5.4). The **Super Admin** configures the reminder intervals and escalation rules (RULE-REM-03). Recipients: the assigned employee, and the manager for a manager alert. The manager role is PENDING (PD-06). |
| Trigger | The scheduled time of a planned notification is reached. The schedule exists when the innovation has an assignee and a target date (RULE-REM-10, proposed). |
| **Action performed** | For every due notification the system (1) runs the **six checks** before sending, (2) sends the notification through the configured channel (WhatsApp, Email, or automated phone call), (3) records the result in the notification history, and (4) retries a failed send. It also **monitors target dates** of pending activities. The engine runs without a logged-in user. |
| **Input** | The planned notification and the active reminder rule step. The current innovation data: status, progress and last update time, target date, extension requests, assignment. The recipient's contact details and consent (PENDING, PD-16). The message template (PENDING, PD-28). |
| **Output** | A notification sent, skipped, cancelled, or failed, with a record and a reason. An employee who is reminded. |
| Possible next step | **WF-06** (the employee updates progress). **WF-08** when the target date passes and the innovation is not completed. **WF-10** when the employee submits the completed work. The monitoring **stops** when the innovation is Completed (WF-11). |
| Notifications and events | Reminders by WhatsApp, Email, and phone call. Manager alert on the deadline day (example). Reacts to events InnovationAssigned, AssignmentChanged, DeadlineSet, DeadlineExtended, ExtensionRequested, ProgressUpdated, and InnovationCompleted. |
| Data (tables) | Reminder_Rules, Reminder_Rule_Steps, Reminder_Rule_Step_Channels, Notification_Templates, Planned_Notifications, Notification_Logs, Employee_Contact_Channels (read), Innovations (read) |
| Rules | CONFIRMED: RULE-REM-01 to RULE-REM-08, RULE-DLN-02, RULE-DLN-03, RULE-DLN-05, RULE-PRG-04, RULE-CAN-01, RULE-CAN-02. PROPOSED: RULE-REM-09 (Day n from the assignment date), RULE-REM-10, RULE-REM-11 (minimum message data), RULE-REM-12 (one failed channel does not stop the others), RULE-REM-13 (UTC). PENDING: RULE-REM-14 to RULE-REM-25. |
| Requirements and permissions | FR-NTF-001 to FR-NTF-018, FR-DLN-004; PRM-NTF-01, PRM-NTF-02, PRM-NTF-03, PRM-NTF-04, PRM-NTF-05 |

**The six checks before every notification (PDF §5.3)**

| Check | Action Defined? |
|---|---|
| (a) Is the innovation already completed? | **Yes** – stop all pending reminders (CONFIRMED, RULE-CAN-01). |
| (b) Has the employee updated the progress? | **No** – PENDING (PD-12). |
| (c) Has the deadline been extended? | **No** – PENDING (PD-12). |
| (d) Is an extension request pending? | **No** – PENDING (PD-12). |
| (e) Has the manager changed the assignment? | **No** – PENDING (PD-12). |
| (f) Has the notification already been sent? | **Yes** – do not send again (CONFIRMED, RULE-CAN-02). |

**Example reminder and escalation schedule (PDF §5.2) – example only**

This schedule is an **example**. The administrator must be able to configure intervals and escalation rules (RULE-REM-03). It is not a fixed rule.

| Timeline | Notification | Channel |
|---|---|---|
| Day 1 | Assignment Confirmation | WhatsApp |
| Day 3 | Progress Reminder | WhatsApp |
| Day 5 | Follow-up Reminder | Email |
| Day 8 | Progress Update Request | WhatsApp |
| Day 10 | Formal Reminder | Email |
| Day 12 | Personal Follow-up | Phone Call |
| Day 14 | Final Reminder | WhatsApp + Email |
| Day 15 | Deadline Notification | Manager Alert |
| Day 16 | Overdue Escalation | Employee + Manager |

**Pending clarification**

- The action for each pre-send check result (b) to (e) (PD-12).
- Retry rules, consent and contact hours, message content and language, and notifications missed during downtime (PD-13, PD-16, PD-28, PD-39).
- Whether reminder rules differ by tower, priority, or innovation, the start of "Day n", and weekends and holidays (PD-29).
- Who receives reminders for a team assignment (PD-17), and which role receives the manager alert (PD-06).
- Whether reminders, overdue marking, and escalation continue while the innovation waits for the final review (PD-81).

---

### 3.8 WF-08 – Overdue Identification (Automated)

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 8 (condition); §5.2 (Day 16); §12 (Overdue Innovations) |
| **Responsible role** | **System** – PROPOSED (A-115). The PDF defines the condition (not completed within the timeline) and the result (escalation), but does not list identification as a separate step. |
| Trigger | The target completion date has passed and the innovation is not completed. The exact cut-off time is PENDING (PD-25). |
| **Action performed** | The system marks the innovation as overdue, adds it to the overdue lists, the dashboard, and the overdue reports, and starts the escalation. |
| **Input** | The current target date, the status, and whether the innovation is completed. Extension data (PENDING, PD-12). |
| **Output** | The overdue marker on the innovation (and the time it started). Entry in the overdue list and the dashboard count. The trigger for WF-09. |
| Possible next step | **WF-09** Escalation. If the **deadline is extended**, the overdue marker is cleared and the innovation continues in WF-06 (ALT-04). If the employee submits the completed work, the innovation goes to **WF-10** (RULE-CMP-08, proposed). |
| Notifications and events | Event InnovationOverdue. The proposed target is that the overdue status is set within 60 minutes of the cut-off (A-19, proposed in `non_functional_requirements.md`). |
| Data (tables) | Innovations (overdue marker), Audit_Logs |
| Rules | CONFIRMED: RULE-DLN-04, RULE-ESC-06. PROPOSED: RULE-ESC-07 (overdue when the date has passed and not completed), RULE-DLN-10 (stays overdue until completed or extended). PENDING: RULE-DLN-12 (cut-off and "delayed"), RULE-ESC-11 (extension pending or changed assignment). |
| Requirements and permissions | FR-DLN-005, FR-ESC-001, FR-ESC-008; PRM-DLN-04, PRM-RPT-02 |

**Pending clarification**

- The definition of Overdue and of Delayed, and the cut-off time on the target date (PD-25). The PDF uses both words (§1.2, objective 8) without a definition.
- Whether Overdue is a status or only a marker (PD-05).
- How a pending extension request affects the overdue marking (PD-12).

---

### 3.9 WF-09 – Escalation (Automated)

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 8; §5.2 (Day 15 Manager Alert, Day 16 Overdue Escalation); §9.1 (Escalation_Logs) |
| **Responsible role** | **System** sends the escalation to the **responsible manager**. The role of the responsible manager is **PENDING** (PD-06). In the example schedule the overdue escalation goes to the employee and the manager. The Super Admin configures the escalation rules (RULE-ESC-02). |
| Trigger | The innovation is overdue and an escalation step of the active rule applies. |
| **Action performed** | The Escalation Manager creates the escalation record, runs the same checks as for other notifications, sends the escalation notification to the recipients defined in the rule, and records the result. |
| **Input** | The overdue innovation. The escalation rule step. The responsible manager and the assigned employee. |
| **Output** | An escalation record (innovation, recipients, time, outcome). The notifications sent for the escalation, recorded in the notification history. The responsible manager is informed. |
| Possible next step | The PDF does **not** define what the manager must do. The employee may continue in **WF-06** or go to **WF-10**. The functions the PDF names are available: the manager can **change the assignment** (back to WF-04, ALT-03) or the deadline can be **extended** (back to WF-05, ALT-04). Escalation **stops** when the innovation is completed. |
| Notifications and events | Escalation notifications by the configured channels. Retry applies as for other notifications. |
| Data (tables) | Escalation_Logs, Notification_Logs, Planned_Notifications, Reminder_Rule_Steps (read), Audit_Logs |
| Rules | CONFIRMED: RULE-ESC-01 to RULE-ESC-06. PROPOSED: RULE-ESC-08 (escalation record content). PENDING: RULE-ESC-09 (responsible manager), RULE-ESC-10 (levels, repetition, later recipients, expected response), RULE-ESC-11 (extension or reassignment), RULE-ESC-12 (who sees the history). |
| Requirements and permissions | FR-ESC-001 to FR-ESC-010, FR-NTF-010; PRM-ESC-01, PRM-ESC-02, PRM-ESC-03 |

**Pending clarification**

- Which role is the responsible manager (PD-06).
- Whether there is one escalation level or several, whether escalation repeats, who receives later escalations, what response is expected from the manager, and whether Management is informed (PD-27).
- Who can view the escalation history (PD-30).

---

### 3.10 WF-10 – Completion (Employee Submits the Completed Innovation)

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 9; §15 (workflow example) |
| **Responsible role** | **Assigned Employee** – CONFIRMED (RULE-CMP-01). |
| Trigger | The employee considers the work finished. |
| **Action performed** | The employee submits the completed innovation for review. The system sets the status Submitted for Review (indicative) and makes the innovation visible to the manager who performs the final review. |
| **Input** | The assigned innovation. Progress and evidence as required (whether 100% progress or evidence is needed is PENDING, PD-23, PD-53). |
| **Output** | Status Submitted for Review. A review record for this submission. A status history entry and an audit entry. **The innovation is not yet Completed** (RULE-CMP-06, proposed). |
| Possible next step | **WF-11** Final review. |
| Notifications and events | Event SubmittedForReview. Informing the reviewing manager is **not defined** (PD-28). |
| Data (tables) | Final_Reviews, Innovations, Innovation_Status_History, Audit_Logs |
| Rules | CONFIRMED: RULE-CMP-01. PROPOSED: RULE-CMP-06 (not Completed until the manager marks it), RULE-CMP-08 (an overdue innovation can still be submitted). PENDING: RULE-CMP-11 (evidence), RULE-CMP-15 (notification of the outcome). |
| Requirements and permissions | FR-PRG-007; PRM-PRG-02 |

**Pending clarification**

- Whether reminders, overdue marking, and escalation continue while the innovation is Submitted for Review (PD-81).
- Whether 100% progress or evidence is required before submitting (PD-23, PD-53).

---

### 3.11 WF-11 – Final Review

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 10; §15 (Manager Review, Close Innovation) |
| **Responsible role** | **Manager** – CONFIRMED that a manager performs it (RULE-CMP-02). The PDF does not name the role, so it is **PENDING** (PD-06). |
| Trigger | The innovation has the status Submitted for Review. |
| **Action performed** | The manager **verifies the implementation** and, if it is verified, marks the innovation as **Completed**. The system records the completion date and who verified it, and closes the innovation. |
| **Input** | The innovation submitted for review. Evidence or criteria for verification (PENDING, PD-53). |
| **Output** | **If verified:** status Completed, completion date, and the verifier recorded. All pending reminders, escalations, and retries are cancelled (RULE-CMP-03, RULE-CAN-01, RULE-CAN-03). The innovation is closed (RULE-CMP-05) and counted in the completed count and completion rates (RULE-CMP-04). **If not satisfactory:** not defined by the PDF (PD-08). |
| Possible next step | **Verified → WF-12** Reporting. The lifecycle of the record ends. **Not satisfactory →** pending (PD-08). The indicative status lifecycle shows a return to In Progress only as a possibility. |
| Notifications and events | Event InnovationCompleted. Cancelled notifications are recorded with the reason. Informing the employee and the submitter of the outcome is **not defined** (PD-28). |
| Data (tables) | Final_Reviews, Innovations, Innovation_Status_History, Planned_Notifications (cancelled), Escalation_Logs, Notification_Logs, Audit_Logs |
| Rules | CONFIRMED: RULE-CMP-02, RULE-CMP-03, RULE-CMP-04, RULE-CMP-05, RULE-CAN-01. PROPOSED: RULE-CMP-07 (completion date and verifier recorded), RULE-CAN-03 to RULE-CAN-05 (cancellation of escalations and retries, reasons, only unsent notifications). PENDING: RULE-CMP-09 (role), RULE-CMP-10 (not satisfactory), RULE-CMP-11 (evidence), RULE-CMP-12 (reopening), RULE-CMP-13 (on-time or late), RULE-CMP-14 (editing), RULE-CAN-11 (restart of reminders). |
| Requirements and permissions | FR-PRG-008, FR-PRG-009, FR-NTF-015; PRM-PRG-03 |

**Pending clarification**

- The role that performs the final review (PD-06).
- What happens when the review is not satisfactory (PD-08), and what evidence is needed (PD-53).
- Whether a completed, rejected, or closed innovation can be reopened (PD-54), and whether a completed innovation can be edited (PD-22).
- Whether "Closed" is a separate status or step after "Completed", or the same (PD-82).

---

### 3.12 WF-12 – Reporting

| Attribute | Detail |
|---|---|
| PDF reference | §4 Step 11; §12 (Management Dashboard); §7.2 |
| **Responsible role** | **Management** – CONFIRMED (PDF §3.1, §3.2). Whether the Innovation Manager, Tower Lead, Project Manager, and Super Admin may use the dashboards and reports, and for which scope, is **PENDING** (PD-45). |
| Trigger | A user opens a dashboard or a report. Reporting is available **at any stage** of the lifecycle, not only after completion (A-117). |
| **Action performed** | The user views the dashboard measures and the reports, limited to the user's scope. |
| **Input** | Current data from the earlier steps: innovations, status history, assignments, progress updates, deadlines, notification history, and escalation records. |
| **Output** | **Dashboard measures (PDF §12):** Total, Approved, Completed, Pending, and Overdue Innovations; Tower-Wise Performance; Employee-Wise Performance. **Reports:** innovation statistics, completion rates, pending activities, performance reports, and overdue reports (PDF §4 Step 11, §7.2). **History:** notification history. |
| Possible next step | None. This is the last step of the lifecycle. Management uses the information for decisions outside the system. |
| Notifications and events | None. |
| Data (tables) | Innovations and the lookups, Innovation_Assignments, Innovation_Status_History, Escalation_Logs, Notification_Logs, Approval_History (read) |
| Rules | CONFIRMED: RULE-CMP-04, RULE-ESC-06. PENDING: RULE-CMP-13 (on-time or late completion), RULE-ESC-12 (who sees escalation history). |
| Requirements and permissions | FR-DSH-001 to FR-DSH-010, FR-RPT-001 to FR-RPT-011; PRM-DSH-01 to PRM-DSH-05, PRM-RPT-01 to PRM-RPT-03, PRM-NTF-05, PRM-NTF-06 |

**Pending clarification**

- Definitions of the counts (for example Pending and Approved, PD-24), of overdue (PD-25), and of performance, completion rate, and export (PD-14).
- Refresh frequency and filters (PD-26), and whether historical trends are needed (PD-77).
- Visibility of employee-level data and of the dashboards for each role (PD-30, PD-44, PD-45).

---

## 4. Alternate and Exception Flows

These flows branch off the main lifecycle. Only functions named in the PDF are described as confirmed. Everything else is marked proposed or pending, and **no unsupported rule is added**.

| ID | Flow | Trigger | Handling | Status |
|---|---|---|---|---|
| ALT-01 | Modification loop | The Tower Lead requests modification (WF-03). | The innovation returns to the employee. The employee changes it and resubmits. It returns to WF-02. The submission version increases, and only one decision is allowed for each version (proposed). | CONFIRMED (loop, PDF §4 Step 3, §15, RULE-SUB-05, RULE-APR-05). One decision for each version is PROPOSED (RULE-APR-07). No limit on the number of loops is defined. |
| ALT-02 | Rejection | The Tower Lead rejects (WF-03). | The innovation gets the status Rejected and is not assigned. The decision is shown to the employee. | CONFIRMED (decision). What happens next is **PENDING** (PD-07). |
| ALT-03 | Reassignment | A manager changes the assignment after WF-04. | A new assignment row is created, and the previous one is closed. The pre-send check (e) detects the change. | CONFIRMED (function, RULE-ASN-03). The role that may do it and the effect on reminders are **PENDING** (PD-06, PD-12). |
| ALT-04 | Deadline extension | The deadline is extended, or an employee requests an extension. | The system recognises a pending request and an extended deadline in its checks. When an extension is approved, the new date is stored and the previous date is kept. Later reminders use the new date. | CONFIRMED (extension exists, PDF §5.3 checks c and d). The process, deciding role, reason, and limit are **PENDING** (PD-11, PD-06). The employee request and the history are PROPOSED (RULE-DLN-07, RULE-DLN-08, RULE-DLN-09). |
| ALT-05 | Final review not satisfactory | The manager finds the work not satisfactory (WF-11). | Not defined. | **PENDING** (PD-08). |
| ALT-06 | Progress updated after a reminder | The employee updates progress. | The next pre-send check (b) sees the update. | CONFIRMED (check exists). The action is **PENDING** (PD-12). |
| ALT-07 | Completed while overdue | The employee submits and the manager completes an overdue innovation. | Escalation and reminders stop when the innovation is Completed. | PROPOSED (RULE-CMP-08, RULE-CAN-03). Reminders while waiting for the review are **PENDING** (PD-81). |
| ALT-08 | Notification fails | A send fails. | The notification is retried. A failure on one channel does not stop the others. Every attempt is recorded. | CONFIRMED (retry, RULE-REM-07). Retry rules are **PENDING** (PD-13). Channel isolation is PROPOSED (RULE-REM-12). |
| ALT-09 | System was down at the due time | A scheduled notification was missed. | Not defined: send late, skip, or reschedule. | **PENDING** (PD-39). |
| ALT-10 | Hold, cancel, withdraw, or reopen | An innovation is put on hold, cancelled, withdrawn, or reopened. | Not defined. The PDF has no such status or step. | **PENDING** (PD-56, PD-22, PD-54, PD-55). |
| ALT-11 | Assignee leaves or is deactivated | The assignee's account is deactivated or changes tower or role. | Not defined. | **PENDING** (PD-48). |
| ALT-12 | Tower without a Tower Lead | No Tower Lead exists, or the Tower Lead is absent or is the submitter. | Not defined. | **PENDING** (PD-32, PD-47). |

---

## 5. Status, Data, and Event Summary by Step

The statuses are **indicative** (A-10, PD-05). The tables and events come from `database_design.md` and `system_architecture.md`.

| Step | Status Before | Status After | Main Tables Written | Domain Events |
|---|---|---|---|---|
| WF-01 | None | Submitted | Innovations, Innovation_Status_History, Attachments, Audit_Logs | InnovationSubmitted |
| WF-02 | Submitted | Submitted (no change defined) | None | None |
| WF-03 | Submitted | Approved, Rejected, or Modification Requested | Approval_History, Innovations, Innovation_Status_History, Audit_Logs | InnovationApproved, InnovationRejected, ModificationRequested |
| WF-04 | Approved | Assigned | Innovation_Assignments, Innovations, Innovation_Status_History, Audit_Logs | InnovationAssigned |
| WF-05 | Assigned | Assigned (the move to In Progress is not defined, PD-05) | Innovations, Innovation_Deadline_History, Planned_Notifications, Audit_Logs | DeadlineSet |
| WF-06 | Assigned or In Progress | In Progress | Innovation_Updates, Innovations, Audit_Logs | ProgressUpdated |
| WF-07 | Assigned, In Progress, or Overdue | No change | Planned_Notifications, Notification_Logs | Reacts to events |
| WF-08 | Assigned or In Progress | Overdue (marker) | Innovations, Audit_Logs | InnovationOverdue |
| WF-09 | Overdue | No change | Escalation_Logs, Notification_Logs, Planned_Notifications | Escalation triggered |
| WF-10 | In Progress or Overdue | Submitted for Review | Final_Reviews, Innovations, Innovation_Status_History, Audit_Logs | SubmittedForReview |
| WF-11 | Submitted for Review | Completed (closed), or pending (PD-08) | Final_Reviews, Innovations, Innovation_Status_History, Planned_Notifications, Escalation_Logs, Audit_Logs | InnovationCompleted |
| WF-12 | Any | No change | None (read only) | None |

---

## 6. Role Participation by Step

The table shows the part of each role in each step. It follows `user_roles_and_permissions.md`.

**Key:** **P** performs (stated in the PDF). **p** performs (proposed, to be confirmed). **?** pending decision (PD-06 and others). **N** receives a notification. **V** views. A dash means no part.

| Step | Employee | Tower Lead | Super Admin | Innovation Manager | Project Manager | Management | System |
|---|---|---|---|---|---|---|---|
| WF-01 Submit | P | — | — | — | — | — | p (ID, record) |
| WF-02 Initial review | V (own) | P | — | ? | — | — | — |
| WF-03 Decision | V (decision on own) | P | — | ? | — | — | p (records) |
| WF-04 Assignment | V (if assignee) | p | — | ? | — | — | p (schedule) |
| WF-05 Target date | V | ? | — | ? | — | — | p (schedule) |
| WF-06 Progress updates | P | V (tower) | — | V (all) | V (assigned) | — | — |
| WF-07 Follow-up monitoring | N | — | P (configures rules) | ? (N: manager alert) | ? (N: manager alert) | ? | P |
| WF-08 Overdue identification | V (own) | V (tower) | — | V | V (assigned) | V | p |
| WF-09 Escalation | N | ? (N) | P (configures rules) | ? (N) | ? (N) | ? | P |
| WF-10 Completion | P | — | — | — | — | — | p |
| WF-11 Final review | — | ? | — | ? | ? | — | p (stops reminders) |
| WF-12 Reporting | V (own dashboard) | V (tower) | ? | ? | ? | P | — |

A **?** means the PDF uses the word "manager" without naming a role, or leaves the visibility open (PD-06, PD-45). Until it is decided, the action is not allowed to that role (GAR-01).

---

## 7. Assumptions

These assumptions extend A-01 to A-114. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-115 | The 12 steps requested are a finer split of the 11 steps in PDF §4. **Overdue identification** is treated as an automatic system step that comes from PDF §4 Step 8 and §5.2. | The PDF uses "overdue" (§5.2, §12) but has no separate step for identifying it. | Section 1.3; RULE-ESC-07 |
| A-116 | There is no intermediate "under review" status between Submitted and a decision. WF-02 changes no status. | The PDF defines none. | PD-05 |
| A-117 | Steps WF-07, WF-08, and WF-09 run in the background in parallel with WF-06, not one after the other. Reporting (WF-12) can be used at any stage. | PDF §5.4 (background operation) and §12 (dashboards). | RULE-REM-02 |
| A-118 | A step that the PDF assigns to a "manager" without a role (WF-05, WF-09, WF-11) is shown with the role "not named" and is not given to any role until PD-06 is decided. | The PDF names several manager roles without a mapping. | PD-06 |

---

## 8. Pending Clarifications

### 8.1 New Pending Decisions

| ID | Question | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-81 | While an innovation is **Submitted for Review** and waits for the manager, do reminders, overdue marking, and escalation continue? | The PDF stops reminders only when the innovation is **completed**. The waiting time between WF-10 and WF-11 is not covered. | `notification_workflow.md`, `escalation_workflow.md` | Open |
| PD-82 | Is "Closed" a separate status or step after "Completed", or the same as Completed? | PDF §4 Step 10 says the manager "marks the innovation as completed". The example workflow in PDF §15 ends with "Close Innovation". | `database_schema.sql`, `approval_workflow.md` | Open |

### 8.2 Pending Clarifications by Step

| Step | Pending Decisions |
|---|---|
| WF-01 | PD-05, PD-09, PD-10, PD-22, PD-42, PD-47, PD-49 |
| WF-02 | PD-06, PD-32, PD-47, PD-48, PD-50 |
| WF-03 | PD-06, PD-07, PD-21, PD-47 |
| WF-04 | PD-06, PD-17, PD-47, PD-48, PD-51 |
| WF-05 | PD-05, PD-06, PD-16, PD-25, PD-29, PD-52 |
| WF-06 | PD-17, PD-23 |
| WF-07 | PD-06, PD-12, PD-13, PD-16, PD-17, PD-28, PD-29, PD-39, PD-81 |
| WF-08 | PD-05, PD-12, PD-25 |
| WF-09 | PD-06, PD-12, PD-27, PD-30 |
| WF-10 | PD-23, PD-28, PD-53, PD-81 |
| WF-11 | PD-06, PD-08, PD-14, PD-22, PD-28, PD-53, PD-54, PD-82 |
| WF-12 | PD-14, PD-24, PD-25, PD-26, PD-30, PD-44, PD-45, PD-77 |
| Alternate flows | PD-08, PD-11, PD-12, PD-13, PD-22, PD-32, PD-39, PD-47, PD-48, PD-54, PD-55, PD-56, PD-81 |

### 8.3 Meaning of the Decisions Used

| ID | Topic |
|---|---|
| PD-05 | Innovation fields, required fields, allowed values (Priority, Status), ID format, and whether Overdue is a status |
| PD-06 | Which role performs each "manager" step |
| PD-07 | What happens after a rejection |
| PD-08 | What happens when the final review is not satisfactory |
| PD-09 | Attachment rules |
| PD-10 | Tower selection and employees in more than one tower |
| PD-11 | Extension process |
| PD-12 | Action for each pre-send check result |
| PD-13 | Retry rules |
| PD-14 | Meaning of performance, report content, and export |
| PD-16 | Consent, contact hours, time zone, and contact data source |
| PD-17 | Team assignments |
| PD-21 | Decision comments |
| PD-22 | Editing or withdrawing a submission |
| PD-23 | Progress update content and frequency |
| PD-24 | Definition of each dashboard count |
| PD-25 | Definition of Overdue and Delayed, and the cut-off time |
| PD-26 | Job frequency, dashboard refresh, and filters |
| PD-27 | Escalation levels, repetition, recipients, and expected response |
| PD-28 | Message content and the events that trigger notifications |
| PD-29 | Reminder rule scope, start of "Day n", weekends, and holidays |
| PD-30 | Who can see histories and personal data |
| PD-32 | Tower with no Tower Lead, several, or an absent Tower Lead |
| PD-39 | Missed notifications after downtime |
| PD-42 | Whether a user can hold more than one role |
| PD-44 | Whether Management can open individual records |
| PD-45 | Who can see dashboards and reports, and for which scope |
| PD-47 | Conflict-of-interest rules |
| PD-48 | Handling of open work when a user changes role, leaves, or is absent |
| PD-49 | Duplicate or similar ideas |
| PD-50 | Review time limit and reminders for the Tower Lead |
| PD-51 | Whether the assignee must be in the same tower |
| PD-52 | Standard, default, or maximum duration |
| PD-53 | Evidence needed before Completed |
| PD-54 | Reopening completed, rejected, or closed innovations |
| PD-55 | Manual pause or stop of reminders |
| PD-56 | Putting an innovation on hold or cancelling it |
| PD-77 | Historical dashboards and trend reports |

---

## Appendix A: Traceability

| Step | PDF §4 | Business Requirements | Functional Requirements | Rule Categories | Tables (`database_design.md`) |
|---|---|---|---|---|---|
| WF-01 | Step 1 | BR-001 to BR-005 | FR-SUB-001 to 011 | RULE-SUB | Innovations, Attachments |
| WF-02 | Step 2 | BR-008 | FR-APR-001, 002, 004 | RULE-APR | Innovations |
| WF-03 | Step 3 | BR-009 to BR-011 | FR-APR-003 to 010, FR-SUB-010 | RULE-APR, RULE-SUB-05 | Approval_History |
| WF-04 | Step 4 | BR-012, BR-013 | FR-ASN-001 to 008 | RULE-ASN | Innovation_Assignments |
| WF-05 | Step 5 | BR-014, BR-015 | FR-DLN-001 to 003 | RULE-DLN | Innovation_Deadline_History |
| WF-06 | Step 6 | BR-018 to BR-020 | FR-PRG-001 to 006, 010, 011 | RULE-PRG | Innovation_Updates |
| WF-07 | Step 7 | BR-016, BR-033 to BR-041 | FR-NTF-001 to 018, FR-DLN-004 | RULE-REM, RULE-CAN | Planned_Notifications, Notification_Logs |
| WF-08 | Steps 7, 8 | BR-016, BR-028 | FR-DLN-005, FR-ESC-001, 008 | RULE-DLN, RULE-ESC | Innovations |
| WF-09 | Step 8 | BR-024 to BR-026 | FR-ESC-001 to 010 | RULE-ESC | Escalation_Logs |
| WF-10 | Step 9 | BR-021 | FR-PRG-007 | RULE-CMP | Final_Reviews |
| WF-11 | Step 10 | BR-022, BR-023 | FR-PRG-008, 009, FR-NTF-015 | RULE-CMP, RULE-CAN | Final_Reviews, Innovations |
| WF-12 | Step 11 | BR-027 to BR-029, BR-031 | FR-DSH-001 to 010, FR-RPT-001 to 011 | RULE-CMP-04, RULE-ESC-06 | Views over the tables above |

---

## Appendix B: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The 12 steps match the PDF workflow, and the added step "Overdue identification" is accepted (A-115).
- [ ] Each step names the responsible role, action, input, output, and possible next steps.
- [ ] No approval rule has been added that the PDF does not support. Unclear points are marked pending.
- [ ] Each PENDING point has an owner and a plan. In particular PD-06 (manager roles), PD-07, PD-08, PD-12, PD-25, PD-27, PD-81, and PD-82.
- [ ] Assumptions A-115 to A-118 are confirmed, changed, or removed.
- [ ] The flowchart and the status lifecycle agree with `business_rules.md` and `database_design.md`.
- [ ] The document contains no source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| Stage 1 requirement documents, `system_architecture.md`, `technology_stack.md`, `database_design.md`, `database_relationships.md` | Stages 1 to 3 | Drafts (approval pending) |
| `innovation_workflow.md` (this document) | Stage 4 | Draft v0.1 for review |
| `approval_workflow.md` | Stage 4 | Not started |
| `notification_workflow.md` | Stage 4 | Not started |
| `escalation_workflow.md` | Stage 4 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
