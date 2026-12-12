# Approval Workflow

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `approval_workflow.md`
**Location in repository:** `docs/04_Workflows/approval_workflow.md`
**Stage:** Stage 4 – Workflow and Sequence Diagrams
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§3, §4 Steps 2–3, §7.2, §9.1, §12, §15)
**Parent documents:** Stage 1 requirement documents (`business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md`), `system_architecture.md`, `database_design.md`, `innovation_workflow.md`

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
- [1. Purpose of the Approval Workflow](#1-purpose-of-the-approval-workflow)
- [2. Innovation Submission Review](#2-innovation-submission-review)
- [3. Initial Validation](#3-initial-validation)
- [4. Approval Process](#4-approval-process)
- [5. Rejection Process](#5-rejection-process)
- [6. Modification Request Process](#6-modification-request-process)
- [7. Re-submission Process](#7-re-submission-process)
- [8. Responsible Roles](#8-responsible-roles)
- [9. Status Changes](#9-status-changes)
- [10. Notifications Related to Approval](#10-notifications-related-to-approval)
- [11. Exception Scenarios](#11-exception-scenarios)
- [12. Approval Workflow Diagram](#12-approval-workflow-diagram)
- [13. Assumptions](#13-assumptions)
- [14. Pending Clarifications](#14-pending-clarifications)
- [Appendix A: Traceability](#appendix-a-traceability)
- [Appendix B: Review and Approval](#appendix-b-review-and-approval)

---

## About This Document

### Purpose

This document describes the **approval part of the innovation lifecycle** in detail: how a submitted idea is reviewed, what the possible decisions are, what happens after each decision, and how an idea that needs changes comes back for a new review. It expands steps **WF-02** and **WF-03** of `innovation_workflow.md`, together with the modification loop (**ALT-01**), the rejection path (**ALT-02**), and the tower without a Tower Lead (**ALT-12**).

### What This Document Does Not Do

- **It does not assume any approval hierarchy or approval limit.** The PDF describes **one** review step by the Tower Lead of the tower, with three possible decisions (PDF §4 Steps 2–3). This document does **not** add a second approval level, approval limits by cost, effort, or priority, automatic approval, a review time limit, a maximum number of modification requests, or automatic escalation of undecided submissions. Where such a point could matter, it is marked **PENDING**.
- It does not describe the assignment step. Assignment starts when an innovation is Approved (`innovation_workflow.md`, WF-04).
- It contains no source code.
- The technology stack is confirmed in `technology_stack.md`; this workflow document remains focused on business behavior.

### Labels

These labels follow `business_rules.md` and `innovation_workflow.md`.

| Label | Meaning |
|---|---|
| **CONFIRMED** | The project PDF states it, or an approved document states it. The source is shown. |
| **PROPOSED** | The PDF does not state it. It is the minimum behaviour needed to deliver a confirmed step. It is an assumption that needs approval. |
| **PENDING (PD-xx)** | The PDF does not give enough information. No rule exists yet. A decision is needed (Section 14). |

### Statuses Used

The status names are **indicative** (A-10, PD-05): Submitted, Modification Requested, Rejected, Approved. There is **no "under review" status** between Submitted and a decision (A-116 of `innovation_workflow.md`).

### Identifiers

| Identifier | Meaning |
|---|---|
| BR, FR, NFR | Business, functional, and non-functional requirements |
| PRM-xxx-nn | Permissions in `user_roles_and_permissions.md` |
| RULE-xxx-nn, GAR-nn | Rules in `business_rules.md` and `user_roles_and_permissions.md` |
| WF-nn, ALT-nn | Workflow steps and alternate flows in `innovation_workflow.md` |
| DP-nn | Decision points in this document (Section 2.3) |
| AP-nn, EX-nn | Process steps and exception scenarios in this document |
| A-01 to A-118, PD-01 to PD-82 | Existing assumptions and pending decisions |
| **A-119 onward, PD-83 onward** | **New in this document** |

---

## 1. Purpose of the Approval Workflow

### 1.1 Why the Approval Workflow Exists

*Source: PDF §1.1, §4 Steps 2–3; BR-008, BR-009*

The PDF names ideas that "remain pending without proper follow-up" as a main problem. The approval workflow is the point where an idea becomes an accepted piece of work or is stopped. It makes sure that:

1. Every submitted idea is **reviewed by the person responsible for its tower**.
2. Every review ends in **one recorded decision**: approve, reject, or request modification.
3. Only **approved** innovations go on to assignment.
4. An idea that needs changes **returns to the employee** and comes back for a new decision.
5. Every decision is **recorded** with who decided and when.

### 1.2 What Is Confirmed

| # | Principle | Rule | Source | Label |
|---|---|---|---|---|
| 1 | A submitted innovation goes to the Tower Lead of its tower. | RULE-SUB-04, RULE-APR-01 | PDF §4 Step 2 | CONFIRMED |
| 2 | The Tower Lead decides: approve, reject, or request modification. | RULE-APR-02 | PDF §4 Step 3 | CONFIRMED |
| 3 | Only an approved innovation can be assigned. | RULE-APR-03 | PDF §4 Steps 3–4 | CONFIRMED |
| 4 | A modification request returns the innovation to the employee, who can change it and submit it again. | RULE-APR-05, RULE-SUB-05 | PDF §4 Step 3, §15 | CONFIRMED |
| 5 | Every approval decision is recorded in the approval history. | RULE-APR-04 | PDF §7.2, §9.1 | CONFIRMED |
| 6 | A Tower Lead reviews only submissions of their own tower. | FR-AUTH-004; RULE-APR-01 | PDF §3.2 | CONFIRMED |

### 1.3 What Is Not Defined

The PDF does **not** define: other roles that may decide (PD-06), what happens after a rejection (PD-07), whether a decision has a comment (PD-21), a review time limit (PD-50), a Tower Lead who is the submitter (PD-47), a tower without a Tower Lead (PD-32), the criteria for approval (PD-83), any approval hierarchy or limit (PD-84), or any limit on modification cycles (PD-85). None of these is assumed.

---

## 2. Innovation Submission Review

### 2.1 How a Submission Reaches the Reviewer

| Step | Who or What | Action | Source | Label |
|---|---|---|---|---|
| AP-01 | Employee | Submits the innovation (WF-01). | PDF §4 Step 1 | CONFIRMED |
| AP-02 | System | Validates the submission. If it is not valid, the submission is not saved (Section 3.1). | FR-SUB-006 | CONFIRMED (derived); required fields PENDING (PD-05) |
| AP-03 | System | Links the innovation to its tower, sets the first status (indicative: Submitted), and makes the innovation visible in the **Pending Approvals** list of the Tower Lead of that tower. | FR-SUB-005, FR-SUB-007; RULE-SUB-04 | CONFIRMED |
| AP-04 | System | Stores the event `InnovationSubmitted` and creates an audit entry. | `system_architecture.md` §5.5; FR-AUD-001 | CONFIRMED (derived) |

### 2.2 The Review Itself

| Step | Who | Action | Source | Label |
|---|---|---|---|---|
| AP-05 | Tower Lead | Opens the **Pending Approvals** screen. The list shows the submitted innovations of the Tower Lead's own tower that have no decision yet, with Innovation ID, title, submitter, and submission date. | FR-APR-001; PRM-APR-01 | CONFIRMED |
| AP-06 | Tower Lead | Opens one submission on the **Innovation Review** screen. The screen shows all details and attachments and the three decision options. | FR-APR-002; PRM-APR-02 | CONFIRMED |
| AP-07 | Tower Lead | Reads and assesses the submission. | PDF §4 Step 2 | CONFIRMED (the step); **the criteria are PENDING (PD-83)** |
| AP-08 | Tower Lead | Chooses one decision (Sections 4 to 6). | FR-APR-003 | CONFIRMED |

The review changes **no status** by itself. The innovation stays Submitted until a decision is recorded (A-116 of `innovation_workflow.md`).

### 2.3 Decision Points at a Glance

Each decision point is explained in the section named in the last column. All are shown in the diagram in Section 12.

| ID | Decision Point | Decided By | Possible Outcomes | Section |
|---|---|---|---|---|
| DP-01 | Is the submission valid? | System | **Yes:** saved as Submitted and sent for review. **No:** not saved; messages shown; the employee corrects and submits again. | 3.1 |
| DP-02 | Does the tower have a Tower Lead who can review? | System (from tower data) | **Yes:** the submission appears in that Tower Lead's list. **No, several, or absent:** not defined (PD-32, PD-48). | 3.2 |
| DP-03 | Is the user allowed to decide on this innovation? | System | **Yes** (Tower Lead of this tower): the decision is accepted. **No:** access denied, nothing recorded. Other roles and conflict of interest: PENDING (PD-06, PD-47). | 3.2 |
| DP-04 | Has this submission version already received a decision? | System | **No:** the decision is accepted. **Yes:** refused as a conflicting decision. | 3.2 |
| DP-05 | Which decision does the Tower Lead take? | Tower Lead | **Approve**, **Reject**, or **Request Modification**. | 4, 5, 6 |
| DP-06 | After a modification request, does the employee resubmit? | Employee | **Yes:** resubmission (DP-07). **No:** not defined; there is no time limit and no rule (PD-85). | 6, 7 |
| DP-07 | Is the resubmitted version valid? | System | **Yes:** a new version goes back to the Tower Lead. **No:** not saved; the employee corrects it. | 7 |

---

## 3. Initial Validation

*"Initial validation" in this document has two parts. The first is a check by the **system**. The second is the assessment by the **Tower Lead**. The PDF names neither as a separate step (A-119).*

### 3.1 Validation by the System at Submission (DP-01)

*Source: FR-SUB-006; PDF §7.3*

| Check | Done By | When | Result if the Check Fails | Label |
|---|---|---|---|---|
| The user is logged in and is allowed to submit | Access control | At submission | Access denied | CONFIRMED (RULE-SUB-01; PRM-SUB-01). Whether other roles can submit: PENDING (PD-42) |
| Required data is present. At least the title and tower are needed. | System | At submission | The record is not saved. A clear message is shown for each problem. The data entered is kept. | CONFIRMED (FR-SUB-006). The full list of required fields and allowed values: PENDING (PD-05) |
| The innovation is linked to a tower | System | At submission | A submission without a tower is not accepted. | CONFIRMED (FR-SUB-005). How the tower is chosen: PENDING (PD-10) |
| Attachments meet the rules | System | At submission | Not defined. | PENDING (PD-09) |
| Duplicate or similar ideas | System | At submission | Not defined. | PENDING (PD-49) |
| A unique Innovation ID is created. The submitter and the date are set by the system. | System | On a valid submission | – | CONFIRMED (RULE-SUB-03); submitter and date PROPOSED (RULE-SUB-06) |

**Outcome of DP-01:** a valid submission is saved and sent for review. An invalid submission never reaches the Tower Lead.

### 3.2 Eligibility Checks at Review and Decision (DP-02, DP-03, DP-04)

*Source: FR-APR-001, FR-APR-004, FR-APR-010; RULE-APR-01, RULE-APR-07*

These checks are made by the system **before a decision is accepted**.

| Check | Question | Result if the Check Fails | Label |
|---|---|---|---|
| DP-02 | Does the tower have a Tower Lead? | Not defined for a missing Tower Lead, several Tower Leads, or an absent Tower Lead. | PENDING (PD-32, PD-48) |
| DP-03a | Is the user the Tower Lead of the innovation's tower? | The decision is denied. No approval history entry is written. | CONFIRMED (FR-APR-004; RULE-APR-01) |
| DP-03b | May another manager role decide? (The PDF §7.2 says "managers".) | Until decided, only the Tower Lead decides. | PENDING (PD-06; RULE-APR-09) |
| DP-03c | Is the user the submitter of this innovation (a Tower Lead who submitted in their own tower)? | Not defined. | PENDING (PD-47; RULE-APR-12) |
| DP-04 | Has this submission version already received a decision? | The new decision is refused. | PROPOSED (RULE-APR-07; FR-APR-010) |
| Status | Is the innovation awaiting a decision (Submitted)? | The action is refused. Other statuses cannot be decided. | PROPOSED (consistent with RULE-APR-07) |

### 3.3 Assessment by the Tower Lead

The PDF says the Tower Lead "reviews" the idea and then approves, rejects, or requests modification. It does **not** say what the Tower Lead must check: no checklist, no scoring, no minimum benefit, and no required assessment of priority, effort, or cost. The system does not judge the content of an idea. It records the Tower Lead's decision. The criteria are **PENDING (PD-83)**.

---

## 4. Approval Process

### 4.1 Overview

| Item | Details |
|---|---|
| Decision | **Approve** (DP-05) |
| Responsible role | Tower Lead of the innovation's tower (CONFIRMED, RULE-APR-02). Other roles: PENDING (PD-06). |
| Permission | PRM-APR-03 |
| Requirements | FR-APR-003, FR-APR-005, FR-APR-009 |
| Precondition | The innovation has the status Submitted, has no decision on its current version, and the user passed DP-03 and DP-04. |

### 4.2 Process Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| AP-09 | Tower Lead | Chooses **Approve** on the Innovation Review screen. A comment may be entered only if the rules allow it. | CONFIRMED (decision); comment PENDING (PD-21) |
| AP-10 | System | Runs the checks DP-03 and DP-04. | See Section 3.2 |
| AP-11 | System | In **one transaction**, sets the status to **Approved**, writes the approval history entry, writes the status history entry, and stores the event `InnovationApproved`. If any part fails, nothing is saved. | CONFIRMED (FR-APR-005, FR-APR-009; NFR-REL-007) |
| AP-12 | System | Makes the innovation available on the assignment screen. | CONFIRMED (FR-APR-005) |
| AP-13 | System | Creates an audit entry for the decision. | CONFIRMED (FR-AUD-001); scope PENDING (PD-31) |
| AP-14 | System | Shows the result to the Tower Lead. | Derived |

### 4.3 Outcomes

| Outcome | Description | Label |
|---|---|---|
| Status | **Approved** | CONFIRMED |
| Approval history | Innovation, decision, decision maker, role used (GAR-11), and date and time. The entry cannot be changed by users. | CONFIRMED (FR-APR-009); fields PROPOSED (RULE-APR-06) |
| Next step | **WF-04 Assignment.** The innovation is **not** assigned automatically. An authorised role assigns it in a separate action; the Tower Lead is a proposed actor based on the portal screen. | Assignment action CONFIRMED; responsible role **PENDING** (PD-06) |
| Employee informed | Whether the employee receives a notification of the approval is not defined (Section 10). | PENDING (PD-28) |

---

## 5. Rejection Process

### 5.1 Overview

| Item | Details |
|---|---|
| Decision | **Reject** (DP-05) |
| Responsible role | Tower Lead of the innovation's tower (CONFIRMED). Other roles: PENDING (PD-06). |
| Permission | PRM-APR-04 |
| Requirements | FR-APR-003, FR-APR-006, FR-APR-009 |
| Precondition | Same as for approval (Section 4.1). |

### 5.2 Process Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| AP-15 | Tower Lead | Chooses **Reject**. Whether a reason is optional or required is not defined. | CONFIRMED (decision); reason PENDING (PD-21) |
| AP-16 | System | Runs the checks DP-03 and DP-04. | See Section 3.2 |
| AP-17 | System | In **one transaction**, sets the status to **Rejected**, writes the approval history entry and the status history entry, and stores the event `InnovationRejected`. | CONFIRMED (FR-APR-006, FR-APR-009) |
| AP-18 | System | Shows the decision to the submitting employee. | CONFIRMED (FR-APR-006) |
| AP-19 | System | Creates an audit entry. | CONFIRMED (FR-AUD-001) |

### 5.3 Outcomes

| Outcome | Description | Label |
|---|---|---|
| Status | **Rejected**. The review of this submission is closed. | CONFIRMED (FR-APR-006) |
| Assignment | A rejected innovation does **not** go to assignment. | PROPOSED (RULE-APR-08), consistent with CONFIRMED RULE-APR-03 |
| Employee | The employee sees the decision. | CONFIRMED |
| What the employee can do next (for example, resubmit the same idea or submit a new one) | **Not defined.** | **PENDING (PD-07; RULE-APR-11)** |
| Reopening a rejected innovation | Not defined. | PENDING (PD-54) |
| Reports | The innovation remains in the records and in statistics (`innovation_workflow.md`, WF-12). | CONFIRMED (derived) |

This document does **not** add a "Closed" status for rejected innovations. Whether "Closed" is a status at all is pending (PD-82).

---

## 6. Modification Request Process

### 6.1 Overview

| Item | Details |
|---|---|
| Decision | **Request Modification** (DP-05) |
| Responsible role | Tower Lead of the innovation's tower (CONFIRMED). Other roles: PENDING (PD-06). |
| Permission | PRM-APR-05 |
| Requirements | FR-APR-003, FR-APR-007, FR-APR-009 |
| Precondition | Same as for approval (Section 4.1). |

### 6.2 Process Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| AP-20 | Tower Lead | Chooses **Request Modification**. Whether the Tower Lead can or must say **what** to change is not defined. | CONFIRMED (decision); comment PENDING (PD-21) |
| AP-21 | System | Runs the checks DP-03 and DP-04. | See Section 3.2 |
| AP-22 | System | In **one transaction**, sets the status to **Modification Requested**, writes the approval history entry and the status history entry, and stores the event `ModificationRequested`. | CONFIRMED (FR-APR-007, FR-APR-009) |
| AP-23 | System | Returns the innovation to the employee and shows the request on the employee's **My Innovations** screen. | CONFIRMED (FR-APR-007; RULE-APR-05) |
| AP-24 | System | Creates an audit entry. | CONFIRMED (FR-AUD-001) |

### 6.3 Outcomes

| Outcome | Description | Label |
|---|---|---|
| Status | **Modification Requested** | CONFIRMED |
| Owner of the next action | The **employee** changes the innovation. The Tower Lead has no further action until it is resubmitted. | CONFIRMED |
| The decision on this version | The decision is final for this version. No second decision on it is possible. | PROPOSED (RULE-APR-07) |
| Time allowed for the employee | **Not defined.** The PDF sets no time limit and no reminder. | PENDING (PD-85) |
| Number of modification requests | **Not limited and not defined.** No limit is added. | PENDING (PD-85) |

*Decision point DP-06 (does the employee resubmit?) follows in Section 7.*

---

## 7. Re-submission Process

### 7.1 Overview

| Item | Details |
|---|---|
| Responsible role | The **employee who submitted the innovation** (scope: own record). |
| Permission | PRM-SUB-03 |
| Requirements | FR-SUB-010; RULE-SUB-05 |
| Precondition | The innovation has the status Modification Requested. |

### 7.2 Process Steps

| Step | Actor | Action | Label |
|---|---|---|---|
| AP-25 | Employee | Opens the returned innovation on **My Innovations** and reads the modification request. | CONFIRMED (FR-APR-007) |
| AP-26 | Employee | Changes the submission and **resubmits** it (DP-06). Which fields may be changed, and whether attachments may be added or removed, is not defined. | CONFIRMED (FR-SUB-010); field rules PENDING (PD-22, PD-05, PD-09) |
| AP-27 | System | Checks that the user is the submitter and that the status is Modification Requested. Other users and other statuses are refused. | CONFIRMED (PRM-SUB-03 scope: own) |
| AP-28 | System | Validates the changed submission with the same checks as at the first submission (**DP-07**; Section 3.1). | CONFIRMED (derived from FR-SUB-006) |
| AP-29 | System | In **one transaction**, saves the changes, sets the status back to **Submitted**, and records the resubmission. The previous version and decision stay in the history. | CONFIRMED (FR-SUB-010: previous version and decision remain in history); version counter PROPOSED (A-121) |
| AP-30 | System | Makes the innovation visible again in the **Pending Approvals** list of the **same Tower Lead**. | CONFIRMED (FR-SUB-010) |
| AP-31 | System | Creates an audit entry. | CONFIRMED (FR-AUD-001) |

### 7.3 Outcomes

| Outcome | Description | Label |
|---|---|---|
| Status | **Submitted** again | CONFIRMED (the loop is in PDF §15); status name indicative |
| Reviewer | The same Tower Lead. If the Tower Lead has changed or is absent: not defined. | CONFIRMED (FR-SUB-010); exception PENDING (PD-32, PD-48) |
| New decision | A new decision is possible **only after** a resubmission. The new version receives one decision. | PROPOSED (RULE-APR-07; FR-APR-010) |
| Identification of the new version | The same Innovation ID with a higher submission version is proposed. Whether the earlier version and decision are visible to the Tower Lead at the next review is not defined. | PROPOSED (A-121); PENDING (PD-86) |
| Event stored on resubmission | Not defined in the event list. | PENDING (PD-86) |
| Resubmission after a **rejection** | Not defined. | PENDING (PD-07) |
| Limit on resubmissions | Not defined. No limit is added. | PENDING (PD-85) |

After a resubmission, the flow returns to **AP-05** (Tower Lead review). The loop can repeat. The PDF shows this loop as "Request Modification → Employee Submits Innovation" (PDF §15).

---

## 8. Responsible Roles

### 8.1 Roles and Their Part in the Approval Workflow

*Source: PDF §3.1, §3.2; `user_roles_and_permissions.md` (PRM-SUB-01 to 05, PRM-APR-01 to 07, GAR-11)*

| Role | Part in the Approval Workflow | Permissions | Label |
|---|---|---|---|
| **Employee** | Submits the idea. Attaches documents to their own submission. Changes and resubmits after a modification request. Sees the decision on own submissions. | PRM-SUB-01, PRM-SUB-02, PRM-SUB-03; PRM-APR-07 (own, partly pending) | CONFIRMED. Edit or withdraw at other times: PENDING (PD-22) |
| **Tower Lead** | Sees the Pending Approvals of **own tower**. Reviews. Approves, rejects, or requests modification. | PRM-APR-01 to 05 (own tower) | CONFIRMED |
| **System** | Validates submissions. Routes them to the Tower Lead of the tower. Checks authority and conflicting decisions. Records the history, status change, audit entry, and event in one transaction. | – | CONFIRMED (derived) |
| **Super Admin** | Does **not** take part in the approval. Maintains users, towers, and the Tower Lead of each tower. | No PRM-APR permission (✖) | CONFIRMED |
| **Innovation Manager** | Can view all innovations. **Decision authority is not defined.** | PRM-SUB-05 (all towers); PRM-APR-01 to 05 are "?" | PENDING (PD-06) |
| **Project Manager** | Monitors assigned innovations. No approval permission. | PRM-SUB-05 (assigned); PRM-APR ✖ | CONFIRMED (no approval role) |
| **Management** | Views performance and reports. No approval permission. | PRM-APR ✖. Viewing individual records: pending | CONFIRMED (no approval role); PENDING (PD-44) |

### 8.2 Approval Hierarchy and Limits

| Question | Answer in the Project Documents | Label |
|---|---|---|
| Is there a second level of approval above the Tower Lead? | **Not defined.** The PDF names only the Tower Lead. | PENDING (PD-06, PD-84) |
| Does the approval depend on limits (for example, cost, effort, or priority)? | **Not defined.** | PENDING (PD-84) |
| Can the Tower Lead delegate or act through a deputy? | **Not defined.** | PENDING (PD-32, PD-48) |
| Can a decision be overridden or reversed after it is recorded? | **Not defined.** A decision on a version is final (proposed). The approval history cannot be changed. | PROPOSED (RULE-APR-07); CONFIRMED (history, FR-APR-009) |
| Does the system escalate a submission that stays undecided? | **Not defined.** The PDF's escalation applies to overdue assigned work, not to undecided submissions. | PENDING (PD-50, PD-84) |

None of these is assumed in this document.

---

## 9. Status Changes

### 9.1 Status Changes in the Approval Workflow

The names are indicative (A-10, PD-05).

| From | To | Trigger | Done By | Label |
|---|---|---|---|---|
| (none) | **Submitted** | Valid submission | Employee, through the system | CONFIRMED (FR-SUB-007) |
| Submitted | **Approved** | Approve | Tower Lead | CONFIRMED (FR-APR-005) |
| Submitted | **Rejected** | Reject | Tower Lead | CONFIRMED (FR-APR-006) |
| Submitted | **Modification Requested** | Request Modification | Tower Lead | CONFIRMED (FR-APR-007) |
| Modification Requested | **Submitted** | Resubmission | Employee | CONFIRMED (FR-SUB-010) |
| Approved | Assigned | Assignment with a target date | Role not yet confirmed; Tower Lead is only a proposed actor (PD-06) | PROPOSED / PENDING |
| Rejected | (not defined) | – | – | PENDING (PD-07, PD-54) |

Other changes are **not allowed** in this workflow: for example, Approved back to Submitted, or Rejected directly to Approved (PROPOSED, RULE-APR-07).

```mermaid
stateDiagram-v2
    state "Modification Requested" as ModReq
    [*] --> Submitted : Employee submits a valid idea
    Submitted --> Approved : Tower Lead approves
    Submitted --> Rejected : Tower Lead rejects
    Submitted --> ModReq : Tower Lead requests modification
    ModReq --> Submitted : Employee resubmits
    Approved --> [*] : Goes to assignment WF-04
    Rejected --> [*] : Next step pending PD-07
```

### 9.2 What Is Recorded at Each Decision

*The table names are used as in `innovation_workflow.md`. They should be checked against `database_design.md`.*

| Record | Content | Written When | Label |
|---|---|---|---|
| Approval history (Approval_History) | Innovation, decision, decision maker, role used, date and time | Every decision | CONFIRMED (FR-APR-009; GAR-11); fields PROPOSED (RULE-APR-06) |
| Innovation record (Innovations) | The new status | Every decision and every resubmission | CONFIRMED |
| Status history (Innovation_Status_History) | The change of status | Every status change | As used in `innovation_workflow.md` |
| Audit log (Audit_Logs) | Actor, action, record, date and time | Every decision and resubmission | CONFIRMED (FR-AUD-001); scope PENDING (PD-31) |
| Domain event | `InnovationSubmitted`, `InnovationApproved`, `InnovationRejected`, `ModificationRequested` | Stored with the data change in the same transaction | CONFIRMED (`system_architecture.md` §5.5) |

The approval history and the audit log cannot be edited or deleted by any user (FR-APR-009; GAR-10).

---

## 10. Notifications Related to Approval

### 10.1 What the Project Documents Define

The PDF's notification engine is defined for **assigned innovations** (PDF §5; FR-NTF-002). The PDF does **not** define any automatic notification for the review or approval stage. No reminder rule applies before an innovation has an assignee and a target date (RULE-REM-10, proposed).

### 10.2 Possible Notification Points

| Point | Description | What Is Defined | Label |
|---|---|---|---|
| New submission waiting | The Tower Lead learns that a new submission is waiting. | The submission appears in the **Pending Approvals** list. No notification is defined. | CONFIRMED (list); notification PENDING (PD-28) |
| Reminder to decide | The Tower Lead is reminded of undecided submissions. | Not defined. | PENDING (PD-50; RULE-APR-13) |
| Decision shown to the employee | The employee sees the decision. | Shown on screen: the decision for a rejection (FR-APR-006) and the modification request on My Innovations (FR-APR-007). For an approval, the status is shown on My Innovations (FR-SUB-009). | CONFIRMED (on screen) |
| Decision sent to the employee | The employee receives a message by WhatsApp, Email, or phone call. | Not defined. | PENDING (PD-28) |
| Resubmission waiting | The Tower Lead learns that a returned idea has been resubmitted. | The innovation reappears in the Pending Approvals list. No notification is defined. | CONFIRMED (list); notification PENDING (PD-28) |
| Reminder to resubmit | The employee is reminded to answer a modification request. | Not defined. | PENDING (PD-85) |
| After approval | After assignment, the engine sends the Assignment Confirmation (Day 1 of the PDF example schedule). This belongs to the assignment step, not to approval. | Defined in the PDF §5.2 as an example. | CONFIRMED (example); outside this document |

### 10.3 Rule Applied in This Document

Until PD-28 is decided, this workflow assumes that approval decisions are communicated **on screen only** (A-122). No channel, message content, or timing is assumed for approval notifications.

---

## 11. Exception Scenarios

| ID | Scenario | Where It Occurs | Handling | Label |
|---|---|---|---|---|
| EX-01 | Submission is not valid. | DP-01 | The submission is not saved. Messages are shown and the data is kept. The employee corrects it. | CONFIRMED (FR-SUB-006); fields PENDING (PD-05) |
| EX-02 | The tower has no Tower Lead, several, or an absent Tower Lead. | DP-02 | Not defined. No substitute reviewer is assumed. | PENDING (PD-32, PD-48) |
| EX-03 | The Tower Lead is also the submitter. | DP-03 | Not defined. Whether a Tower Lead may submit in their own tower, and who reviews it, is open. | PENDING (PD-47; RULE-SUB-15, RULE-APR-12) |
| EX-04 | A user who is not the Tower Lead of the tower tries to decide. | DP-03 | The action is denied. A security event is logged. No history entry is written. | CONFIRMED (FR-APR-004; NFR-SEC-013) |
| EX-05 | Another manager role (for example, the Innovation Manager) tries to decide. | DP-03 | Denied until PD-06 is decided. | PENDING (PD-06) |
| EX-06 | A decision is already recorded for this version (two Tower Leads, a repeated click, or a late second decision). | DP-04 | The second decision is refused with a message. No data changes. | PROPOSED (RULE-APR-07; FR-APR-010) |
| EX-07 | The innovation is no longer Submitted (for example, it was already decided). | DP-04 | The action is refused. | PROPOSED |
| EX-08 | The save fails while a decision is recorded. | AP-11, AP-17, AP-22 | The transaction is rolled back. Status, history, and event stay unchanged. The Tower Lead sees a safe message and can try again. | CONFIRMED (NFR-REL-007, NFR-REL-008) |
| EX-09 | The Tower Lead does not decide for a long time. | After AP-03 | Not defined. No time limit, reminder, or escalation is added. | PENDING (PD-50, PD-84) |
| EX-10 | The employee does not resubmit after a modification request. | DP-06 | Not defined. No time limit and no automatic closure is added. | PENDING (PD-85) |
| EX-11 | The Tower Lead requests modification many times. | Loop AP-20 to AP-30 | Not limited. No maximum is added. | PENDING (PD-85) |
| EX-12 | The employee wants to edit or withdraw a submission that is waiting for review. | Before DP-05 | Not defined. | PENDING (PD-22; PRM-SUB-04) |
| EX-13 | The employee wants to submit again after a rejection. | After AP-17 | Not defined. | PENDING (PD-07) |
| EX-14 | A duplicate or similar idea is submitted. | DP-01 | Not defined. | PENDING (PD-49) |
| EX-15 | An attachment cannot be opened or is not accepted. | DP-01, AP-06 | Not defined. | PENDING (PD-09) |
| EX-16 | The Tower Lead changes role or tower, leaves, or is deactivated while submissions are pending. | After AP-03 | Not defined. | PENDING (PD-48) |
| EX-17 | The innovation is put on hold or cancelled while awaiting a decision. | Before DP-05 | Not defined. The PDF has no such status. | PENDING (PD-56) |
| EX-18 | A decision is entered without the required comment. | DP-05 | Not applicable until PD-21 is decided. | PENDING (PD-21) |

---

## 12. Approval Workflow Diagram

### 12.1 Diagram

The diagram shows the complete approval workflow with the decision points DP-01 to DP-07 (Section 2.3). Dashed boxes show points where the PDF leaves the next step open.

```mermaid
flowchart TD
    A["WF-01 Employee submits innovation"]
    DP1{"DP-01 Is the submission valid?"}
    E1["Not saved - messages shown, employee corrects and submits again"]
    S["Saved with status Submitted and unique Innovation ID"]
    DP2{"DP-02 Does the tower have a Tower Lead who can review?"}
    E2["Not defined - pending PD-32 and PD-48"]
    L["Submission appears in Pending Approvals of the Tower Lead"]
    R["WF-02 Tower Lead opens Innovation Review and assesses the idea - criteria pending PD-83"]
    DP3{"DP-03 Is the user the Tower Lead of this tower?"}
    E3["Access denied - security event logged - other roles pending PD-06 - own submission pending PD-47"]
    DP4{"DP-04 Does this version already have a decision?"}
    E4["Refused as a conflicting decision"]
    DP5{"DP-05 Tower Lead decision"}

    AP["Status Approved - approval history, audit entry, and event recorded"]
    ASG["WF-04 Assignment - separate action"]

    RJ["Status Rejected - decision shown to employee"]
    RJ2["Next step after rejection - pending PD-07"]

    MR["Status Modification Requested - returned to employee"]
    DP6{"DP-06 Does the employee resubmit?"}
    E6["No time limit or rule - pending PD-85"]
    CH["Employee changes the submission and resubmits"]
    DP7{"DP-07 Is the resubmitted version valid?"}
    E7["Not saved - employee corrects it"]
    RV["New submission version - status Submitted - same Tower Lead"]

    A --> DP1
    DP1 -->|No| E1
    E1 --> A
    DP1 -->|Yes| S
    S --> DP2
    DP2 -->|"No, several, or absent"| E2
    DP2 -->|Yes| L
    L --> R
    R --> DP3
    DP3 -->|No| E3
    DP3 -->|Yes| DP4
    DP4 -->|Yes| E4
    DP4 -->|No| DP5

    DP5 -->|Approve| AP
    AP --> ASG
    DP5 -->|Reject| RJ
    RJ --> RJ2
    DP5 -->|"Request Modification"| MR
    MR --> DP6
    DP6 -->|"No response"| E6
    DP6 -->|Yes| CH
    CH --> DP7
    DP7 -->|No| E7
    E7 --> CH
    DP7 -->|Yes| RV
    RV --> DP2

    classDef pending stroke-dasharray: 5 5
    class E2,E6,RJ2 pending
```

### 12.2 How to Read the Diagram

| Part of the Diagram | Explanation |
|---|---|
| DP-01 and DP-07 | The same validation is made at the first submission and at every resubmission (Section 3.1). |
| DP-02 | A submission can reach a Tower Lead only if the tower has one who can review. The rule for the other cases is pending. |
| DP-03 and DP-04 | The system protects the decision: only the authorised Tower Lead can decide, and only once for each version. |
| DP-05 | The only decision point made by a person in the review. It has exactly three outcomes. |
| Approve | The flow leaves the approval workflow and enters assignment (WF-04). |
| Reject | The review of this submission ends. What follows is not defined. |
| Request Modification | The flow enters a loop: the employee changes the idea, and the new version returns to the same Tower Lead (DP-02, then a new review). |

---

## 13. Assumptions

These assumptions extend A-01 to A-118. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-119 | "Initial validation" has two parts: (a) the **system's** validation of the submission before it reaches the Tower Lead, and (b) the **eligibility checks** the system makes before it accepts a decision. The Tower Lead's own assessment of the idea is not a system validation. | The PDF names the Tower Lead's initial review (Step 2) but no validation step. The two system checks follow from FR-SUB-006, FR-APR-004, and FR-APR-010. | Section 3; PD-83 |
| A-120 | The system does not judge the content or merit of an idea. It checks the data, the authority of the user, and the status, and it records the Tower Lead's decision. | The PDF defines no approval criteria and no automatic evaluation. | PD-83, PD-84 |
| A-121 | A resubmission is a **new version of the same innovation**: the same Innovation ID with a higher submission version. Earlier versions and decisions stay in the history. | `innovation_workflow.md` (ALT-01) proposes a submission version. FR-SUB-010 says the previous version and decision remain in the history. To be checked against `database_design.md`. | RULE-APR-07; PD-86 |
| A-122 | Until PD-28 is decided, approval decisions are communicated **on screen only**. No automatic notification is assumed for the approval stage. | The PDF defines notifications for assigned innovations only. FR-APR-006 and FR-APR-007 define on-screen display. | Section 10; PD-28 |
| A-123 | **Rejected** is the end of the review of that submission. No "Closed" status is added for it. | The PDF has no such status for rejected innovations. PD-82 asks whether "Closed" exists at all. | PD-07, PD-82 |

---

## 14. Pending Clarifications

### 14.1 New Pending Decisions

| ID | Question | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-83 | What criteria does the Tower Lead use to approve, reject, or request modification? Must the Tower Lead assess, for example, benefit, effort, cost, or priority, and is a checklist or a score used? | The PDF says only that the Tower Lead "reviews". Without criteria, decisions are not comparable, and a Tower Lead has no guide for the content of a modification request. | `screen_design.md`, `business_rules.md` revision | Open |
| PD-84 | Is there any **approval hierarchy or approval limit**: a second approval level, limits by cost, effort, or priority, or escalation of a submission that stays undecided? | The PDF defines one review by the Tower Lead and no limits. None is assumed. The answer affects roles, statuses, and the escalation workflow. | `escalation_workflow.md`, `user_roles_and_permissions.md` revision | Open |
| PD-85 | Is there a **limit or timing for modification cycles**: a maximum number of modification requests, a time allowed for the employee to resubmit, a reminder, and an outcome if the employee does not resubmit? | The PDF names pending ideas as a problem (§1.1) but gives no rule for an idea that waits for the employee. | `business_rules.md` revision, `notification_workflow.md` | Open |
| PD-86 | How is a **resubmission identified and shown**: the same Innovation ID with a submission version, what the Tower Lead sees of earlier versions, decisions, and comments at the next review, and which event is stored? | FR-SUB-010 keeps the earlier version and decision in the history. The event list has no event for a resubmission. | `database_schema.sql`, `api_specification.md` | Open |

### 14.2 Pending Clarifications by Section

| Section | Pending Decisions |
|---|---|
| 2 Submission review | PD-05, PD-06, PD-32, PD-47, PD-48, PD-50, PD-83 |
| 3 Initial validation | PD-05, PD-09, PD-10, PD-32, PD-42, PD-47, PD-48, PD-49, PD-83 |
| 4 Approval | PD-06, PD-21, PD-28, PD-31 |
| 5 Rejection | PD-07, PD-21, PD-54, PD-82 |
| 6 Modification request | PD-06, PD-21, PD-85 |
| 7 Re-submission | PD-05, PD-07, PD-09, PD-22, PD-32, PD-48, PD-85, PD-86 |
| 8 Responsible roles | PD-06, PD-32, PD-44, PD-48, PD-84 |
| 9 Status changes | PD-05, PD-07, PD-31, PD-54 |
| 10 Notifications | PD-28, PD-50, PD-85 |
| 11 Exceptions | PD-05, PD-06, PD-07, PD-09, PD-21, PD-22, PD-32, PD-47, PD-48, PD-49, PD-50, PD-56, PD-84, PD-85 |

### 14.3 Meaning of the Decisions Used

| ID | Topic |
|---|---|
| PD-05 | Innovation fields, required fields, allowed values, status names, and whether Overdue is a status |
| PD-06 | Which role performs each "manager" step |
| PD-07 | What happens after a rejection |
| PD-09 | Attachment rules |
| PD-10 | Tower selection and employees in more than one tower |
| PD-21 | Decision comments: allowed, required, and who can read them |
| PD-22 | Editing or withdrawing a submission |
| PD-28 | Message content and the events that trigger notifications |
| PD-31 | Audit scope |
| PD-32 | Tower with no Tower Lead, several, or an absent Tower Lead |
| PD-42 | Whether other roles can submit, and whether a user can hold more than one role |
| PD-44 | Whether Management can open individual records |
| PD-47 | Conflict-of-interest rules |
| PD-48 | Handling of open work when a user changes role, leaves, or is absent |
| PD-49 | Duplicate or similar ideas |
| PD-50 | Review time limit and reminders for the Tower Lead |
| PD-54 | Reopening completed, rejected, or closed innovations |
| PD-56 | Putting an innovation on hold or cancelling it |
| PD-82 | Whether "Closed" is a separate status |

---

## Appendix A: Traceability

### A.1 Approval Workflow to Requirements

| Section | PDF Reference | Functional Requirements | Business Rules | Permissions |
|---|---|---|---|---|
| 2 Submission review | §4 Step 2; §12 | FR-SUB-007, FR-APR-001, FR-APR-002 | RULE-SUB-04, RULE-APR-01 | PRM-APR-01, PRM-APR-02, PRM-SUB-05 |
| 3 Initial validation | §7.3 | FR-SUB-005, FR-SUB-006, FR-APR-004, FR-APR-010 | RULE-SUB-03, RULE-SUB-09, RULE-APR-07 | PRM-SUB-01 |
| 4 Approval | §4 Step 3 | FR-APR-003, FR-APR-005, FR-APR-009 | RULE-APR-02, RULE-APR-03, RULE-APR-04, RULE-APR-06 | PRM-APR-03 |
| 5 Rejection | §4 Step 3 | FR-APR-003, FR-APR-006, FR-APR-009 | RULE-APR-08, RULE-APR-11 | PRM-APR-04 |
| 6 Modification request | §4 Step 3; §15 | FR-APR-003, FR-APR-007, FR-APR-009 | RULE-APR-05 | PRM-APR-05 |
| 7 Re-submission | §4 Step 3; §15 | FR-SUB-010, FR-APR-010 | RULE-SUB-05, RULE-APR-07 | PRM-SUB-03 |
| 8 Roles | §3.1, §3.2 | FR-APR-004; FR-AUTH-004 | RULE-APR-01, RULE-APR-09 | PRM-APR-01 to 07; GAR-11 |
| 9 Status changes | §9.1 | FR-APR-005 to 007, FR-SUB-007 | RULE-APR-04, RULE-APR-06 | – |
| 10 Notifications | §5 | FR-NTF-002; FR-APR-006, FR-APR-007 | RULE-APR-13; RULE-REM-10 | – |
| 11 Exceptions | – | FR-APR-004, FR-APR-010; FR-SUB-011 | RULE-APR-09 to 14; RULE-SUB-12 to 15 | PRM-SUB-04 |

### A.2 Link to `innovation_workflow.md`

| This Document | `innovation_workflow.md` |
|---|---|
| Sections 2, 3, and 7 (review, validation, resubmission) | WF-01, WF-02 |
| Sections 4, 5, and 6 (decisions) | WF-03 |
| Section 6 and 7 (modification loop) | ALT-01 |
| Section 5 (rejection) | ALT-02 |
| EX-02, EX-03 | ALT-12 |
| Approved innovation enters assignment | WF-04 |

---

## Appendix B: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The workflow matches PDF §4 Steps 2–3 and the approved requirements.
- [ ] **No approval hierarchy or approval limit has been assumed.** Every such point is marked PENDING.
- [ ] Every decision point (DP-01 to DP-07) has all its outcomes described.
- [ ] Each **Proposed** element (A-119 to A-123) is confirmed, changed, or removed.
- [ ] Each new **Pending** decision (PD-83 to PD-86) has an owner and a plan.
- [ ] Table and field names in Section 9.2 are checked against `database_design.md`.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| Stage 1 requirement documents | Stage 1 | Drafts (approval pending) |
| `system_architecture.md`, `database_design.md` | Stage 2 and 3 | As referenced by `innovation_workflow.md` |
| `innovation_workflow.md` | Stage 4 | Draft for review |
| `approval_workflow.md` (this document) | Stage 4 | Draft v0.1 for review |
| `notification_workflow.md`, `escalation_workflow.md` | Stage 4 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
