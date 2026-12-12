# Business Requirements Document (BRD)

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `business_requirements.md`
**Location in repository:** `docs/01_Requirements/business_requirements.md`
**Stage:** Stage 1 – Requirement Analysis
**Version:** 0.3 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project"

---

## Document Control

| Item | Details |
|---|---|
| Project Title | AI Innovation Tracking & Automated Follow-up Management System |
| Project Category | Enterprise Application Development |
| Project Level | Enterprise-Level Real-Time Project |
| Development Methodology | AI-Assisted Software Engineering |
| Document Format | Markdown (`.md`); diagrams in Mermaid |
| Author | To be completed by the student |
| Reviewer | To be completed |
| Approval Status | Pending |

### Revision History

| Version | Date | Description |
|---|---|---|
| 0.1 | 04-12-2026 | First draft |
| 0.2 | 04-12-2026 | Reorganised into the 10-section structure requested for the BRD. Requirement IDs (BR, A, C, PD) are unchanged from 0.1. Business Benefits and Expected Outcomes sections added. |
| 0.3 | 04-12-2026 | Business workflow diagrams expanded in Section 5.2: role-based workflow diagram and automated follow-up workflow diagram added. PD-06 extended. No requirement IDs changed. |

### How to Read the Markers in This Document

| Marker | Meaning |
|---|---|
| **BR-xx** | A business requirement. Each one lists its source in the project PDF. The full list is in [Appendix A](#appendix-a-business-requirements-catalogue). |
| **A-xx** | An assumption. It is not confirmed and must be validated. |
| **C-xx** | A constraint. |
| **PD-xx** | A pending decision or open question. It must be answered before the related design work is finalised. |
| **PDF §n** | The section of the project PDF that supports the statement. |
| **Project scope** | The statement comes from the project scope list given for this project, not from a specific PDF section. |

### Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Background](#2-business-background)
3. [Existing Business Problems](#3-existing-business-problems)
4. [Project Objectives](#4-project-objectives)
5. [Proposed Business Solution](#5-proposed-business-solution)
6. [Project Scope](#6-project-scope)
7. [Stakeholders](#7-stakeholders)
8. [Business Benefits](#8-business-benefits)
9. [Expected Outcomes](#9-expected-outcomes)
10. [Assumptions and Constraints](#10-assumptions-and-constraints)
11. [Pending Decisions and Open Questions](#11-pending-decisions-and-open-questions)
- [Appendix A: Business Requirements Catalogue](#appendix-a-business-requirements-catalogue)
- [Appendix B: Reporting and Dashboard Needs](#appendix-b-reporting-and-dashboard-needs)
- [Appendix C: Business Data Overview](#appendix-c-business-data-overview)
- [Appendix D: Traceability to the Project PDF](#appendix-d-traceability-to-the-project-pdf)
- [Appendix E: Glossary](#appendix-e-glossary)
- [Appendix F: Review and Approval](#appendix-f-review-and-approval)

---

## 1. Project Overview

### 1.1 Purpose of This Document

This document describes **what the organisation needs** from the AI Innovation Tracking & Automated Follow-up Management System. It explains the business problem, objectives, proposed solution, scope, stakeholders, benefits, and expected outcomes.

It does **not** describe how the system will be built. Architecture, database design, API design, and source code are covered in later stages. This document is the base reference for the other Stage 1 documents: `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, and `business_rules.md`.

### 1.2 Project Summary

*Source: PDF §1.1, §1.2*

| Item | Description |
|---|---|
| Project name | AI Innovation Tracking & Automated Follow-up Management System |
| Type | Enterprise application for a large IT organisation with multiple technology towers |
| Main idea | A centralised platform where employees submit innovation ideas, managers review and approve them, and management teams monitor their progress until completion |
| Key feature | Automated follow-up through **WhatsApp, Email, and Phone Calls** to support timely completion, with escalation of overdue work |
| Users | Employees, Tower Leads, Innovation Managers, Project Managers, Management, and Super Admins |
| Current phase | Phase 1 – Requirement Analysis and Architecture (documentation only) |

### 1.3 Project Context in the Development Roadmap

*Source: PDF §20*

| Phase | Activities | Expected Outcome |
|---|---|---|
| Phase 1 | Requirement Analysis and Architecture | Complete Project Documentation |
| Phase 2 | Database and Backend Development | Working REST APIs |
| Phase 3 | Frontend Development | Employee and Admin Portals |
| Phase 4 | Notification Engine Development | WhatsApp, Email and Voice Integration |
| Phase 5 | Testing and Deployment | Working Enterprise Application |

This BRD belongs to Phase 1. No application source code is created at this stage (C-01).

---

## 2. Business Background

*Source: PDF §1.1, §2*

### 2.1 Organisation and Technology Towers

The system is for a large IT organisation. Employees work across different technology towers and departments:

- Application Development
- Quality Assurance
- DevOps
- Data Engineering
- Infrastructure Management
- Cyber Security
- AI and Automation

### 2.2 Innovation Activity

Employees in these towers continuously identify opportunities to:

- Improve existing business processes.
- Introduce automation.
- Reduce operational costs.
- Implement innovative solutions.

Each tower has several employees working on different projects. Employees are encouraged to submit innovation ideas related to their own domains. Every submitted innovation must be **reviewed, approved, assigned, monitored, and completed within a specified timeline**.

### 2.3 Example Innovation Ideas

| Tower | Example Innovation Idea |
|---|---|
| Application Development | AI-Based Code Review Automation |
| Quality Assurance | AI-Based Test Case Generation |
| DevOps | Automated Deployment Monitoring |
| Data Engineering | Intelligent Data Quality Monitoring |
| Infrastructure Management | Automated Infrastructure Incident Detection |
| Cyber Security | AI-Based Security Alert Analysis |
| AI & Automation | Intelligent Document Processing |

### 2.4 Example Innovation Record

| Field | Sample Value |
|---|---|
| Innovation ID | INV-1001 |
| Innovation Title | AI-Based Test Case Generation |
| Tower | Quality Assurance |
| Submitted By | Employee A |
| Assigned To | Employee B |
| Submission Date | 01-12-2026 |
| Target Completion Date | 20-12-2026 |
| Priority | High |
| Status | In Progress |
| Progress | 40% |

> These are sample values from the PDF. The final field list, allowed values, and validation rules are pending (PD-05).

---

## 3. Existing Business Problems

*Source: PDF §1.1*

The PDF states that organisations often face challenges in collecting, tracking, monitoring, and implementing innovation ideas.

| ID | Problem | Business Impact |
|---|---|---|
| P-01 | Innovation ideas are not collected, tracked, and monitored in one central place. | Ideas can be lost or may not be visible to decision makers. |
| P-02 | Some ideas remain pending without proper follow-up. | Ideas are not implemented. |
| P-03 | Some projects miss their target completion dates because of a lack of monitoring and communication. | Benefits of the innovation are delayed. |
| P-04 | There is no structured way to review, approve, assign, and escalate innovations. | Responsibility and deadlines are unclear. *(Derived from the workflow needs in PDF §4.)* |
| P-05 | Management has limited visibility of innovation statistics, completion rates, pending work, and performance. | Management cannot make timely decisions. *(Derived from PDF §4 Step 11.)* |

> **Note:** P-01 to P-03 are stated in the PDF. P-04 and P-05 are derived from the needs the PDF describes (workflow and reporting) and are not stated as problems in the PDF. The PDF also does not describe the tools or process used today (for example, email or spreadsheets). See PD-01.

---

## 4. Project Objectives

*Source: PDF §1.2*

The system must allow the organisation to meet the following objectives.

| ID | Objective | Addresses Problem |
|---|---|---|
| OBJ-01 | Collect innovation ideas from employees. | P-01 |
| OBJ-02 | Organise innovations based on IT towers. | P-01 |
| OBJ-03 | Allow managers to review and approve submissions. | P-04 |
| OBJ-04 | Assign innovations to employees or teams. | P-02, P-04 |
| OBJ-05 | Define target completion dates. | P-03 |
| OBJ-06 | Monitor project progress. | P-02, P-03 |
| OBJ-07 | Automatically send follow-up notifications. | P-02, P-03 |
| OBJ-08 | Identify delayed and overdue innovations. | P-03 |
| OBJ-09 | Escalate pending tasks to responsible managers. | P-02, P-03 |
| OBJ-10 | Generate management dashboards and reports. | P-05 |

> The PDF does not give measurable targets for these objectives (for example, a target on-time completion rate). See PD-02.

---

## 5. Proposed Business Solution

### 5.1 Solution Summary

*Source: PDF §1.1*

The proposed solution is a **centralised platform** that supports the complete life of an innovation, from submission to completion and reporting. The platform has three main parts:

1. **Innovation management:** submission, tower-based organisation, review and approval, assignment, deadlines, and progress tracking.
2. **Automated Follow-up Engine:** background monitoring of deadlines, automated reminders through WhatsApp, Email, and Phone Calls, and escalation of overdue work. The PDF calls this "one of the most important modules" (PDF §5).
3. **Management visibility:** dashboards, reports, notification history, and audit logs.

### 5.2 Business Workflow

*Source: PDF §4*

| Step | Name | Description |
|---|---|---|
| 1 | Innovation Submission | An employee logs in and submits an innovation idea. |
| 2 | Initial Review | The respective Tower Lead reviews the submitted idea. |
| 3 | Approval | The Tower Lead approves, rejects, or requests modifications. |
| 4 | Assignment | The approved innovation is assigned to an employee or team. |
| 5 | Deadline Definition | A target completion date is configured. |
| 6 | Progress Monitoring | The assigned employee updates progress regularly. |
| 7 | Automated Follow-up | The system monitors pending activities and sends automated reminders. |
| 8 | Escalation | If the assigned activity is not completed within the defined timeline, the system escalates the issue to the responsible manager. |
| 9 | Completion | The employee submits the completed innovation for review. |
| 10 | Final Review | The manager verifies the implementation and marks the innovation as completed. |
| 11 | Reporting | Management views innovation statistics, completion rates, pending activities, and performance reports. |

Three diagrams follow. They show the same business process from different views. Detailed workflow diagrams (activity and sequence diagrams) will be prepared in Stage 4.

#### 5.2.1 High-Level Workflow Diagram

This diagram shows the business-level flow of the 11 steps.

```mermaid
flowchart TD
    A[Employee submits innovation] --> B[Tower Lead reviews]
    B --> C{Decision}
    C -->|Request modification| A
    C -->|Reject| R[Innovation rejected]
    C -->|Approve| D[Assign to employee or team]
    D --> E[Define target completion date]
    E --> F[Employee updates progress]
    F --> G{Completed?}
    G -->|No| H[System sends follow-up reminders]
    H --> I{Deadline passed?}
    I -->|No| F
    I -->|Yes| J[Escalate to responsible manager]
    J --> F
    G -->|Yes| K[Employee submits for final review]
    K --> L[Manager verifies and marks completed]
    L --> M[Management dashboards and reports]
```

> The PDF does not say what happens after a rejection (PD-07) or when the final review is not satisfactory (PD-08).

#### 5.2.2 Role-Based Workflow Diagram

This diagram shows **who does what** in each step. Each box is placed in the lane of the role that the PDF names for that step. Dotted lines and notes mark points where the PDF gives no rule.

```mermaid
flowchart TD
    subgraph EMP["Employee"]
        S1["Step 1: Submit innovation idea"]
        S6["Step 6: Update progress regularly"]
        S9["Step 9: Submit completed innovation for review"]
    end

    subgraph TL["Tower Lead"]
        S2["Step 2: Review submission"]
        S3{"Step 3: Decision"}
    end

    subgraph UNK["Actor not stated in the PDF - see PD-06"]
        S4["Step 4: Assign to employee or team"]
        S5["Step 5: Set target completion date"]
    end

    subgraph SYS["System - Automated Follow-up Engine"]
        S7["Step 7: Monitor deadlines and send reminders"]
        S8["Step 8: Escalate to responsible manager"]
        STOP["Stop all pending reminders"]
    end

    subgraph MGR["Manager - exact role pending, see PD-06"]
        S10{"Step 10: Implementation verified?"}
        S11["Mark innovation as Completed"]
    end

    subgraph MGT["Management"]
        S12["Step 11: View dashboards and reports"]
    end

    S1 --> S2
    S2 --> S3
    S3 -->|"Request modification"| S1
    S3 -->|"Reject"| REJ(["Rejected - next action pending, see PD-07"])
    S3 -->|"Approve"| S4
    S4 --> S5
    S5 --> S6
    S6 --> S7
    S7 -->|"Deadline not reached"| S6
    S7 -->|"Deadline passed and not completed"| S8
    S8 --> S6
    S6 -->|"Work completed"| S9
    S9 --> S10
    S10 -->|"Yes"| S11
    S10 -.->|"No - rule pending, see PD-08"| S6
    S11 --> STOP
    S11 --> S12
```

**Reading notes:**

- Steps 4 and 5 are placed in a separate lane because the PDF does not say which role assigns the innovation or sets the target completion date (PD-06).
- Step 8 is performed by the system. The person who receives the escalation is the "responsible manager", whose role is not named in the PDF (PD-06, A-04).
- Reminders stop when the innovation is marked as completed (BR-023, BR-039).

#### 5.2.3 Automated Follow-up Workflow Diagram

This diagram shows how the system handles **each scheduled reminder** in the background (PDF §5.2 to §5.4). The employee does not need to be logged in (BR-035).

```mermaid
flowchart TD
    A["Scheduled reminder time is reached"] --> B["Run pre-send checks: completed, progress updated, deadline extended, extension request pending, assignment changed, already sent"]
    B --> C{"Do the checks allow sending?"}
    C -->|"No - innovation is completed"| X["Stop all pending reminders"]
    C -->|"No - other check results"| Y["Skip, delay, or cancel - rule pending, see PD-12"]
    C -->|"Yes"| D["Send notification through the configured channel: WhatsApp, Email, or Phone Call"]
    D --> E["Record the notification in the notification log"]
    E --> F{"Did delivery fail?"}
    F -->|"Yes"| G["Retry - rules pending, see PD-13"]
    G --> D
    F -->|"No"| H["Wait for the next scheduled reminder or escalation event"]
    H --> A
```

**Reading notes:**

- The six pre-send checks come from PDF §5.3. The PDF does not say what the system must do for each check result, except that reminders stop when the innovation is completed (PD-12).
- Retry is required by PDF §5.4, but the number of attempts and the interval are not defined (PD-13).
- In the PDF's sample schedule, a **Manager Alert** is sent on Day 15 (deadline) and an **Overdue Escalation** goes to the employee and the manager on Day 16. The schedule is an example only and is configurable (BR-036).

### 5.3 Automated Follow-up and Notification Solution

*Source: PDF §5*

**Channels (BR-033):** WhatsApp, Email, and Automated Phone Calls.

**Background operation (BR-035):** The engine must work independently in the background. An employee does not need to be logged in to the application.

**Sample reminder schedule.** The PDF gives this schedule for an employee who has 15 days to complete an activity. It is an example only. The system administrator must be able to configure reminder intervals and escalation rules (BR-036).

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

**Checks before every notification (BR-038).** The system must verify:

1. Is the innovation already completed?
2. Has the employee updated the progress?
3. Has the deadline been extended?
4. Is an extension request pending?
5. Has the manager changed the assignment?
6. Has the notification already been sent?

If the innovation is completed, all pending reminders must stop automatically (BR-023, BR-039). The action to take for each check result is not defined in the PDF (PD-12).

**Technical concepts named in the PDF (§5.4):** background job processing, scheduled tasks, task queues, notification services, retry mechanisms, notification logs, escalation rules, and event-based processing. These will be handled in the architecture stage.

### 5.4 Role-Based Access

*Source: PDF §3*

| User Role | Responsibilities |
|---|---|
| Super Admin | Manages the complete application. |
| Innovation Manager | Monitors all innovation activities. |
| Tower Lead | Reviews and approves innovations within a tower. |
| Employee | Submits innovation ideas and updates progress. |
| Project Manager | Monitors assigned innovations and deadlines. |
| Management | Views overall innovation performance. |

Each user must have access only to the functions permitted by their assigned role (BR-030). The detailed permission matrix will be prepared in `user_roles_and_permissions.md`.

### 5.5 Management Visibility

Management can view total, approved, completed, pending, and overdue innovations, tower-wise and employee-wise performance, and overdue reports (see [Appendix B](#appendix-b-reporting-and-dashboard-needs)). The system also keeps notification history (BR-031) and audit logs (BR-032).

### 5.6 Business Requirements

The detailed business requirements (BR-001 to BR-041) are listed in [Appendix A](#appendix-a-business-requirements-catalogue).

---

## 6. Project Scope

### 6.1 In Scope

| Area | Capability | Source |
|---|---|---|
| Submission | Employee innovation submissions | Project scope; PDF §4 Step 1 |
| Tower management | Tower-based innovation management | Project scope; PDF §1.2 |
| Approval | Manager (Tower Lead) approval workflow | Project scope; PDF §4 Steps 2–3 |
| Assignment | Assignment to an employee or team | Project scope; PDF §4 Step 4 |
| Deadlines | Target completion date management | Project scope; PDF §4 Step 5 |
| Progress | Progress tracking and updates | Project scope; PDF §4 Step 6 |
| Notifications | Automated WhatsApp reminders | Project scope; PDF §5 |
| Notifications | Email notifications | Project scope; PDF §5 |
| Notifications | Automated phone call notifications | Project scope; PDF §5 |
| Monitoring | Deadline monitoring | Project scope; PDF §4 Step 7 |
| Escalation | Overdue escalation to responsible managers | Project scope; PDF §4 Step 8 |
| Completion | Completion submission and final review | PDF §4 Steps 9–10 |
| Reporting | Management dashboards and reports | Project scope; PDF §4 Step 11 |
| History | Notification history | PDF §7.2; §18 |
| Audit | Audit logs | PDF §18 |
| Access | Role-based access control | PDF §3.2 |
| Configuration | Administrator-configurable reminder intervals and escalation rules | PDF §5.2 |

### 6.2 Out of Scope for This Stage

| Item | Reason |
|---|---|
| Application source code | Not allowed during Stage 1 (PDF §20). |
| Final backend technology decision | Confirmed by the user: ASP.NET Core Web API using C#. |
| Architecture, database, API, and UI design details | Covered in later documents and stages. |

### 6.3 Scope Items Not Defined in the PDF

The PDF does not say whether these are in or out of scope. They are **not** treated as requirements. See PD-04.

- Integration with a company login system (single sign-on) or employee directory.
- Mobile application (as opposed to web access).
- Multi-language notifications.
- Rewards, recognition, or benefit tracking for completed innovations.
- AI features inside the application. The PDF lists "Claude API / OpenAI API" in its proposed stack (§17), but no business requirement in the PDF describes an AI feature.

---

## 7. Stakeholders

### 7.1 Stakeholder Summary

| Stakeholder | Role in the Project | Main Interest |
|---|---|---|
| Employee | Submits ideas, updates progress, completes assigned innovations, receives reminders | Simple submission and clear assignments |
| Tower Lead | Reviews and approves innovations in their tower | Visibility of tower submissions and progress |
| Innovation Manager | Monitors all innovation activities across towers | Overall tracking and follow-up |
| Project Manager | Monitors assigned innovations and deadlines | Timely completion |
| Management | Views overall innovation performance | Reliable statistics and reports |
| Super Admin | Manages the complete application and configuration | Control of users, towers, reminder rules, and settings |
| Organisation leadership | Sponsors innovation activity | Ideas implemented on time |
| Instructor / Reviewer | Confirms the backend technology and reviews documents | Quality and completeness of documentation |
| External service providers | WhatsApp, Email, and Telephony/Voice services | Provide communication channels |

*Roles and responsibilities: PDF §3.1. Organisation leadership, instructor, and providers are added from the project context (PDF §6, §8.2) and the project instructions.*

### 7.2 Notification Recipients in the PDF

The PDF's sample schedule names **Employee** and **Manager** as notification recipients. The exact manager role (Tower Lead, Innovation Manager, or Project Manager) is not stated. See PD-06 and A-04.

> **Terminology note:** The project scope list uses "manager approval workflow", while PDF §3.1 and §4 say the **Tower Lead** reviews and approves. This document uses the PDF role names.

---


### 7.3 Six System Roles (PDF §3.1)

The project PDF identifies these six system roles. Their high-level responsibilities below follow the PDF; detailed permissions are maintained in `user_roles_and_permissions.md`.

| Role | Responsibility stated in the PDF |
|---|---|
| Super Admin | Manages the complete application and system configuration. |
| Innovation Manager | Monitors all innovation activities. |
| Tower Lead | Reviews and approves innovations within the relevant tower. |
| Employee | Submits innovation ideas and updates progress. |
| Project Manager | Monitors assigned innovations and deadlines. |
| Management | Views overall innovation performance through consolidated dashboards and reports. |

The PDF does not fully define every permission for each role. Unspecified actions remain **PENDING** in the role-permission matrix.

## 8. Business Benefits

The benefits below follow from the PDF's problems and objectives. They are **qualitative**. The PDF does not provide cost, time, or percentage figures, so none are claimed here (PD-02).

| ID | Benefit | Linked Problem | Linked Objectives |
|---|---|---|---|
| BEN-01 | **Central record of innovations.** All ideas are collected and kept in one place instead of being scattered or lost. | P-01 | OBJ-01, OBJ-02 |
| BEN-02 | **Tower-based organisation.** Ideas are grouped by tower, so each Tower Lead can focus on their own domain. | P-01 | OBJ-02 |
| BEN-03 | **Structured decisions.** Review, approval, rejection, and modification requests follow one defined process with a recorded history. | P-04 | OBJ-03 |
| BEN-04 | **Clear ownership and deadlines.** Each approved innovation has an assignee and a target completion date. | P-02, P-03, P-04 | OBJ-04, OBJ-05 |
| BEN-05 | **Better follow-up with less manual effort.** Reminders are sent automatically through three channels, even when the employee is not logged in. *(The reduction of manual effort is derived from the automation requirement; it is not stated in the PDF.)* | P-02, P-03 | OBJ-07 |
| BEN-06 | **Earlier detection of delays.** Deadline monitoring identifies delayed and overdue innovations. | P-03 | OBJ-06, OBJ-08 |
| BEN-07 | **Management attention where needed.** Overdue work is escalated to the responsible manager. | P-02, P-03 | OBJ-09 |
| BEN-08 | **Management visibility.** Dashboards and reports show totals, completion, pending, and overdue innovations, and tower-wise and employee-wise performance. | P-05 | OBJ-10 |
| BEN-09 | **Traceability and accountability.** Notification history, approval history, escalation records, and audit logs show what happened and when. | P-04 | OBJ-03, OBJ-09 |
| BEN-10 | **Controlled access.** Role-based access gives each user only the functions needed for their role. | — | — (BR-030) |

---

## 9. Expected Outcomes

### 9.1 Business Outcomes

These outcomes describe the state the organisation expects after the system is in use. They follow from the PDF objectives and workflow.

| ID | Expected Outcome | Linked Objectives |
|---|---|---|
| OUT-01 | Employees can submit innovation ideas, and every submission is recorded with a unique Innovation ID. | OBJ-01 |
| OUT-02 | Every innovation is linked to a tower and reviewed by the Tower Lead of that tower. | OBJ-02, OBJ-03 |
| OUT-03 | Every approved innovation has an assignee and a target completion date. | OBJ-04, OBJ-05 |
| OUT-04 | Progress and status of every innovation can be seen at any time. | OBJ-06 |
| OUT-05 | Reminders are sent automatically on the configured schedule and stop when the innovation is completed. | OBJ-07 |
| OUT-06 | Delayed and overdue innovations are identified, and overdue work is escalated to the responsible manager. | OBJ-08, OBJ-09 |
| OUT-07 | Completed innovations are verified by a manager before they are closed. | PDF §4 Step 10 |
| OUT-08 | Management has dashboards and reports on innovation performance. | OBJ-10 |
| OUT-09 | A history of approvals, notifications, escalations, and system activity is available for review. | BR-010, BR-025, BR-031, BR-032 |

### 9.2 Project Deliverable Outcomes (Phase 1)

*Source: PDF §19*

| Task | Expected Deliverable |
|---|---|
| Understand the business scenario | Project Overview |
| Analyse business requirements | `business_requirements.md` |
| Identify functional requirements | `functional_requirements.md` |
| Identify non-functional requirements | `non_functional_requirements.md` |
| Identify user roles | `user_roles_and_permissions.md` |
| Design system architecture | Architecture Diagram |
| Design database structure | `database_design.md` |
| Create ER Diagram | `er_diagram.mmd` |
| Design innovation workflow | `activity_diagram.mmd` |
| Design notification workflow | `sequence_diagram.mmd` |
| Identify technology stack | `technology_stack.md` |
| Organise documentation | Git Repository |

### 9.3 Measuring the Outcomes

The PDF does not define success measures such as target on-time completion rate, response time to reminders, or review turnaround time. Measures must be agreed before the outcomes in 9.1 can be evaluated. See PD-02 and PD-14.

---

## 10. Assumptions and Constraints

### 10.1 Assumptions

These assumptions are **not confirmed**. Please confirm, correct, or remove each one.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-01 | The system is an internal application used only by employees of one IT organisation. | The PDF describes "a large IT organization" and does not mention external users. | PD-04 |
| A-02 | The seven towers in PDF §1.1 are the initial towers. | They are the only towers listed. | PD-10 |
| A-03 | Every employee belongs to one tower. | Needed for tower-based review. The PDF does not say whether an employee can belong to more than one tower. | PD-10 |
| A-04 | The "responsible manager" for escalation is a role already defined in the PDF (Tower Lead, Innovation Manager, or Project Manager). | The PDF does not name the exact role. | PD-06 |
| A-05 | The 15-day reminder schedule is an example, and real schedules will be configured by an administrator. | PDF §5.2 states this directly. | — |
| A-06 | Employees have valid WhatsApp numbers, phone numbers, and email addresses available to the system. | Required for the three channels. | PD-16 |
| A-07 | The sample date format (DD-MM-YYYY) shows the preferred display format. | Only one sample is given. | PD-05 |
| A-08 | The assigned employee is the main notification recipient, and managers are secondary recipients. | The PDF's sample schedule names "Employee" and "Manager". | PD-12 |

### 10.2 Constraints

| ID | Constraint | Source |
|---|---|---|
| C-01 | Application coding must not start before the Phase 1 documentation is completed and reviewed. No source code is generated in Stage 1. | PDF §20; project instructions |
| C-02 | The backend technology is confirmed as ASP.NET Core Web API using C#. | User-confirmed technology decision |
| C-03 | Documentation must be in Markdown, and diagrams in Mermaid. | PDF header; §14; §15 |
| C-04 | Documents are reviewed and approved one at a time. AI-generated content must not be accepted without review. | PDF §6.2; §21 Rule 3; project instructions |
| C-05 | Confidential company information, employee records, credentials, API keys, and sensitive business documents must not be uploaded to external AI tools without explicit organisational authorisation. | PDF §21 Rule 8 |

> **Technology decision:** The PDF §17 lists recommended technologies. The confirmed project stack is React JS, Bootstrap, ASP.NET Core Web API, C#, Microsoft SQL Server, Entity Framework Core, JWT and REST API. This user-confirmed selection takes priority over the PDF recommendation where they differ. See `technology_stack.md`.

### 10.3 External Dependencies

*Source: PDF §5.1, §8.2 (Layer 4 – External Integration Layer)*

| Dependency | Business Use | Status |
|---|---|---|
| WhatsApp Business API | Automated WhatsApp reminders | Provider and account to be confirmed (PD-15) |
| Email Service | Email notifications | Service to be confirmed (PD-15) |
| Telephony / Voice API | Automated phone call notifications | Provider to be confirmed (PD-15) |

Employee contact details (WhatsApp number, phone number, email address) are needed for these channels. The PDF does not say where this information comes from (PD-16).

---

## 11. Pending Decisions and Open Questions

Each item must be answered before the related requirement or design is finalised.

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-01 | How is innovation tracking done today (spreadsheets, email, another tool)? Is any existing data to be migrated? | Defines the current process and whether data migration is in scope. | BRD approval | Open |
| PD-02 | What measurable success targets apply (for example, on-time completion rate)? | Allows objectives, benefits, and outcomes to be measured. | BRD approval | Open |
| PD-03 | Removed: backend selection is confirmed as ASP.NET Core Web API using C#. | User-confirmed technology decision | `technology_stack.md` | **Closed** |
| PD-04 | Are single sign-on, mobile app, multi-language notifications, rewards or recognition, and in-application AI features in scope? | Affects scope and effort. | BRD approval | Open |
| PD-05 | What is the final list of innovation fields, required fields, allowed values for Priority and Status, ID format, and date format? | Needed for functional requirements and database design. | `functional_requirements.md` | Open |
| PD-06 | Who exactly is the "responsible manager" for escalation, who performs the "final review", and which role assigns the innovation (Step 4) and sets the target completion date (Step 5)? | The PDF uses several manager roles without a clear mapping, and does not name the actor for Steps 4 and 5. | `user_roles_and_permissions.md`, `business_rules.md` | Open |
| PD-07 | What happens after a rejection? Can the employee resubmit? | The PDF does not describe this. | `business_rules.md` | Open |
| PD-08 | What happens if the manager is not satisfied during final review? | The PDF does not describe this. | `business_rules.md` | Open |
| PD-09 | Are attachments required? What file types, size limits, and retention rules apply? | The PDF lists an Attachments table but gives no rules. | `functional_requirements.md` | Open |
| PD-10 | Can administrators add or change towers? Can an employee belong to more than one tower? | Affects tower management and approval routing. | `functional_requirements.md` | Open |
| PD-11 | How are deadline extensions requested, who approves them, and how many are allowed? | PDF §5.3 mentions extensions but gives no process. | `business_rules.md` | Open |
| PD-12 | What action does the system take for each pre-send check in PDF §5.3 (skip, delay, cancel, or send)? Who receives each notification type? | Needed to define reminder behaviour correctly. | `business_rules.md` | Open |
| PD-13 | What are the retry rules for failed notifications? What happens if all channels fail? | PDF §5.4 requires retry but gives no rules. | `business_rules.md` | Open |
| PD-14 | How is "performance" measured for towers and employees? How often are reports needed, and must they be exportable? | Needed for report design. | `functional_requirements.md` | Open |
| PD-15 | Which providers will be used for WhatsApp, Email, and phone calls? Are accounts or approvals available? | Affects feasibility, cost, and notification design. | Architecture stage | Open |
| PD-16 | Where do employee contact details come from? Do employees consent to WhatsApp messages and automated calls? What are the allowed contact hours and time zone? | Affects privacy, compliance, and notification timing. | `non_functional_requirements.md`, `business_rules.md` | Open |
| PD-17 | How should reminders work for team assignments? Who is accountable? | PDF §4 allows assignment to "an employee or team". | `business_rules.md` | Open |
| PD-18 | What are the expected number of users, innovations per year, and notifications per day? | Needed for performance and scalability requirements. | `non_functional_requirements.md` | Open |
| PD-19 | What is the data retention period, and what are the organisation's security and compliance rules? | Needed for security, privacy, and audit requirements. | `non_functional_requirements.md` | Open |

---

## Appendix A: Business Requirements Catalogue

The word **must** is used only where the PDF states a firm need. Where the PDF does not give enough detail, the item is marked as pending.

### A.1 Innovation Submission

| ID | Requirement | Source |
|---|---|---|
| BR-001 | The system must allow employees to submit innovation ideas after logging in. | PDF §4 Step 1; §7.2 |
| BR-002 | The system must give each innovation a unique Innovation ID (for example, INV-1001). | PDF §2 |
| BR-003 | The system must record, for each innovation, at least the fields in the example record (title, tower, submitted by, assigned to, submission date, target completion date, priority, status, progress). The final field list is pending. | PDF §2; PD-05 |
| BR-004 | The system should allow supporting documents to be attached to an innovation. | PDF §9.1 (Attachments). Implied by the table name only; PD-09 |

### A.2 Tower-Based Innovation Management

| ID | Requirement | Source |
|---|---|---|
| BR-005 | The system must organise innovations by IT tower. | PDF §1.2; §7.2 |
| BR-006 | The system must support the towers listed in PDF §1.1. The final tower list, and whether administrators can add or change towers, are pending. | PDF §1.1; §12; PD-10 |
| BR-007 | The system must show each Tower Lead the submissions of their own tower. | PDF §3.2 |

### A.3 Review and Approval

| ID | Requirement | Source |
|---|---|---|
| BR-008 | The Tower Lead of the respective tower must be able to review submitted innovations. | PDF §4 Step 2 |
| BR-009 | The Tower Lead must be able to approve, reject, or request modifications for a submission. | PDF §4 Step 3 |
| BR-010 | The system must maintain a history of approval decisions. | PDF §9.1 (Approval_History) |
| BR-011 | The system must allow managers to approve or reject submissions. | PDF §7.2 |

### A.4 Assignment

| ID | Requirement | Source |
|---|---|---|
| BR-012 | An approved innovation must be assignable to an employee or a team. | PDF §4 Step 4; §7.2 |
| BR-013 | The system must handle a change of assignment made by a manager. | PDF §5.3 |

### A.5 Target Completion Date and Deadline Monitoring

| ID | Requirement | Source |
|---|---|---|
| BR-014 | A target completion date must be configured for each assigned innovation. | PDF §4 Step 5 |
| BR-015 | The system must track target completion dates. | PDF §7.2 |
| BR-016 | The system must monitor pending activities against their deadlines. | PDF §4 Step 7 |
| BR-017 | The system must handle deadline extensions and pending extension requests. The process is pending. | PDF §5.3; PD-11 |

### A.5.1 Progress Tracking

| ID | Requirement | Source |
|---|---|---|
| BR-018 | The assigned employee must be able to update the progress of an innovation regularly. | PDF §4 Step 6 |
| BR-019 | The system must keep a record of progress updates. | PDF §9.1 (Innovation_Updates) |
| BR-020 | The system must show the status and progress percentage of each innovation. | PDF §2 |

### A.6 Completion and Final Review

| ID | Requirement | Source |
|---|---|---|
| BR-021 | The assigned employee must be able to submit the completed innovation for review. | PDF §4 Step 9 |
| BR-022 | The manager must be able to verify the implementation and mark the innovation as completed. | PDF §4 Step 10 |
| BR-023 | When an innovation is completed, all pending reminders must stop automatically. | PDF §5.3 |

### A.7 Escalation

| ID | Requirement | Source |
|---|---|---|
| BR-024 | If the assigned activity is not completed within the defined timeline, the system must escalate the issue to the responsible manager. | PDF §4 Step 8 |
| BR-025 | The system must keep a record of escalations. | PDF §9.1 (Escalation_Logs) |
| BR-026 | Administrators must be able to configure escalation rules. | PDF §5.2 |

### A.8 Dashboards and Reports

| ID | Requirement | Source |
|---|---|---|
| BR-027 | Management must be able to view innovation statistics, completion rates, pending activities, and performance reports. | PDF §4 Step 11 |
| BR-028 | The system must generate overdue reports. | PDF §7.2 |
| BR-029 | The system must provide a management dashboard with the measures in Appendix B. | PDF §12 |

### A.9 Access Control, History, and Audit

| ID | Requirement | Source |
|---|---|---|
| BR-030 | Each user must have access only to the functions permitted by their assigned role. | PDF §3.2 |
| BR-031 | The system must maintain notification history. | PDF §7.2; §18 |
| BR-032 | The system must maintain audit logs of system activity. | PDF §9.1; §18 |

### A.10 Automated Follow-up and Notifications

| ID | Requirement | Source |
|---|---|---|
| BR-033 | The system must support three communication channels: WhatsApp, Email, and Automated Phone Calls. | PDF §5.1 |
| BR-034 | The system must automatically communicate with employees about their assigned innovations. | PDF §5 |
| BR-035 | The notification process must run in the background and must not require the employee to stay logged in. | PDF §5.4 |
| BR-036 | The sample reminder schedule is an example only. The administrator must be able to configure reminder intervals and escalation rules. | PDF §5.2 |
| BR-037 | The system must send notifications according to the configured reminder rules. | PDF §5.2 |
| BR-038 | Before sending every notification, the system must verify: (a) is the innovation already completed; (b) has the employee updated the progress; (c) has the deadline been extended; (d) is an extension request pending; (e) has the manager changed the assignment; (f) has the notification already been sent. | PDF §5.3; PD-12 |
| BR-039 | If the innovation is completed, all pending reminders must stop automatically. | PDF §5.3 |
| BR-040 | The system must keep a log of each notification sent. | PDF §5.4; §7.2 |
| BR-041 | The system must have a retry mechanism for failed notifications. The retry rules are pending. | PDF §5.4; PD-13 |

---

## Appendix B: Reporting and Dashboard Needs

| Measure / Report | Source |
|---|---|
| Total Innovations | PDF §12 |
| Approved Innovations | PDF §12 |
| Completed Innovations | PDF §12 |
| Pending Innovations | PDF §12 |
| Overdue Innovations | PDF §12 |
| Tower-Wise Performance | PDF §12 |
| Employee-Wise Performance | PDF §12 |
| Innovation statistics | PDF §4 Step 11 |
| Completion rates | PDF §4 Step 11 |
| Pending activities | PDF §4 Step 11 |
| Performance reports | PDF §4 Step 11 |
| Overdue reports | PDF §7.2 |
| Notification history | PDF §7.2 |

> The PDF does not define how "performance" is measured, how often reports are produced, or whether reports must be exported (PD-14).

---

## Appendix C: Business Data Overview

This is **not** the database design. The PDF proposes these information areas (PDF §9.1). The final design is prepared in Stage 3.

| Information Area | Business Purpose |
|---|---|
| Employees | Employee information |
| Towers | Tower information |
| Roles | User roles |
| Innovations | Innovation submissions |
| Innovation Assignments | Assignment details |
| Innovation Updates | Progress updates |
| Approval History | Approval records |
| Reminder Rules | Reminder configurations |
| Notification Logs | Notification history |
| Escalation Logs | Escalation records |
| Attachments | Supporting documents |
| Audit Logs | System activity history |

---

## Appendix D: Traceability to the Project PDF

| PDF Section | Content | Used in BRD Section |
|---|---|---|
| §1.1 Project Background | Context, towers, challenges | 1, 2, 3 |
| §1.2 Project Objective | Ten objectives | 4, 8, 9 |
| §2 Business Scenario | Example ideas and record | 2 |
| §3 User Roles and RBAC | Roles and access | 5.4, 7 |
| §4 Business Workflow | 11 workflow steps | 5.2, Appendix A |
| §5 Automated Follow-up Engine | Channels, schedule, checks, concepts | 5.3, Appendix A.10 |
| §7.2 Functional Requirements (examples) | System capabilities | 6, Appendix A |
| §8.2 Proposed System Architecture | External integrations | 10.3 |
| §9.1 Proposed Database Tables | Business data areas | Appendix C |
| §12 Proposed Screens | Management dashboard measures | Appendix B |
| §17 Recommended Technology Stack | PDF recommendations are superseded where they differ from the user-confirmed stack in `technology_stack.md`. | Technology Stack section |
| §18 Master AI Prompt | Notification history, audit logs | 6, Appendix A.9 |
| §19 Practical Assignment | Phase 1 deliverables | 9.2 |
| §20 Roadmap and development rule | No coding before Phase 1 review | 1.3, 10.2 |
| §21 AI Development Guidelines | Validation and data protection | 10.2 |

### Observations on the PDF

1. The required Stage 1 files are listed in §7.4, §16 (folder structure), and §19 (assignment), and the lists are not identical. Confirm the final document list with the instructor.
2. PDF §11.1 gives preliminary API endpoints and §17 gives a technology stack. These belong to later stages and are not used as requirements here.

---

## Appendix E: Glossary

| Term | Meaning |
|---|---|
| Innovation | An idea submitted by an employee to improve a process, introduce automation, reduce cost, or provide an innovative solution. |
| Tower | A technology department or domain in the organisation (for example, QA or DevOps). |
| Tower Lead | The role that reviews and approves innovations within a tower. |
| Innovation Manager | The role that monitors innovation activities across all towers. |
| Project Manager | The role that monitors assigned innovations and deadlines. |
| Target Completion Date | The date by which the assigned innovation must be completed. |
| Overdue | An innovation that is not completed by its target completion date. |
| Escalation | Notifying a responsible manager that an assigned activity is overdue. |
| Reminder Rule | A configuration that defines when, how, and to whom a reminder is sent. |
| Notification Log | A record of each notification sent by the system. |
| Audit Log | A record of system activity for review. |
| RBAC | Role-Based Access Control: access is based on the user's role. |
| BRD | Business Requirements Document. |

---

## Appendix F: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] All requirements match the project PDF.
- [ ] No requirement has been invented without a source or a clear marker.
- [ ] Each assumption (A-01 to A-08) is confirmed, changed, or removed.
- [ ] Each pending decision (PD-01 to PD-19) has an owner and a plan.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md` (this document) | Stage 1 | Draft v0.3 for review |
| `functional_requirements.md` | Stage 1 | Not started |
| `non_functional_requirements.md` | Stage 1 | Not started |
| `user_roles_and_permissions.md` | Stage 1 | Not started |
| `business_rules.md` | Stage 1 | Not started |

Only one document is prepared at a time. The next document will be prepared only after this BRD is reviewed and approved.
