# System Architecture

**Project:** AI Innovation Tracking & Automated Follow-up Management System
**Document:** `system_architecture.md`
**Location in repository:** `docs/02_Architecture/system_architecture.md`
**Stage:** Stage 2 – Software Architecture Design
**Version:** 0.1 (Draft for Review)
**Status:** Pending review and approval
**Primary reference:** Project PDF – "AI ALIA – Enterprise AI Software Engineering Project" (§5, §8, §9, §11, §12, §13, §17, §21)
**Parent documents:** `business_requirements.md` (v0.3), `functional_requirements.md` (v0.1), `non_functional_requirements.md` (v0.1), `user_roles_and_permissions.md` (v0.1), `business_rules.md` (v0.1)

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
- [1. System Overview](#1-system-overview)
- [2. Overall Architecture](#2-overall-architecture)
- [3. Main System Components](#3-main-system-components)
- [4. Frontend Architecture](#4-frontend-architecture)
- [5. Backend Architecture](#5-backend-architecture)
- [6. Database Layer](#6-database-layer)
- [7. Authentication and Authorization](#7-authentication-and-authorization)
- [8. Notification Services (WhatsApp, Email, Phone)](#8-notification-services-whatsapp-email-phone)
- [9. AI Integration](#9-ai-integration)
- [10. Background Processing](#10-background-processing)
- [11. External System Integrations](#11-external-system-integrations)
- [12. Data Flow Between Components](#12-data-flow-between-components)
- [13. Security Considerations](#13-security-considerations)
- [14. Mermaid System Architecture Diagrams](#14-mermaid-system-architecture-diagrams)
- [15. Assumptions](#15-assumptions)
- [16. Pending Decisions and Open Questions](#16-pending-decisions-and-open-questions)
- [Appendix A: Technology Proposals in the PDF (Not Decided)](#appendix-a-technology-proposals-in-the-pdf-not-decided)
- [Appendix B: Traceability from Functional Modules to Components](#appendix-b-traceability-from-functional-modules-to-components)
- [Appendix C: Traceability from Non-Functional Requirements to Architecture Mechanisms](#appendix-c-traceability-from-non-functional-requirements-to-architecture-mechanisms)
- [Appendix D: Review and Approval](#appendix-d-review-and-approval)

---

## About This Document

### Purpose

This document describes the **overall structure** of the system: the layers, the main components, what each component is for, and how the components work together. It is the first document of Stage 2 and the base for `high_level_design.md`, `low_level_design.md`, `technology_stack.md`, the database design, the API specification, and the deployment documents.

### Technology Position

The selected technology stack is **CONFIRMED**: React JS, Bootstrap, ASP.NET Core Web API, C#, Microsoft SQL Server, Entity Framework Core, JWT and REST API. This architecture uses a simple layered modular design. It does not require microservices.

The PDF's original technology list is treated as a recommendation where it differs from the user's confirmed stack. The background worker/scheduler implementation and any separate queue product remain **PENDING**; see `technology_stack.md`.

This document contains **no application source code**.

### What This Document Does Not Cover

| Item | Covered In |
|---|---|
| Detailed component and class design | `high_level_design.md`, `low_level_design.md` |
| Table and column design | `database_design.md`, `database_schema.sql` |
| Endpoint and message formats | `api_specification.md` |
| Screen layouts | `screen_design.md` |
| Technology selection and justification | `technology_stack.md` |
| Deployment topology and hosting | `deployment_architecture.md` |

### Status Markers

| Marker | Meaning |
|---|---|
| **Stated** | The element comes from the project PDF or from an approved requirement document. |
| **Proposed** | The element is an architecture proposal. It is an **assumption (A-xx)** listed in [Section 15](#15-assumptions) and needs approval. |
| **Pending** | A decision is needed (PD-xx, [Section 16](#16-pending-decisions-and-open-questions)). The architecture only reserves a place for it. |

### Identifiers

| Identifier | Meaning |
|---|---|
| UI-xx, APP-xx, NE-xx, BG-xx, DAT-xx, INF-xx, EXT-xx | Component IDs used in this document (see [Section 3](#3-main-system-components)) |
| DF-xx | Data flow IDs (see [Section 12](#12-data-flow-between-components)) |
| BR, FR, NFR, PRM, RULE | Requirement, permission, and rule IDs from the earlier documents |
| A-01 to A-64, PD-01 to PD-56 | Existing assumptions and pending decisions |
| A-65 onward, PD-57 onward | New in this document |

---

## 1. System Overview

### 1.1 Purpose of the System

*Source: PDF §1.1, §1.2*

The system is a **centralised platform** for a large IT organisation with several technology towers. Employees submit innovation ideas. Tower Leads review and approve them. Approved innovations are assigned, given a target completion date, monitored, and completed. The system sends **automated follow-up notifications** through WhatsApp, Email, and phone calls, and escalates overdue work to the responsible manager. Management sees dashboards and reports.

### 1.2 Business Capabilities the Architecture Must Support

| Capability | Source | Functional Module |
|---|---|---|
| Employee innovation submission | BR-001 to BR-005 | FR-SUB |
| Tower-based innovation management | BR-005 to BR-007 | FR-TWR |
| Review and approval workflow | BR-008 to BR-011 | FR-APR |
| Innovation assignment | BR-012, BR-013 | FR-ASN |
| Target completion dates and deadline monitoring | BR-014 to BR-017 | FR-DLN |
| Progress tracking and completion | BR-018 to BR-023 | FR-PRG |
| Automated WhatsApp, Email, and phone call notifications | BR-033 to BR-041 | FR-NTF |
| Overdue escalation | BR-024 to BR-026 | FR-ESC |
| Management dashboard | BR-027, BR-029 | FR-DSH |
| Reports and notification history | BR-027, BR-028, BR-031 | FR-RPT |
| Role-based access and administration | BR-030 | FR-AUTH |
| Audit logging | BR-032 | FR-AUD |

### 1.3 Architectural Drivers

These requirements shape the architecture most. The right column shows the consequence for the design.

| Driver | Source | Consequence for the Architecture |
|---|---|---|
| Notifications must run in the background and must not need a logged-in user | BR-035; PDF §5.4; NFR-AVL-003 | Background processing runs as a separate process from the user-facing application. The notification schedule is stored in the database. |
| Three channels that depend on outside providers | BR-033; NFR-MNT-002; NFR-REL-005 | One adapter per channel. A failure in one channel does not stop the others. A provider can be replaced without changing business logic. |
| Role-based and tower-scoped access | BR-030; PDF §3.2; NFR-SEC-002 | Authorisation is enforced on the server for every request, with data scope filters (own tower, own, assigned). |
| No lost and no duplicate notifications | NFR-REL-002, NFR-REL-003; RULE-REM-05 | Persisted schedule, unique key for each planned notification, reliable event publishing, complete notification log. |
| Reminder and escalation rules must be configurable | BR-036; NFR-SCL-005; RULE-REM-03 | Rules are stored as data and read at run time. They are not written into the code. |
| Complete history and audit | BR-010, BR-025, BR-031, BR-032; NFR-AUD-001 to 008 | A dedicated Audit Service and append-only history records. |
| Privacy of employee data | NFR-PRV-001 to 011; PD-16; PD-37 | Minimum data in messages, masking, consent check point in the notification flow. |
| Background processing implementation not selected | TS-P01, TS-P02 | Keep a durable schedule and worker boundary; select the .NET-compatible implementation after assessment. |
| Growth to a larger organisation | NFR-SCL-001 to 003 (A-20, proposed) | A user-facing tier that can be copied, and background workers that can be increased. |
| Many business decisions still open | PD-06, PD-12, PD-13, PD-25, PD-27, PD-29 and others | Configurable **policy points** instead of fixed behaviour (see Section 5.6). |

### 1.4 Actors

*Source: PDF §3.1; `user_roles_and_permissions.md`*

| Actor | Interaction with the System |
|---|---|
| Employee | Submits ideas, updates progress, receives reminders (Employee Portal) |
| Tower Lead | Reviews, approves, and assigns innovations of the tower (Tower Lead Portal) |
| Super Admin | Manages users, towers, reminder and escalation rules, and settings (Admin Portal) |
| Management | Views dashboards and reports (Management Dashboard) |
| Innovation Manager | Monitors all innovations. Screens are not defined in the PDF (PD-41). |
| Project Manager | Monitors assigned innovations and deadlines. Screens are not defined in the PDF (PD-41). |
| System (Automated Follow-up Engine) | Acts in the background. It is not a user role. |
| External services | WhatsApp, Email, and Telephony/Voice providers; optional AI provider |

### 1.5 Constraints

| ID | Constraint | Source |
|---|---|---|
| C-01 | No application source code is created before Phase 1 and the architecture documents are reviewed. | PDF §20; BRD C-01 |
| C-02 | The backend technology is confirmed as ASP.NET Core Web API using C#. | BRD C-02 |
| C-03 | Documents are in Markdown and diagrams in Mermaid. | PDF §14, §15 |
| C-05 | Confidential company information, employee records, credentials, API keys, and sensitive documents must not be shared with external AI tools without authorisation. | PDF §21 Rule 8 |

---

## 2. Overall Architecture

### 2.1 Architectural Style

The PDF describes the architecture in four layers: Presentation, Application, Data, and External Integration (§8.2). It names the concepts of client-server, three-tier, API, service-based, and background processing architecture (§8.1). The style proposed here follows the PDF.

| Decision | Description | Status |
|---|---|---|
| Four-layer structure | Presentation, Application, Data, and External Integration layers, as in PDF §8.2. A background processing area sits in the application layer. | Stated (layers); see A-65 |
| Modular, service-based application | The business logic is split into services with clear responsibilities. The services are deployed together as **one backend application** (a modular application), not as many separate network services. | **Proposed** (A-66, PD-57) |
| Separate background process | The notification engine and scheduled jobs run in **separate worker processes**, so that notifications continue when the user-facing application is stopped. | **Proposed** (A-72); required by NFR-AVL-003 |
| Browser-based client over REST | The frontend is a browser application that talks to the backend through REST and JSON. | **Proposed** (A-67); REST is named in PDF §11 |
| Relational database as system of record | All business data is held in a relational database. | **Proposed** (A-68); tables in PDF §9.1 |

**Why a modular application and not many separate services?** The PDF names service-based architecture, and the baseline volumes are modest (A-15, illustrative). A modular application keeps the same clear boundaries as separate services, but it is simpler to build, test, deploy, and run. The boundaries are kept strict so that a module could be moved into its own service later if the load requires it. This is a proposal for the instructor to confirm (PD-57).

### 2.2 Layer Model

| Layer | Content (from PDF §8.2 unless marked) | Responsibility | Components |
|---|---|---|---|
| **Layer 1 – Presentation** | Employee Portal, Tower Lead Portal, Admin Dashboard, Management Dashboard. Monitoring views for Innovation Manager and Project Manager are pending (PD-41). | Show information, collect input, and guide the user by role. No business decisions. | UI-01 to UI-06 |
| **Layer 2 – Application** | Authentication Service, Innovation Management Service, Approval Workflow Service, Assignment Management Service, Progress Tracking Service, Notification Engine, Reporting Service. Added by this document: API Layer, Access Control, Administration, Deadline Management, Audit, Workflow and Rules Module, Event Publisher, Provider Callback Endpoint, optional AI Integration Service. | Apply business rules, enforce access, run workflows, and produce notifications. | APP-01 to APP-15, NE-01 to NE-10, BG-01 to BG-03 |
| **Layer 3 – Data** | Employee, Tower, Innovation, Assignment, Progress, Notification Log, and Audit Log data | Store data safely and keep it consistent. | DAT-01 to DAT-03 |
| **Layer 4 – External Integration** | WhatsApp Business API, Email Service, Telephony/Voice API | Connect to outside services. Added: optional AI provider, identity provider, and employee data source (all pending). | EXT-01 to EXT-06 |
| **Cross-cutting** | Logging, monitoring, backup, configuration, security | Support all layers. | INF-01 to INF-03 |

### 2.3 Runtime View (Logical)

| Runtime Element | Purpose | Notes |
|---|---|---|
| User-facing application | Serves the portals and the REST API | Can be copied for more users (NFR-SCL-001, A-20). |
| Background workers | Dispatch notifications, detect overdue innovations, run scheduled jobs | Run as separate processes (NFR-AVL-003). Capacity can be increased (NFR-SCL-003). |
| Scheduler | Starts time-based work | Runs next to the workers. Only one scheduler action must handle a due item (see Section 10). |
| Task queue | Passes work from the scheduler and events to the workers | Technology pending (PD-60). |
| Relational database | System of record | Backup and recovery (NFR-AVL-004, NFR-AVL-005). |
| Attachment storage | Stores uploaded files | Location pending (PD-61). |
| Configuration and secrets store | Holds environment settings and credentials | Secrets never in source code (NFR-SEC-009). |
| Monitoring | Watches the application, workers, and provider connections | Alert owner pending (PD-40). |

Logical environments are development, test, and production (A-78). Hosting and topology are pending (PD-36).

### 2.4 Key Architecture Decisions

| ID | Decision | Status | Reference |
|---|---|---|---|
| AD-01 | Four-layer architecture following PDF §8.2 | Proposed | A-65 |
| AD-02 | One modular backend application with strict module boundaries | Proposed | A-66, PD-57 |
| AD-03 | Browser client communicating over REST and JSON | Proposed | A-67 |
| AD-04 | Relational database as the only system of record; accessed only by the backend | Proposed | A-68 |
| AD-05 | Attachment files stored outside the database; metadata in the Attachments table | Proposed | A-69, PD-61 |
| AD-06 | Notification schedule stored in the database as planned notifications | Proposed | A-70 |
| AD-07 | Domain events published reliably after the database commit | Proposed | A-71 |
| AD-08 | Background workers run as separate processes | Proposed | A-72 |
| AD-09 | Each channel behind its own adapter | Proposed | A-73 |
| AD-10 | Provider delivery status is received through a callback endpoint where supported | Proposed | A-74, PD-62 |
| AD-11 | AI integration is optional, isolated, and not part of the baseline | Proposed | A-75, PD-58 |
| AD-12 | Roles are a fixed set; the permission matrix is reference data, not hard-coded in screens | Proposed | A-76 |
| AD-13 | Users are authenticated by the system itself; an identity provider could replace only the credential check | Proposed | A-77, PD-20, PD-64 |
| AD-14 | Open business rules are implemented as configurable policy points, not fixed behaviour | Proposed | A-79 |

### 2.5 Design Principles

1. **Separation of concerns.** Screens show data. Services apply rules. The database stores data.
2. **Server-side enforcement.** Every access and business rule is checked on the server, not only in the screen (NFR-SEC-002).
3. **Configuration over code.** Reminder rules, escalation rules, and settings are data (NFR-SCL-005).
4. **Reliable by design.** Every due notification ends with one recorded result: sent, failed, skipped, or cancelled (NFR-REL-002).
5. **Idempotent work.** Running the same job twice must not send a notification twice (NFR-REL-003).
6. **Replaceable edges.** Providers, the identity source, and the AI service sit behind adapters (NFR-MNT-002).
7. **Least privilege.** Users, services, and provider credentials get only the access they need (NFR-SEC-003).
8. **Safe handling of open decisions.** A rule that is PENDING is not guessed. The design keeps a policy point for it.

---

## 3. Main System Components

Each component has an ID, a purpose, and its main responsibilities. **Status** shows whether the component is **Stated** in the PDF or approved documents, **Proposed** in this document, or **Pending**.

### 3.1 Presentation Layer

| ID | Component | Purpose | Main Responsibilities | Requirements | Status |
|---|---|---|---|---|---|
| UI-01 | Employee Portal | Lets employees work with their own innovations. | Login, Employee Dashboard, Submit Innovation, My Innovations, Update Progress, Notification History (PDF §12). Show reminders history. | FR-SUB, FR-PRG, FR-RPT-008, FR-DSH-010 | Stated |
| UI-02 | Tower Lead Portal | Lets Tower Leads review and manage the tower. | Tower Dashboard, Pending Approvals, Innovation Review, Assign Innovation, Team Progress (PDF §12). | FR-APR, FR-ASN, FR-TWR-006, FR-PRG-010 | Stated |
| UI-03 | Admin Portal (Admin Dashboard) | Lets Super Admins configure the system. | User Management, Tower Management, Reminder Configuration, Notification Configuration, System Settings (PDF §12). | FR-AUTH-009, FR-TWR-002, FR-NTF-007, FR-ESC-004, FR-AUD-004 | Stated |
| UI-04 | Management Dashboard | Shows overall performance to Management. | Total, Approved, Completed, Pending, Overdue Innovations, Tower-Wise and Employee-Wise Performance, and reports (PDF §12). | FR-DSH, FR-RPT | Stated |
| UI-05 | Monitoring Views | Lets Innovation Managers and Project Managers monitor innovations and deadlines. | Views for all towers (Innovation Manager) and assigned innovations (Project Manager). | FR-PRG-011, FR-AUTH-006 | **Pending** (PD-41) |
| UI-06 | Shared UI Shell | Gives all portals the same login, navigation, and error handling. | Login screen, role-based menu, session handling, common messages, and the common API client. | FR-AUTH-001 to 003 | Proposed |

### 3.2 Application Layer – Business Services

| ID | Component | Purpose | Main Responsibilities | Requirements | Status |
|---|---|---|---|---|---|
| APP-01 | API Layer | Single entry point for all client requests. | Receive REST requests, check the user's identity, call the Access Control component, validate input, call the right service, and return results and errors. No business rules. | FR-AUTH-003; PDF §11 | Proposed |
| APP-02 | Authentication Service | Confirms who the user is. | Login and logout, credential check, account lock after failed attempts, session or token issue and expiry, user identity for each request. | FR-AUTH-001, FR-AUTH-010 | Stated (service in PDF §8.2) |
| APP-03 | Access Control Component | Decides what a user may do. | Role-based access, permission check (PRM matrix), data scope (own tower, own, assigned), deny by default. | FR-AUTH-002 to 008; PRM-xxx | Proposed |
| APP-04 | Administration Service | Maintains reference data and configuration. | Users and roles, employee-tower links, Tower Leads, towers, system settings. | FR-AUTH-009, FR-TWR-001 to 005, FR-AUD-004 | Proposed |
| APP-05 | Innovation Management Service | Owns the innovation record. | Submission, validation, Innovation ID, tower link, attachments metadata, resubmission after modification, record views, status. | FR-SUB-001 to 011 | Stated |
| APP-06 | Approval Workflow Service | Runs the review of a submission. | Pending approvals, review, approve, reject, request modification, decision comment (pending), approval history. | FR-APR-001 to 010 | Stated |
| APP-07 | Assignment Management Service | Assigns innovations. | Assign approved innovations to an employee or team, change assignment, assignment history. | FR-ASN-001 to 008 | Stated |
| APP-08 | Deadline Management Service | Owns target dates and extensions. | Set and validate target dates, extension requests and decisions, overdue detection, date history. | FR-DLN-001 to 008 | Proposed (function Stated) |
| APP-09 | Progress Tracking Service | Owns progress and completion. | Progress updates and history, submit for review, final review and Completed, last update date. | FR-PRG-001 to 011 | Stated |
| APP-10 | Reporting Service | Produces dashboards, reports, and history views. | Dashboard measures, statistics, completion rates, overdue report, notification history view, export (pending). Read-only access to data. | FR-DSH, FR-RPT | Stated |
| APP-11 | Audit Service | Keeps a trusted record of system activity. | Write audit entries, protect them from change, search and view them. | FR-AUD-001 to 003 | Proposed (data Stated) |
| APP-12 | Workflow and Rules Module | Shared module that applies the business rules. | Allowed status changes, rule checks, policy points for pending rules. Used by all services. | `business_rules.md` | Proposed |
| APP-13 | Event Publisher | Informs other components of important changes. | Record domain events together with the data change, then pass them on to the Notification Engine and others. | NFR-REL-002; PDF §5.4 (event-based processing) | Proposed |
| APP-14 | Provider Callback Endpoint | Receives delivery status from providers. | Accept calls from WhatsApp, email, and voice providers, check they are genuine, and update the notification record. | FR-NTF-017, FR-NTF-018 | Proposed (PD-62) |
| APP-15 | AI Integration Service | Optional gateway to an AI provider. | Send minimal, approved data to the AI provider and return the result. Not part of the baseline. | PDF §17 (AI Integration) | **Pending** (PD-58) |

### 3.3 Application Layer – Notification Engine (Automated Follow-up Engine)

The Notification Engine is stated in PDF §8.2. Its internal parts are proposed here. See [Section 8](#8-notification-services-whatsapp-email-phone).

| ID | Component | Purpose | Main Responsibilities | Requirements | Status |
|---|---|---|---|---|---|
| NE-01 | Schedule Planner and Cancellation Handler | Creates and cancels planned notifications. | On assignment with a target date, create the planned notifications from the reminder rules. On deadline change, reassignment, or completion, update or cancel them. | FR-NTF-008, FR-NTF-015; RULE-CAN | Proposed |
| NE-02 | Reminder and Escalation Rule Manager | Holds the configurable rules. | Store and serve reminder rules and escalation rules set by the administrator. | FR-NTF-007, FR-NTF-009, FR-ESC-004 | Stated (rules in PDF §9.1) |
| NE-03 | Pre-Send Checker | Decides whether a due notification may go out. | Run the six checks of PDF §5.3 and apply the policy points. | FR-NTF-014 to 016; RULE-REM-04 | Stated (checks) |
| NE-04 | Recipient and Template Resolver | Finds who gets the message and what it says. | Resolve the recipient and channel contact, check consent and contact hours (pending), and fill the message template with minimum data. | FR-NTF-011 to 013 | Proposed; Pending (PD-16, PD-28) |
| NE-05 | WhatsApp Adapter | Sends WhatsApp messages. | Convert a notification into a request to the WhatsApp provider and return the result. | FR-NTF-004 | Proposed |
| NE-06 | Email Adapter | Sends emails. | Convert a notification into an email request and return the result. | FR-NTF-005 | Proposed |
| NE-07 | Voice Adapter | Places automated phone calls. | Convert a notification into a call request, and return the result (for example answered or not answered). | FR-NTF-006 | Proposed |
| NE-08 | Retry Manager | Repeats failed sends. | Apply the retry rules, record each attempt, and decide when a notification is failed. | FR-NTF-018; PDF §5.4 | Stated (retry); Pending (PD-13) |
| NE-09 | Escalation Manager | Escalates overdue innovations. | Detect that the timeline has passed, create the escalation notification for the responsible manager and employee, and record it. | FR-ESC-001 to 010 | Stated (function) |
| NE-10 | Notification Logger | Keeps the notification history. | Write a record for every attempt, outcome, skip, and cancellation, with the reason. | FR-NTF-017; PDF §5.4 | Stated (logs) |

### 3.4 Background Processing

| ID | Component | Purpose | Main Responsibilities | Requirements | Status |
|---|---|---|---|---|---|
| BG-01 | Scheduler | Starts time-based work. | Trigger the due-notification pickup, the overdue check, and other periodic jobs. | FR-DLN-004; PDF §5.4 | Stated (concept) |
| BG-02 | Task Queue | Carries work to the workers. | Hold jobs until a worker takes them, support retries and failed-job handling. | PDF §5.4 (task queues) | Stated (concept); Pending (PD-60) |
| BG-03 | Background Workers | Run the jobs. | Run dispatch, checks, escalation, and other jobs outside the user-facing application. | BR-035; NFR-AVL-003 | Stated (concept) |

### 3.5 Data Layer

| ID | Component | Purpose | Main Responsibilities | Requirements | Status |
|---|---|---|---|---|---|
| DAT-01 | Relational Database | System of record. | Store all business data, history, logs, and configuration (see Section 6). | PDF §9.1 | Stated (tables); technology Pending |
| DAT-02 | Attachment Storage | Stores uploaded files. | Hold the files of attachments, apart from the database. | FR-SUB-008 | Proposed; Pending (PD-61) |
| DAT-03 | Configuration and Secrets Store | Holds settings and credentials. | Provide environment settings, provider credentials, and keys to the application and workers. | NFR-SEC-009; PDF §13 | Stated (environment variables) |

### 3.6 Cross-Cutting Infrastructure

| ID | Component | Purpose | Main Responsibilities | Requirements | Status |
|---|---|---|---|---|---|
| INF-01 | Logging and Monitoring | Makes the system observable. | Collect application and worker logs, measure availability, queue size, and failures, and send alerts. | NFR-AVL-006, NFR-MNT-007; PDF §13 | Stated (concept); Pending (PD-40) |
| INF-02 | Backup and Recovery | Protects data against loss. | Take scheduled backups of the database, attachments, and configuration, and support restore tests. | NFR-AVL-004, NFR-AVL-005; PDF §13 | Stated (concept); targets Proposed |
| INF-03 | Deployment and Configuration Management | Makes releases repeatable. | Provide a repeatable deployment, environment configuration, and the scheduler and worker configuration. | NFR-MNT-003, NFR-MNT-008; PDF §13 | Stated (concept) |

### 3.7 External Integration Layer

| ID | Component | Purpose | Status |
|---|---|---|---|
| EXT-01 | WhatsApp Business API | Delivers WhatsApp messages | Stated (PDF §8.2); provider Pending (PD-15) |
| EXT-02 | Email Service | Delivers emails | Stated (PDF §8.2); service Pending (PD-15) |
| EXT-03 | Telephony / Voice API | Places automated calls | Stated (PDF §8.2); provider Pending (PD-15) |
| EXT-04 | AI Provider API | Optional AI features | Proposed in PDF §17; scope Pending (PD-58) |
| EXT-05 | Identity Provider | Optional company login (single sign-on) | Pending (PD-04, PD-20) |
| EXT-06 | Employee Data Source | Optional source of employee names, towers, and contact details | Pending (PD-16, PD-64) |

---

## 4. Frontend Architecture

### 4.1 Purpose and Responsibilities

The frontend is the layer that users see and use. Its responsibilities are to:

- Show each user the screens that belong to the user's role (PDF §12).
- Collect and check input before it is sent (for convenience only; the server checks again).
- Call the backend API and show results and errors clearly.
- Keep no business rules, secrets, or provider credentials.

### 4.2 Portals, Screens, and Their Backend Services

*Source: PDF §12; FRD; `user_roles_and_permissions.md`*

| Portal | Screen | Role | Backend Component | Functional Requirement |
|---|---|---|---|---|
| All | Login | All roles | APP-02 | FR-AUTH-001 |
| Employee Portal | Employee Dashboard | Employee | APP-05, APP-09, APP-10 | FR-DSH-010 |
| Employee Portal | Submit Innovation | Employee | APP-05 | FR-SUB-001 to 008 |
| Employee Portal | My Innovations | Employee | APP-05 | FR-SUB-009 |
| Employee Portal | Update Progress | Employee | APP-09 | FR-PRG-001 |
| Employee Portal | Notification History | Employee | APP-10 (reads NE-10 data) | FR-RPT-008 |
| Tower Lead Portal | Tower Dashboard | Tower Lead | APP-10 | FR-TWR-006 |
| Tower Lead Portal | Pending Approvals | Tower Lead | APP-06 | FR-APR-001 |
| Tower Lead Portal | Innovation Review | Tower Lead | APP-06 | FR-APR-002 to 009 |
| Tower Lead Portal | Assign Innovation | Tower Lead | APP-07 | FR-ASN-001 to 003 |
| Tower Lead Portal | Team Progress | Tower Lead | APP-09, APP-10 | FR-PRG-010 |
| Admin Portal | User Management | Super Admin | APP-04 | FR-AUTH-009 |
| Admin Portal | Tower Management | Super Admin | APP-04 | FR-TWR-002 |
| Admin Portal | Reminder Configuration | Super Admin | NE-02 | FR-NTF-007, FR-ESC-004 |
| Admin Portal | Notification Configuration | Super Admin | NE-02, NE-04 | FR-AUD-004 (content pending, PD-28) |
| Admin Portal | System Settings | Super Admin | APP-04 | FR-AUD-004 |
| Management Dashboard | Dashboard and reports | Management | APP-10 | FR-DSH-001 to 008, FR-RPT-001 to 005 |
| Monitoring Views | Not defined | Innovation Manager, Project Manager | APP-09, APP-10 | FR-PRG-011 (screens **pending**, PD-41) |

### 4.3 Logical Structure of the Frontend

| Part | Purpose |
|---|---|
| Application shell | Layout, navigation, session handling, and common error display (UI-06). |
| Route and access guard | Sends users without a session to Login and hides screens that the role does not use. This is a convenience. The server decides (NFR-SEC-002). |
| Feature modules | One group of screens per functional module: submission, approval, assignment, progress, administration, dashboards, notification history. |
| Shared components | Tables, forms, status labels, progress bars, charts, date pickers, and message boxes used by all modules. |
| API client | One place that calls the backend, adds the session token, handles timeouts, and turns errors into user messages. |
| State handling | Keeps the current user, role, and screen data. Data from the server is the source of truth. |
| Form validation | Checks required fields and formats so the user gets quick feedback. The server validates again. |

### 4.4 Interaction with the Backend

- The frontend uses REST and JSON (A-67). It never connects to the database or to external providers.
- Lists use paging and filtering to meet the response targets (NFR-PRF-001, A-16, proposed).
- Dashboards read current data (FR-DSH-009). How often they refresh and which filters exist are pending (PD-26).
- Errors from the backend are shown as clear messages without technical details (NFR-REL-008).

### 4.5 Role-Based User Interface

- After login, the frontend receives the user's role and shows the menu for that role.
- Hiding a menu item does **not** protect a function. Each request is checked on the server (GAR-02).
- Scope, such as "own tower", is applied by the server. The frontend only shows what the server returns.

### 4.6 Frontend Security and Quality

| Topic | Approach | Reference |
|---|---|---|
| Secrets | No provider keys, passwords, or secrets in the frontend. | NFR-SEC-009 |
| Session | Session token handling follows the approved authentication rules. Storage method is decided with PD-20. | NFR-SEC-006 |
| Input and output | Output is encoded, and user text is never run as code. | NFR-SEC-010 |
| Uploads | Only approved file types and sizes are accepted by the screen, and the server checks again. | NFR-SEC-011, PD-09 |
| Personal data | Phone numbers and emails are shown masked unless the role needs the full value. | NFR-PRV-003 |
| Performance | Standard screens respond within the proposed time of 3 seconds at the 95th percentile. | NFR-PRF-001 (A-16) |
| Browser and device support, accessibility, language | Not defined in the PDF. | PD-38 |

### 4.7 Frontend Technology

React JS and Bootstrap are the **CONFIRMED** frontend technologies. The frontend runs in a standard browser, calls the REST API, and presents role-based screens.

---

## 5. Backend Architecture

### 5.1 Purpose and Responsibilities

The backend applies the business rules, enforces access, stores data, runs the workflows, and operates the notification engine. It exposes REST APIs to the frontend (PDF §11).

### 5.2 Internal Layering (Technology-Neutral)

Each service module follows the same internal layers. This keeps the code easy to understand and test (NFR-MNT-001, NFR-MNT-006).

| Internal Layer | Responsibility | Must Not |
|---|---|---|
| API handler | Receive the request, call the access check, check input format, call an application service, return the result. | Contain business rules or database access. |
| Application service | Carry out one use case, such as "approve a submission". Control the transaction. Call the rules module and publish events. | Know about screens or the delivery channel. |
| Domain rules | Apply the business rules and allowed status changes (APP-12). | Depend on the database or on external services. |
| Data access | Read and write the owned data through clear methods. | Contain business rules. |
| Integration | Talk to external providers through adapters. | Contain business rules. |

### 5.3 Service Modules and the Rules They Own

| Service | Functional Module | Business Rule Categories |
|---|---|---|
| Innovation Management (APP-05) | FR-SUB | RULE-SUB |
| Approval Workflow (APP-06) | FR-APR | RULE-APR |
| Assignment Management (APP-07) | FR-ASN | RULE-ASN |
| Deadline Management (APP-08) | FR-DLN | RULE-DLN |
| Progress Tracking (APP-09) | FR-PRG | RULE-PRG, RULE-CMP |
| Notification Engine (NE-xx) | FR-NTF, FR-ESC | RULE-REM, RULE-ESC, RULE-CAN |
| Administration (APP-04) | FR-AUTH-009, FR-TWR | — |
| Reporting (APP-10) | FR-DSH, FR-RPT | — |
| Audit (APP-11) | FR-AUD | — |

### 5.4 API Design Principles

*Source: PDF §11 (REST concepts, HTTP methods, JSON, status codes, authentication, authorisation)*

- Resource-based URLs, standard HTTP methods, JSON bodies, and standard status codes (proposed, A-67).
- Every request is authenticated and checked for role and scope before the service runs.
- Changes that must not be repeated by mistake (for example an approval) are protected against double submission.
- Lists support paging and filtering.
- Errors have a stable format that does not reveal internal details.
- A correlation ID is added to each request so that logs of one request can be joined (NFR-MNT-007).
- The final endpoint list, formats, and versioning are defined in `api_specification.md`.

**Preliminary endpoints in the PDF (§11.1) and the service that handles them.** The PDF says these are preliminary.

| Method | Endpoint (PDF §11.1) | Purpose | Service |
|---|---|---|---|
| POST | `/api/innovations` | Submit innovation | APP-05 |
| GET | `/api/innovations` | List innovations | APP-05 |
| GET | `/api/innovations/{id}` | Get innovation details | APP-05 |
| PUT | `/api/innovations/{id}` | Update innovation | APP-05 (rules pending, PD-22) |
| POST | `/api/innovations/{id}/approve` | Approve innovation | APP-06 |
| POST | `/api/innovations/{id}/assign` | Assign innovation | APP-07 |
| POST | `/api/innovations/{id}/updates` | Update progress | APP-09 |
| GET | `/api/notifications` | View notifications | APP-10 |
| GET | `/api/dashboard` | Dashboard information | APP-10 |

**Interfaces still needed** (not in the PDF list): reject and request modification, towers, users and roles, extension requests, final review and completion, reminder and escalation rules, reports and export, audit log view, login and logout, and the provider callback. These will be defined in `api_specification.md`.

### 5.5 Domain Events

*Source: PDF §5.4 (event-based processing)*

Services publish domain events when an important change happens. The events are stored together with the data change (A-71) so that none is lost. The Notification Engine and the Audit Service react to them.

| Event | Published By | Used By | Purpose |
|---|---|---|---|
| InnovationSubmitted | APP-05 | APP-11 | Audit the submission |
| InnovationApproved, InnovationRejected, ModificationRequested | APP-06 | APP-11 | Audit the decision |
| InnovationAssigned | APP-07 | NE-01, APP-11 | Create the planned notifications |
| AssignmentChanged | APP-07 | NE-01, APP-11 | Update reminders (action pending, PD-12) |
| DeadlineSet, DeadlineExtended | APP-08 | NE-01, APP-11 | Recalculate planned notifications (action pending, PD-12) |
| ExtensionRequested, ExtensionDecided | APP-08 | NE-03 (check), APP-11 | Make the check data current |
| ProgressUpdated | APP-09 | NE-03 (check), APP-11 | Make the check data current |
| SubmittedForReview | APP-09 | APP-11 | Audit and inform the reviewer (pending, PD-28) |
| InnovationCompleted | APP-09 | NE-01, NE-09, APP-11 | Cancel all pending notifications and escalations (RULE-CAN-01) |
| InnovationOverdue | APP-08 or NE-09 | NE-09, APP-11 | Start escalation |
| UserDeactivated | APP-04 | NE-01, APP-11 | Handle open assignments (pending, PD-48) |

### 5.6 Policy Points for Pending Business Rules

Many business rules are still PENDING in `business_rules.md`. The architecture does not guess them. It keeps a **policy point** where the rule will be applied, so that the rule can be set by decision, and, where it makes sense, by configuration.

| Policy Point | Component | Related Decision | Status |
|---|---|---|---|
| Action for each pre-send check result (progress updated, deadline extended, extension pending, assignment changed) | NE-03 | PD-12 | Pending |
| Retry attempts, interval, other channel, all-channel failure | NE-08 | PD-13 | Pending |
| Overdue cut-off time and "delayed" meaning | APP-08 | PD-25 | Pending |
| Escalation levels, repetition, later recipients | NE-09 | PD-27 | Pending |
| Reminder rule scope, "Day n" start, weekends, holidays | NE-01, NE-02 | PD-29 | Pending |
| Missed notifications after downtime | BG-01, NE-01 | PD-39 | Pending |
| Role that approves, assigns, sets deadlines, decides extensions, does final review, receives alerts | APP-03, APP-12 | PD-06 | Pending |
| Extension process | APP-08 | PD-11 | Pending |
| Action after rejection, and after unsatisfactory final review | APP-12 | PD-07, PD-08 | Pending |
| Status model and allowed values | APP-12 | PD-05 | Pending |

### 5.7 Transactions, Consistency, and Error Handling

- **One use case, one transaction.** A multi-step action, such as an approval with its history and event, completes fully or not at all (NFR-REL-007).
- **No conflicting decisions.** Two Tower Leads cannot both decide on the same submission version. The second request is refused (FR-APR-010).
- **No lost events.** An event is saved in the same transaction as the data change and sent afterwards (A-71, NFR-REL-002).
- **Clear errors.** Users see simple messages. Details go to the log (NFR-REL-008).
- **Validation.** Input is validated on the server for every request (NFR-SEC-010).

### 5.8 Backend Technology

The backend is confirmed as ASP.NET Core Web API using C#. The application uses REST APIs, JWT authentication, Entity Framework Core and SQL Server. Reliable background jobs and scheduling are required; the worker/scheduler implementation and any separate queue remain pending (see `technology_stack.md`).

---

## 6. Database Layer

### 6.1 Purpose and Responsibilities

The Data Layer stores all business data safely and keeps it consistent. Only the backend services access it. The frontend and external providers never access the database directly (A-68). Detailed table design is in `database_design.md` (Stage 3).

### 6.2 Data Stores

| Store | Content | Status |
|---|---|---|
| Microsoft SQL Server (DAT-01) | Business data, history, logs, rules, and configuration | **CONFIRMED**; database design details are in `database_design.md`. |
| Attachment storage (DAT-02) | Files of attachments. The database keeps the file reference and details. | Proposed (A-69); Pending (PD-61, PD-09) |
| Queue store (BG-02) | Optional queue for jobs waiting for workers. Not a system of record. | **PENDING**; a separate queue may not be needed (TS-P02). |

### 6.3 Data Ownership

Each table is **owned by one service**. Other services use the owner's interface to read or change the data.

*Tables from PDF §9.1:*

| Table (PDF §9.1) | Purpose | Owner | Others That Read It |
|---|---|---|---|
| Employees | Employee information | APP-04 | APP-03, APP-05, NE-04, APP-10 |
| Towers | Tower information | APP-04 | APP-05, APP-06, APP-10 |
| Roles | User roles | APP-04 | APP-03 |
| Innovations | Innovation submissions | APP-05 | All business services, NE-03, APP-10 |
| Innovation_Assignments | Assignment details | APP-07 | APP-05, NE-01, NE-04, APP-10 |
| Innovation_Updates | Progress updates | APP-09 | NE-03, APP-10 |
| Approval_History | Approval records | APP-06 | APP-10, APP-11 |
| Reminder_Rules | Reminder configuration | NE-02 | NE-01 |
| Notification_Logs | Notification history | NE-10 | APP-10 |
| Escalation_Logs | Escalation records | NE-09 | APP-10 |
| Attachments | Supporting documents | APP-05 | APP-06 |
| Audit_Logs | System activity history | APP-11 | APP-11 (view) |

*Data needs that the PDF §9.1 list does not cover.* The approved requirements need the following data. They are **proposals** for Stage 3 and are not yet decided.

| Data Need | Reason | Suggested Owner | Related |
|---|---|---|---|
| Planned notifications | Needed to store the schedule for each innovation (A-70) | NE-01 | FR-NTF-008; NFR-REL-006 |
| Extension requests | Extension request and decision records | APP-08 | BR-017; PD-11 |
| Teams and team members | Assignment to a team | APP-07 | PD-17 |
| Project Manager links | Link between innovations and Project Managers | APP-04 | PD-46 |
| Employee contact channels and consent | WhatsApp number, phone number, email, consent | APP-04 | PD-16 |
| Notification templates | Message content | NE-04 | PD-28 |
| Escalation rules | Escalation configuration, if not part of Reminder_Rules | NE-02 | FR-ESC-004; PD-27 |
| Status history | History of status changes | APP-05 | FR-APR-009; NFR-AUD-008 |
| Event outbox | Events waiting to be passed on (A-71) | APP-13 | NFR-REL-002 |

### 6.4 Data Principles

| Principle | Description | Reference |
|---|---|---|
| Integrity | Primary and foreign keys connect all records. Required data cannot be missing. | PDF §9 |
| History is append-only | Approval history, notification log, escalation log, and audit log are never changed or deleted by users. | NFR-AUD-003 |
| One time basis | Times are stored in UTC and shown in the organisation's time zone. | A-29 |
| Controlled access | Each table is changed only by its owner. | Section 6.3 |
| Indexing | Indexes support the main queries: lists by tower and status, deadlines, due notifications, and history by innovation. | NFR-PRF-001 to 006 |
| Protection | Sensitive data is protected at rest. Backups are protected as well. | NFR-SEC-008 |
| Retention | Records are kept for the approved period and then removed or anonymised. | NFR-PRV-007; PD-19 |
| Test data | Test environments use test data only. | NFR-PRV-010 |
| Schema changes | Changes are made through versioned, repeatable scripts. | NFR-MNT-003 |

### 6.5 Backup and Recovery

Backups cover the database, attachments, and configuration. Proposed targets (not confirmed): daily backups, a data loss limit of 24 hours, a recovery time of 8 hours, and a restore test every 3 months (A-22, A-23). The confirmed values depend on PD-34 and PD-36.

### 6.6 Reporting Data Access

In the baseline, dashboards and reports read from the main database through the Reporting Service (A-80). If the load or the report time targets (A-17) are not met, a separate summary or reporting copy can be added. This is pending (PD-63).

---

## 7. Authentication and Authorization

### 7.1 Authentication

*Source: PDF §4 Step 1, §17 (JWT recommended and user-confirmed); BRD BR-030; FRD FR-AUTH-001, FR-AUTH-010*

| Topic | Architecture Approach | Status |
|---|---|---|
| Who authenticates | The Authentication Service (APP-02) checks credentials and confirms identity. | Proposed (A-77) |
| Sign-in method | Not defined in the PDF. If the organisation uses company login (single sign-on), only the credential check changes, and the rest of the design stays the same. | Pending (PD-20, PD-04, PD-64) |
| Session or token | JWT is the confirmed API authentication mechanism. Token lifetime, refresh and revocation rules remain to be finalised. | Confirmed technology; policy pending (PD-20) |
| Session end | The session ends after the inactivity period and on logout. Proposed: 30 minutes. | Proposed (A-24) |
| Failed logins | After repeated failed attempts, the account or source is blocked for a short time. Proposed: 5 attempts, 15 minutes. | Proposed (A-25) |
| Password handling | Passwords are never stored in readable form or shown in logs. | NFR-SEC-004 |
| Inactive users | A deactivated user cannot log in. | FR-AUTH-009 |
| Security events | Login success and failure, logout, and access denied are logged. | NFR-SEC-013 |

### 7.2 Authorization

*Source: PDF §3.1, §3.2; `user_roles_and_permissions.md`*

The system uses **role-based access control (RBAC)**. A user has an assigned role. The role gives permissions, and each permission may have a scope.

| Concept | Description |
|---|---|
| Roles | Super Admin, Innovation Manager, Tower Lead, Employee, Project Manager, Management (PDF §3.1). Whether a user can hold several roles is pending (PD-42). |
| Permissions | The PRM-xxx permissions in `user_roles_and_permissions.md`. |
| Scope | Own tower, own, or assigned, as defined in that document. |
| Deny by default | An action not granted to a role is not allowed (GAR-01). |
| Pending permissions | An action marked "?" in the matrix is not allowed until the decision is made. |
| Reference data | The roles are fixed. The role-permission matrix is held as reference data, not written into screens (A-76). |

### 7.3 Where Access Is Enforced

Access is checked in **two places** (defence in depth):

| Check Point | What It Checks |
|---|---|
| API Layer (APP-01 with APP-03) | The user is authenticated, and the role has the permission for the requested action. |
| Service (APP-05 to APP-10) | The data scope: for example, the Tower Lead's tower or the Employee's own records. Conflict-of-interest rules, once decided (PD-47). |

The frontend menu is not an enforcement point (GAR-02).

### 7.4 The System as an Actor

Background workers act as **System**, not as a user. They use their own service credentials with only the permissions they need. Every action they take is logged with the actor "System" (NFR-SEC-003, FR-AUD-001).

### 7.5 Authorization Sequence

```mermaid
sequenceDiagram
    autonumber
    actor U as User
    participant UI as Portal
    participant API as API Layer
    participant AUTH as Authentication Service
    participant AC as Access Control
    participant SVC as Business Service
    participant DB as Database
    U->>UI: Open a screen or start an action
    UI->>API: Request with session token
    API->>AUTH: Validate session
    AUTH-->>API: User identity and role
    API->>AC: Is this action permitted for the role
    AC-->>API: Permitted with scope or denied
    alt Denied
        API-->>UI: Access denied message
    else Permitted
        API->>SVC: Call use case with user and scope
        SVC->>DB: Read or change only data in scope
        DB-->>SVC: Result
        SVC-->>API: Result
        API-->>UI: Result
    end
```

### 7.6 Pending Items

- The sign-in method and password rules (PD-20) and the source of employee data (PD-64).
- Multiple roles per user (PD-42), Super Admin access to business data (PD-43), and dashboard and report access by role (PD-44, PD-45).
- Conflict-of-interest rules (PD-47) and handling of role or tower changes (PD-48).

---

## 8. Notification Services (WhatsApp, Email, Phone)

### 8.1 Purpose

The Notification Engine reminds employees and managers automatically so that innovations are completed on time. It works in the background and does not need a logged-in user (PDF §5.4, BR-035). It supports three channels (BR-033).

### 8.2 Design Principles

1. **Rules are data.** Reminder and escalation rules are configured by the administrator, not coded (RULE-REM-03).
2. **Check before sending.** The six checks of PDF §5.3 run before every notification (RULE-REM-04).
3. **One result for every notification.** Sent, failed, skipped, or cancelled, always with a log entry (NFR-REL-002).
4. **No duplicates.** A planned notification has a unique key, and a sent notification is not sent again (NFR-REL-003).
5. **Channels are independent.** One channel can fail without stopping the others (NFR-REL-005).
6. **Providers are replaceable.** Each channel is behind an adapter (NFR-MNT-002).
7. **Minimum data.** Messages contain only the Innovation ID, title, deadline, and required action (A-28, proposed).

### 8.3 Internal Parts

| Part | Role in the Notification Flow |
|---|---|
| Rule Manager (NE-02) | Stores the reminder and escalation rules. |
| Schedule Planner and Cancellation Handler (NE-01) | Creates the planned notifications when an innovation has an assignee and a target date. Updates or cancels them when the deadline or assignment changes or the innovation is completed. |
| Scheduler (BG-01) and Task Queue (BG-02) | Find due notifications and hand them to workers. |
| Pre-Send Checker (NE-03) | Runs the six checks and applies the policy points. |
| Recipient and Template Resolver (NE-04) | Finds the recipient, the contact for the channel, consent and contact hours (pending), and the message. |
| Channel Adapters (NE-05, NE-06, NE-07) | Send through WhatsApp, Email, or phone call. |
| Retry Manager (NE-08) | Retries failed sends under the retry rules. |
| Escalation Manager (NE-09) | Creates escalations for overdue innovations. |
| Notification Logger (NE-10) | Records every outcome. |
| Provider Callback Endpoint (APP-14) | Receives delivery status from providers. |

### 8.4 Planned Notifications

When an innovation is assigned and has a target date, the Schedule Planner creates one **planned notification** for each step of the applicable reminder rules (for example, the sample schedule in PDF §5.2). Each planned notification has: the innovation, the rule step, the recipient, the channel, the due time, and a unique key. This is an architecture proposal (A-70). Benefits: the schedule survives a restart (NFR-REL-006), duplicates are easy to prevent, and cancellation is clear.

How "Day n" is counted (the assignment date is assumed, A-12) and which rules apply to which innovations are pending (PD-29).

### 8.5 The Six Pre-Send Checks

*Source: PDF §5.3; `business_rules.md` Section 10.2*

| Check | Data Used | Action Defined? |
|---|---|---|
| (a) Is the innovation already completed? | Innovation status | **Yes** – stop all pending reminders (RULE-CAN-01) |
| (b) Has the employee updated the progress? | Last progress update (APP-09) | **Pending** (PD-12) |
| (c) Has the deadline been extended? | Target date and history (APP-08) | **Pending** (PD-12) |
| (d) Is an extension request pending? | Extension requests (APP-08) | **Pending** (PD-12) |
| (e) Has the manager changed the assignment? | Assignment history (APP-07) | **Pending** (PD-12) |
| (f) Has the notification already been sent? | Notification log and planned notification status | **Yes** – do not send again (RULE-REM-05) |

The Pre-Send Checker reads the data for all six checks. For checks (b) to (e), the action is a **policy point** until PD-12 is decided.

### 8.6 Notification Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Planned : Assignment with target date
    Planned --> Due : Scheduled time reached
    Planned --> Cancelled : Innovation completed or assignment ended
    Due --> Checking : Picked up by a worker
    Checking --> Sending : Checks allow sending
    Checking --> Skipped : Checks do not allow - rule pending PD-12
    Checking --> Cancelled : Innovation completed
    Sending --> Sent : Provider accepts the message
    Sending --> Retrying : Send fails
    Retrying --> Sending : Retry attempt
    Retrying --> Failed : Retries used up - rules pending PD-13
    Sent --> Delivered : Delivery status received where supported
    Sent --> [*]
    Delivered --> [*]
    Failed --> [*]
    Skipped --> [*]
    Cancelled --> [*]
```

Every end state is written to the notification log with the reason (RULE-CAN-04).

### 8.7 Channel Adapters

| Channel | Adapter | What It Does | Points to Confirm |
|---|---|---|---|
| WhatsApp | NE-05 → EXT-01 (WhatsApp Business API) | Sends a message to the employee's WhatsApp number. Receives status updates through the callback endpoint. | Provider and account (PD-15). WhatsApp business messaging usually needs the recipient's opt-in and pre-approved message templates for business-initiated messages. This must be checked with the chosen provider. Consent: PD-16. |
| Email | NE-06 → EXT-02 (Email Service) | Sends an email to the employee's address. | Service and sender address (PD-15). Bounce handling (PD-62). |
| Phone | NE-07 → EXT-03 (Telephony/Voice API) | Places an automated call and plays the reminder message. Receives the call result. | Provider (PD-15). Message content, language, and handling of unanswered calls (PD-28, PD-13). Contact hours (PD-16). |

Each adapter has the same simple interface for the engine: send a message to a recipient, and return an accepted, failed, or unknown result. Adapters hide the provider details. They also apply the provider limits (rate limits and time-outs).

### 8.8 Retry and Failure Handling

- A failed send is retried by the Retry Manager under the retry rules. The number of attempts, the interval, the use of another channel, and the action when all channels fail are pending (PD-13).
- A failure in one channel does not stop notifications on the other channels (NFR-REL-005).
- If a provider is down, notifications wait and are retried. The rest of the system continues to work (NFR-AVL-007).
- Notifications missed during a system outage are handled by a policy point: send late, skip, or reschedule (PD-39).

### 8.9 Escalation

The Escalation Manager (NE-09) finds innovations that are not completed within their timeline. It creates the escalation notification for the **responsible manager** and, in the PDF example, the employee (PDF §4 Step 8, §5.2). It uses the same checks, adapters, retry, and log as other notifications. The role of the responsible manager is pending (PD-06). Escalation levels and repetition are pending (PD-27).

### 8.10 Cancellation

When an innovation is completed, the Cancellation Handler (NE-01) cancels all planned notifications, pending escalations, and pending retries for it (RULE-CAN-01, RULE-CAN-03). It also acts on other events (deadline change, reassignment, deactivated user) once the related decisions are made (PD-12, PD-48, PD-55, PD-56). A cancellation applies to notifications not yet sent (RULE-CAN-05).

### 8.11 Notification History

Every attempt, skip, and cancellation is stored by the Notification Logger. The Reporting Service shows this history to authorised users. Who can see what is pending (PD-30).

### 8.12 Monitoring

The following are monitored: the number of due notifications waiting, the delay between scheduled and actual send time (target proposed in A-18), failures per channel, provider availability, and job failures. Alerts go to the responsible person (PD-40, NFR-AVL-006).

---

## 9. AI Integration

### 9.1 Position in the Architecture

The PDF lists "AI Integration: Claude API / OpenAI API" in the proposed technology stack (§17). The project name includes "AI". However, **no approved business or functional requirement describes an AI feature inside the application.** The BRD lists in-application AI features as a scope question (BRD §6.3, PD-04).

The architecture therefore:

- Does **not** include any AI feature in the baseline.
- **Reserves** an optional, isolated integration point (APP-15 AI Integration Service and EXT-04 AI Provider API), so that an approved AI feature can be added later without changing the core system (A-75).

*This is different from the AI tools used to build the project (Claude, Claude Code, ChatGPT in PDF §6). Those are development tools and are not part of the application.*

### 9.2 Design Principles for Any AI Feature

| Principle | Description | Reference |
|---|---|---|
| Optional | Each AI feature can be switched off. The system works fully without AI. | A-75 |
| Not in a critical path | Approval, assignment, deadlines, completion, and sending of notifications never depend on an AI result. Decisions stay with people. | BR-009, BR-022 |
| Isolated | Only the AI Integration Service calls the AI provider. No other component does. | A-75 |
| Provider-neutral | The provider (Claude API, OpenAI API, or another) is behind an adapter and can be replaced. | PDF §17; NFR-MNT-002 |
| Minimum data | Only the data needed for the task is sent. Contact numbers, email addresses, credentials, and keys are never sent. | PDF §21 Rule 8; NFR-PRV-001 |
| Authorisation before sharing | Confidential data is sent to an external AI provider only with explicit organisational authorisation and after the data is classified. | PDF §21 Rule 8; PD-37; PD-33 |
| Human review | An AI result is a suggestion. A person reviews it before it is used. | PDF §6.2 |
| Logged | Each AI request is recorded (who, when, purpose, and result status) without the sensitive content. | NFR-AUD-001 |
| Safe failure | If the provider is unavailable or slow, the feature shows a message and the rest of the screen still works. | NFR-AVL-007 |
| Controlled cost and rate | Request limits protect against high cost and misuse. | NFR-SEC-012 |

### 9.3 Components

| ID | Component | Responsibility | Status |
|---|---|---|---|
| APP-15 | AI Integration Service | Receives a request from a business service, removes data that must not leave, calls the provider, checks the result format, and logs the call. | Pending (PD-58) |
| EXT-04 | AI Provider API | Provides the AI model. | Proposed in PDF §17; provider Pending |

### 9.4 Candidate Uses (Not Requirements)

The following uses are **candidates only**. None is an approved requirement. Each depends on a pending decision. They are listed to show that the reserved integration point can serve them, not to add them to the scope.

| Candidate | Possible Benefit | Depends On |
|---|---|---|
| Suggest similar or duplicate ideas at submission | Helps the employee and the Tower Lead | PD-49 (duplicate handling) |
| Suggest a tower for a submission | Helps classification | PD-10 (tower selection) |
| Summarise statistics for management | Saves reading time | PD-14 (reports) |
| Suggest wording for notification templates, reviewed by the administrator | Helps writing templates | PD-28 (notification content) |

The decision whether any AI feature is in scope, and which provider is used, is PD-58.

---

## 10. Background Processing

### 10.1 Purpose

*Source: PDF §5.4*

Background processing runs work that must happen without a user: sending notifications, checking deadlines, detecting overdue innovations, and escalating. The PDF names these concepts: background job processing, scheduled tasks, task queues, notification services, retry mechanisms, notification logs, escalation rules, and event-based processing.

### 10.2 Elements

| Element | Purpose |
|---|---|
| Scheduler (BG-01) | Starts jobs at set times. |
| Task Queue (BG-02) | Holds jobs until a worker takes them. The technology and whether a separate queue product is needed are pending (PD-60). |
| Workers (BG-03) | Run the jobs in separate processes from the user-facing application (A-72). |
| Event handlers | React to domain events (Section 5.5), for example creating planned notifications when an innovation is assigned. |

### 10.3 Job Catalogue

| Job | Trigger | Responsibility | Component |
|---|---|---|---|
| Due notification pickup | Scheduler, repeated | Find planned notifications whose time has come and put them on the queue. | BG-01, NE-01 |
| Notification dispatch | Queue | Run the checks, resolve the recipient and message, send, and log. | NE-03, NE-04, NE-05 to NE-07, NE-10 |
| Retry | Queue (after a failure) | Repeat the send under the retry rules. | NE-08 |
| Overdue detection | Scheduler, repeated | Mark innovations whose target date has passed and that are not completed. | APP-08 |
| Escalation | Event or queue | Create and send the escalation notification. | NE-09 |
| Schedule update | Domain events | Create, update, or cancel planned notifications. | NE-01 |
| Event delivery | Scheduler or queue | Pass stored events to their consumers. | APP-13 |
| Retention and cleanup | Scheduler, rare | Remove or anonymise data after the retention period. | APP-04, APP-11 (PD-19) |
| Long reports or exports | Queue | Prepare large reports, if report times exceed the target. | APP-10 (PD-14, PD-63) |

How often the repeated jobs run is pending (PD-26). The interval must be short enough to meet the proposed targets: due notifications start within 5 minutes (A-18) and overdue status is set within 60 minutes (A-19).

### 10.4 Job Properties

| Property | Requirement |
|---|---|
| Persistent schedule | The schedule is in the database, so a restart loses nothing (NFR-REL-006). |
| Idempotent | Running a job twice does not send a notification twice (NFR-REL-003). |
| One worker per item | When several workers run, a due notification is taken by only one of them (locking or leasing). |
| Retry and failure handling | Failed jobs are retried and, if they keep failing, are marked failed and reported (NFR-REL-001). |
| Independent of the web application | The workers keep running when the user-facing application is stopped (NFR-AVL-003). |
| Time basis | All times use UTC internally (A-29). |
| Catch-up after downtime | Missed items follow the policy for PD-39. |
| Observable | Queue size, job failures, and delays are monitored (NFR-AVL-006). |
| Scalable | More workers can be added to increase capacity (NFR-SCL-003, A-20). |

### 10.5 Failure Scenarios

| Scenario | Expected Behaviour |
|---|---|
| A worker stops during sending | The item is taken again later. Duplicate prevention avoids a second message when the first was sent. |
| The queue is unavailable | Planned notifications remain in the database and are picked up again when the queue is back. |
| The database is unavailable | Jobs wait and retry. Alerts are sent. |
| A provider is unavailable | Notifications for that channel are retried. Other channels continue (NFR-REL-005). |
| The system was down at the due time | Handled by the policy point for PD-39. |
| The same event is delivered twice | The consumer ignores the repeat (idempotent). |

---

## 11. External System Integrations

### 11.1 Integration Catalogue

| ID | System | Purpose | Direction | Interface Type | Data Exchanged | In PDF? | Status |
|---|---|---|---|---|---|---|---|
| EXT-01 | WhatsApp Business API | WhatsApp reminders | Outbound, with status callback inbound | Secure web API | Message content, recipient number, status | Yes (§5.1, §8.2) | Provider Pending (PD-15) |
| EXT-02 | Email Service | Email notifications | Outbound, with possible bounce information inbound | Email protocol or web API | Message content, recipient address, status | Yes (§5.1, §8.2) | Service Pending (PD-15) |
| EXT-03 | Telephony / Voice API | Automated phone calls | Outbound, with call result inbound | Secure web API | Message content or script, phone number, call result | Yes (§5.1, §8.2) | Provider Pending (PD-15) |
| EXT-04 | AI Provider API | Optional AI features | Outbound | Secure web API | Minimal, approved text | Yes, as a proposal (§17) | Scope Pending (PD-58) |
| EXT-05 | Identity Provider | Optional company login | Outbound | To be defined | Identity of the user | No | Pending (PD-04, PD-20) |
| EXT-06 | Employee Data Source | Optional source of employee data | Inbound | To be defined | Names, towers, contact details | No | Pending (PD-16, PD-64) |
| — | Monitoring and alerting tools | Alerts to responsible people | Outbound | To be defined | Alerts and metrics | Partly (§13) | Pending (PD-40) |

### 11.2 Integration Principles

| Principle | Description | Reference |
|---|---|---|
| Adapter for each system | Only the adapter knows the provider details. | NFR-MNT-002 |
| Separate credentials | Each provider has its own credential with the minimum permissions. | NFR-SEC-012 |
| Secure transport | All connections are encrypted. | NFR-SEC-007 |
| Time-outs and limits | Each call has a time-out. Provider rate limits are respected. | NFR-PRF-005 |
| Failure isolation | A provider failure does not stop other channels or normal use. | NFR-REL-005, NFR-AVL-007 |
| Genuine callbacks | The callback endpoint checks that each call comes from the provider. | NFR-SEC-012 |
| Minimum data | Only the data needed by the provider is sent. | NFR-PRV-005 |
| Provider agreements | The provider, the data sent, and the processing location are approved before go-live. | NFR-PRV-009; PD-33 |
| Test accounts | Development and test use provider test accounts and test data, not real employees. | NFR-PRV-010 |
| Logged | Every call outcome is logged, without secrets. | NFR-AUD-004 |

### 11.3 Inbound Calls from Providers

Providers may call the system to report delivery status (A-74). The **Provider Callback Endpoint** (APP-14) accepts these calls, verifies them, and updates the notification record. How much delivery detail is needed (accepted, delivered, read, call answered) is pending (PD-62). This endpoint is the only part of the system that must accept calls from outside the organisation's users, so it gets special security attention (Section 13).

---

## 12. Data Flow Between Components

### 12.1 Data Flow Summary

| ID | Flow | Source | Destination | Data | Trigger |
|---|---|---|---|---|---|
| DF-01 | Login | User → Portal → API → APP-02 | DAT-01 | Credentials, session | User login |
| DF-02 | Submit innovation | Employee → UI-01 → APP-01 → APP-05 | DAT-01, DAT-02, APP-11 | Innovation details, attachments | Employee submits |
| DF-03 | Approval decision | Tower Lead → UI-02 → APP-01 → APP-06 | DAT-01, APP-11 | Decision, comment (pending) | Tower Lead decides |
| DF-04 | Assignment and scheduling | Tower Lead → UI-02 → APP-07 → APP-13 → NE-01 | DAT-01 | Assignee, target date, planned notifications | Assignment |
| DF-05 | Progress update | Employee → UI-01 → APP-09 | DAT-01, APP-11 | Progress, status | Employee updates |
| DF-06 | Notification dispatch | BG-01 → BG-02 → BG-03 → NE-03, NE-04, NE-05 to NE-07 | EXT-01 to EXT-03, NE-10 | Message, recipient, outcome | Scheduled time |
| DF-07 | Delivery status | EXT-01 to EXT-03 → APP-14 | NE-10, DAT-01 | Delivery status | Provider callback |
| DF-08 | Overdue and escalation | BG-01 → APP-08 → NE-09 → NE-05 to NE-07 | Responsible manager, employee, NE-10 | Overdue innovation, escalation message | Target date passed |
| DF-09 | Completion and cancellation | Manager → UI-02 → APP-09 → APP-13 → NE-01 | DAT-01, NE-10 | Completion, cancelled notifications | Manager marks Completed |
| DF-10 | Dashboard and reports | Management → UI-04 → APP-10 | DAT-01 (read) | Counts, statistics, lists | User opens a dashboard |
| DF-11 | Extension request | Employee → UI-01 → APP-08 | DAT-01, NE-03 (check data) | Request, decision (process pending) | Employee requests |
| DF-12 | Administration | Super Admin → UI-03 → APP-04, NE-02 | DAT-01 | Users, towers, rules, settings | Admin changes |

### 12.2 Submission, Approval, and Assignment

```mermaid
sequenceDiagram
    autonumber
    actor E as Employee
    actor T as Tower Lead
    participant UI as Portals
    participant API as API Layer
    participant INN as Innovation Service
    participant APR as Approval Service
    participant ASN as Assignment Service
    participant EVT as Event Publisher
    participant NE as Notification Engine
    participant DB as Database
    participant AUD as Audit Service
    E->>UI: Submit innovation idea
    UI->>API: Submit request
    API->>INN: Create innovation after access check
    INN->>DB: Save innovation with initial status
    INN->>AUD: Record audit entry
    INN-->>UI: Innovation ID
    T->>UI: Open pending approvals and decide
    UI->>API: Decision request
    API->>APR: Approve after access and scope check
    APR->>DB: Save decision and approval history
    APR->>AUD: Record audit entry
    T->>UI: Assign the approved innovation and set target date
    UI->>API: Assignment request
    API->>ASN: Assign after access and scope check
    ASN->>DB: Save assignment, target date, and event
    ASN->>AUD: Record audit entry
    DB-->>EVT: Stored event is ready
    EVT->>NE: InnovationAssigned event
    NE->>DB: Create planned notifications from reminder rules
```

### 12.3 Notification Dispatch

```mermaid
sequenceDiagram
    autonumber
    participant SCH as Scheduler
    participant Q as Task Queue
    participant W as Worker
    participant CHK as Pre-Send Checker
    participant RES as Recipient and Template Resolver
    participant AD as Channel Adapter
    participant PRV as Provider
    participant LOG as Notification Logger
    participant DB as Database
    SCH->>DB: Find planned notifications that are due
    SCH->>Q: Queue each due notification
    Q->>W: Hand over one notification
    W->>CHK: Run the six checks
    CHK->>DB: Read status, progress, deadline, requests, assignment, log
    alt Not allowed to send
        CHK-->>W: Skip or cancel with reason
        W->>LOG: Record result and reason
    else Allowed to send
        W->>RES: Resolve recipient, consent, and message
        RES-->>W: Recipient and message
        W->>AD: Send message
        AD->>PRV: Provider request
        PRV-->>AD: Accepted or failed
        AD-->>W: Result
        W->>LOG: Record result
        opt Send failed
            W->>Q: Queue a retry under the retry rules
        end
    end
    PRV-->>W: Delivery status callback where supported
    W->>LOG: Update the record with the delivery status
```

### 12.4 Overdue Detection and Escalation

```mermaid
sequenceDiagram
    autonumber
    participant SCH as Scheduler
    participant DLN as Deadline Service
    participant ESC as Escalation Manager
    participant CHK as Pre-Send Checker
    participant AD as Channel Adapters
    participant LOG as Notification Logger
    participant DB as Database
    SCH->>DLN: Run the overdue check
    DLN->>DB: Find innovations past the target date and not completed
    DLN->>DB: Mark them Overdue and store an event
    DLN->>ESC: InnovationOverdue event
    ESC->>CHK: Run the checks for the escalation
    CHK-->>ESC: Allowed or not allowed
    ESC->>DB: Find the responsible manager and the employee
    ESC->>AD: Send the escalation notification
    AD-->>ESC: Result
    ESC->>DB: Record the escalation
    ESC->>LOG: Record the notification result
```

### 12.5 Completion and Cancellation

```mermaid
sequenceDiagram
    autonumber
    actor EMP as Employee
    actor MGR as Manager
    participant API as API Layer
    participant PRG as Progress Service
    participant DB as Database
    participant EVT as Event Publisher
    participant NE as Notification Engine
    participant AUD as Audit Service
    EMP->>API: Submit completed innovation for review
    API->>PRG: Set status Submitted for Review
    PRG->>DB: Save status
    MGR->>API: Verify and mark Completed
    API->>PRG: Complete after access check
    PRG->>DB: Save Completed status and event
    PRG->>AUD: Record audit entry
    DB-->>EVT: Stored event is ready
    EVT->>NE: InnovationCompleted event
    NE->>DB: Cancel planned notifications, escalations, and retries
    NE->>DB: Record each cancellation with the reason
```

*The manager role for final review is pending (PD-06).*

---

## 13. Security Considerations

### 13.1 Trust Zones

| Zone | Content | Trust |
|---|---|---|
| User devices | Browsers of employees, Tower Leads, Admins, and Management | Not trusted. All input is checked on the server. |
| Application zone | API Layer, services, workers, scheduler | Trusted, with controlled access. |
| Data zone | Database, attachment storage, secrets store, backups | Most protected. Reachable only from the application zone. |
| External providers | WhatsApp, Email, Voice, optional AI and identity providers | Third parties. Connected only through adapters. |

### 13.2 Threats and Controls

| Threat | Example | Main Controls | Reference |
|---|---|---|---|
| Spoofing | Someone uses another person's identity | Authentication, session expiry, account lock, secure credential storage | NFR-SEC-001, 004, 005, 006 |
| Tampering | Changing an innovation or a deadline without permission | Server-side access control and scope, validation, protected history | NFR-SEC-002, 010; NFR-AUD-003 |
| Repudiation | A user denies an approval | Audit log and approval history with user, time, and action | NFR-AUD-001, 002; FR-APR-009 |
| Information disclosure | Employee contact data or ideas seen by the wrong role | Role and scope checks, masking, encryption in transit and at rest, minimum data in messages | NFR-SEC-007, 008; NFR-PRV-002, 003, 005 |
| Denial of service | Flooding the API or the queue | Request limits, paging, queue limits, monitoring | NFR-PRF-001; NFR-AVL-006 |
| Elevation of privilege | A user calls a function of another role | Deny by default, checks on every request, no reliance on the menu | GAR-01, GAR-02; NFR-SEC-002, 003 |
| Malicious upload | A harmful file is attached | File type and size rules, no execution, content check | NFR-SEC-011 |
| Fake provider callback | A false delivery status is sent | Callback verification, restricted exposure | NFR-SEC-012 |
| Secret leakage | A key or password in code or a document | Secrets store, repository scan | NFR-SEC-009; PDF §21 Rule 8 |
| Misuse of notifications | Spam, wrong recipient, or a sensitive message | Recipient checks, minimum content, consent and contact hours (pending), complete log | NFR-PRV-004, 005; PD-16 |
| AI data leakage | Confidential data sent to an AI provider | AI is optional, minimum data, authorisation first | Section 9; PDF §21 Rule 8 |
| Third-party weakness | A vulnerable component or provider | Component list, vulnerability review, provider approval | NFR-MNT-009; NFR-PRV-009 |
| Data loss | Failure or deletion | Backups, restore tests, protected storage | NFR-AVL-004, 005 |

### 13.3 Security Measures by Layer

| Layer | Measures |
|---|---|
| Presentation | No secrets in the client. Encoded output. Masked personal data. Session handling per PD-20. |
| Application | Authentication, role and scope checks, input validation, error messages without internal detail, request limits, security event logging. |
| Background | Service credentials with the minimum permissions. Actions logged as System. No dependence on a user session. |
| Data | Encryption in transit and at rest for sensitive data, append-only history, access only from the application zone, protected backups, test data only in test. |
| Integration | Encrypted connections, separate credentials, verified callbacks, minimum data, provider approval. |
| Operations | Secrets outside code, separate environments, monitoring and alerts, security testing before release (PDF §13), component and vulnerability review. |

### 13.4 Privacy by Design

- Collect only the personal data needed for a stated purpose (NFR-PRV-001).
- Show full contact details only to roles that need them (NFR-PRV-002, NFR-PRV-003).
- Keep consent and contact hours as a check point in the notification flow (NFR-PRV-004; PD-16).
- Send only the Innovation ID, title, deadline, and required action in messages (A-28).
- Keep data for the approved period and then remove or anonymise it (NFR-PRV-007; PD-19).
- Do not use real employee data in development and test (NFR-PRV-010).

### 13.5 Pending Security Items

PD-20 (authentication rules), PD-33 (laws, policies, data location), PD-36 (hosting), PD-37 (data confidentiality), PD-16 (consent and contact hours), and PD-19 (retention and compliance).

---

## 14. Mermaid System Architecture Diagrams

### 14.1 System Architecture Diagram

The diagram shows the four layers, the background processing area, and the main connections. Dotted lines show **optional or pending** parts.

```mermaid
flowchart TB
    subgraph USERS["Users"]
        EMP["Employee"]
        TLD["Tower Lead"]
        ADM["Super Admin"]
        MGT["Management"]
        IMP["Innovation Manager and Project Manager - screens pending PD-41"]
    end

    subgraph L1["Layer 1 - Presentation"]
        UI1["Employee Portal"]
        UI2["Tower Lead Portal"]
        UI3["Admin Portal"]
        UI4["Management Dashboard"]
        UI5["Monitoring Views - pending PD-41"]
    end

    subgraph L2["Layer 2 - Application"]
        API["API Layer - REST and JSON"]
        AUTH["Authentication Service"]
        AC["Access Control"]
        subgraph CORE["Business Services"]
            ADS["Administration Service"]
            INN["Innovation Management Service"]
            APR["Approval Workflow Service"]
            ASN["Assignment Management Service"]
            DLN["Deadline Management Service"]
            PRG["Progress Tracking Service"]
            RPT["Reporting Service"]
        end
        RULES["Workflow and Rules Module"]
        AUD["Audit Service"]
        EVT["Event Publisher"]
        CBK["Provider Callback Endpoint"]
        AIS["AI Integration Service - optional PD-58"]
    end

    subgraph L2B["Layer 2 - Background Processing"]
        SCH["Scheduler"]
        QUE["Task Queue"]
        WRK["Background Workers"]
        subgraph NE["Notification Engine"]
            PLN["Schedule Planner and Cancellation"]
            RUL["Reminder and Escalation Rules"]
            CHK["Pre-Send Checker"]
            RES["Recipient and Template Resolver"]
            ADP["Channel Adapters - WhatsApp, Email, Voice"]
            RTY["Retry Manager"]
            ESM["Escalation Manager"]
            LOG["Notification Logger"]
        end
    end

    subgraph L3["Layer 3 - Data"]
        DB[("Relational Database")]
        FS[("Attachment Storage")]
        CFG[("Configuration and Secrets Store")]
    end

    subgraph L4["Layer 4 - External Integration"]
        WA["WhatsApp Business API"]
        EML["Email Service"]
        TEL["Telephony and Voice API"]
        AIP["AI Provider API - optional"]
        IDP["Identity Provider - pending PD-20"]
        HRS["Employee Data Source - pending PD-64"]
    end

    EMP --> UI1
    TLD --> UI2
    ADM --> UI3
    MGT --> UI4
    IMP -.-> UI5

    UI1 --> API
    UI2 --> API
    UI3 --> API
    UI4 --> API
    UI5 -.-> API

    API --> AUTH
    API --> AC
    API --> CORE
    CORE --> RULES
    CORE --> AUD
    CORE --> EVT
    CORE --> DB
    INN --> FS
    AUD --> DB
    AUTH --> DB
    AUTH -.-> IDP
    ADS -.-> HRS
    CORE -.-> AIS
    AIS -.-> AIP

    EVT --> PLN
    SCH --> QUE
    QUE --> WRK
    WRK --> CHK
    PLN --> DB
    RUL --> DB
    CHK --> DB
    CHK --> RES
    RES --> ADP
    ADP --> WA
    ADP --> EML
    ADP --> TEL
    ADP --> RTY
    RTY --> QUE
    DLN --> ESM
    ESM --> ADP
    ADP --> LOG
    LOG --> DB

    WA -.->|"delivery status"| CBK
    EML -.->|"delivery status"| CBK
    TEL -.->|"call result"| CBK
    CBK --> LOG

    CFG -.-> API
    CFG -.-> WRK
```

**How to read the diagram**

- Users reach the system only through the portals and the API Layer.
- Every request passes authentication and access control before a business service runs.
- Only the Business Services and the Notification Engine write to the database.
- The Notification Engine runs in the background area. It does not depend on a user session.
- External providers are reached only through channel adapters. Their status calls return through the callback endpoint.
- Optional and pending elements are dotted.

### 14.2 Notification Architecture Diagram

The diagram shows how a notification moves from a business event to a delivered message and a log entry.

```mermaid
flowchart LR
    EV["Domain events - assigned, deadline changed, reassigned, completed"] --> PLAN["Schedule Planner and Cancellation Handler"]
    RR[("Reminder and Escalation Rules")] --> PLAN
    PLAN --> PN[("Planned Notifications")]
    TICK["Scheduler tick"] --> PICK["Due Notification Pickup"]
    PN --> PICK
    PICK --> Q["Task Queue"]
    Q --> WK["Dispatch Worker"]
    WK --> PSC{"Pre-Send Checks - six checks"}
    PSC -->|"Not allowed"| SK["Skip or cancel with reason"]
    PSC -->|"Allowed"| RTR["Recipient and Template Resolver"]
    RTR --> RT["Channel Router"]
    RT --> WAA["WhatsApp Adapter"]
    RT --> EMA["Email Adapter"]
    RT --> VOA["Voice Adapter"]
    WAA --> WAP["WhatsApp Business API"]
    EMA --> EMP["Email Service"]
    VOA --> VOP["Telephony and Voice API"]
    WAP --> RES["Send result"]
    EMP --> RES
    VOP --> RES
    RES -->|"Failed"| RET["Retry Manager - rules pending PD-13"]
    RET --> Q
    RES --> NL[("Notification Log")]
    SK --> NL
    CB["Provider Callback Endpoint"] --> NL
    OD["Overdue Detection"] --> ESC["Escalation Manager"]
    ESC --> RTR
    EV --> CAN["Cancel pending notifications on completion"]
    CAN --> PN
```

> Detailed component and deployment diagrams will be prepared with `high_level_design.md` and `deployment_architecture.md`. The diagram source can be saved as `diagrams/system_architecture.mmd` in the repository structure of PDF §16.

---

## 15. Assumptions

These assumptions extend A-01 to A-64. They are **not confirmed**.

| ID | Assumption | Reason | Related |
|---|---|---|---|
| A-65 | The system uses four layers: Presentation, Application, Data, and External Integration, with background processing inside the application layer. | PDF §8.2 | AD-01 |
| A-66 | The business services are built as one modular backend application with strict module boundaries, not as separately deployed network services. | Simplicity at the baseline volumes (A-15). Boundaries allow a later split. | AD-02; PD-57 |
| A-67 | The frontend is a browser application that uses REST and JSON to call the backend. | PDF §11 names REST. | AD-03 |
| A-68 | A relational database is the only system of record, and only the backend accesses it. | PDF §9.1 lists relational tables with keys and relationships. | AD-04 |
| A-69 | Attachment files are kept in storage outside the database. The Attachments table keeps the reference and details. | Keeps the database small and simple to back up. | AD-05; PD-09, PD-61 |
| A-70 | The notification schedule is stored as planned notifications in the database, created when an innovation has an assignee and a target date. | Supports restart safety and duplicate prevention (NFR-REL-003, NFR-REL-006). | AD-06 |
| A-71 | Domain events are saved in the same transaction as the data change and passed on afterwards. | Prevents lost notification triggers (NFR-REL-002). | AD-07 |
| A-72 | Background workers and the scheduler run as separate processes from the user-facing application. | NFR-AVL-003; PDF §5.4 | AD-08 |
| A-73 | Each notification channel has its own adapter with a common interface. | NFR-MNT-002; NFR-REL-005 | AD-09 |
| A-74 | Providers send delivery status through callbacks where they support it. | FR-NTF-017 needs the outcome of each notification. | AD-10; PD-62 |
| A-75 | AI integration is optional, switchable, isolated, and not part of the baseline. No approved requirement needs an AI feature. | BRD §6.3; PD-04; PDF §21 Rule 8 | AD-11; PD-58 |
| A-76 | The six roles are fixed. The role-permission matrix is stored as reference data, not written into screens. | PDF §3.1; `user_roles_and_permissions.md` | AD-12 |
| A-77 | The system authenticates users itself. If an identity provider is used, only the credential check changes. | The sign-in method is not defined. | AD-13; PD-20, PD-64 |
| A-78 | The logical environments are development, test, and production. | PDF §13 (environment configuration) | PD-36 |
| A-79 | Business rules that are PENDING are implemented as policy points, not as fixed behaviour. | `business_rules.md` Section 12 | AD-14 |
| A-80 | In the baseline, dashboards and reports read from the main database. No separate reporting copy or cache is needed. | Baseline volumes are modest (A-15, A-17). | PD-63 |

---

## 16. Pending Decisions and Open Questions

### 16.1 New Pending Decisions

| ID | Question / Decision | Why It Matters | Needed Before | Status |
|---|---|---|---|---|
| PD-57 | Is a modular single backend application with separate background workers accepted as the architecture style, or are separately deployed services required? | Affects design, deployment, and effort (A-66). | `high_level_design.md` | Open |
| PD-58 | Is any AI feature inside the application in scope? If yes, which feature, which provider, and which data may be sent? | Decides whether APP-15 and EXT-04 are built (extends PD-04, PD-33, PD-37). | `technology_stack.md` | Open |
| PD-59 | Closed: the user-confirmed stack is React JS, Bootstrap, ASP.NET Core Web API, C#, SQL Server, Entity Framework Core, JWT and REST API. | User-confirmed decision | `technology_stack.md` | Closed |
| PD-60 | Is a separate message queue product needed, or is a database-based queue enough for the expected volume? | Affects complexity and operations of background processing (A-15 is illustrative). | `high_level_design.md` | Open |
| PD-61 | Where are attachment files stored, and are they scanned for harmful content? | Affects security, backup, and cost (extends PD-09). | `deployment_architecture.md` | Open |
| PD-62 | What level of delivery tracking is needed for each channel (accepted, delivered, read, call answered), and how are email bounces handled? | Decides the callback endpoint and the log content. | `api_specification.md` | Open |
| PD-63 | Are separate summary tables or a reporting copy needed for dashboards and reports? | Depends on volumes and the response targets (PD-18, PD-35). | `database_design.md` | Open |
| PD-64 | Where does employee master data (names, towers, roles, contact details) come from: manual entry by the Super Admin, a bulk file import, or an organisation directory? | Affects user management, contact data, and sign-in (PD-16, PD-20). | `database_design.md` | Open |

### 16.2 Earlier Decisions That Affect the Architecture

| ID | Topic | Affects |
|---|---|---|
| TS-P01 | Background worker / scheduler implementation | Sections 2, 5; `technology_stack.md` |
| PD-04 | Scope of single sign-on, mobile, languages, in-application AI | Sections 7, 9 |
| PD-06 | Mapping of "manager" roles | Sections 5.6, 7, 8.9 |
| PD-09 | Attachment rules | Sections 6, 13 |
| PD-12 | Action for each pre-send check | Sections 5.6, 8.5 |
| PD-13 | Retry rules | Sections 8.8, 10 |
| PD-15 | Providers for WhatsApp, Email, and phone | Sections 8.7, 11 |
| PD-16 | Consent, contact hours, time zone, contact data source | Sections 8, 11, 13 |
| PD-18, PD-35 | Volumes and response times | Sections 5, 10; sizing |
| PD-19, PD-33 | Retention, laws, data location | Sections 6, 11, 13 |
| PD-20 | Authentication rules | Section 7 |
| PD-25, PD-26 | Overdue definition, job frequency, dashboard refresh | Sections 5.6, 10 |
| PD-27, PD-29, PD-39 | Escalation levels, reminder rule scope, missed notifications | Sections 5.6, 8, 10 |
| PD-28 | Notification content and language | Sections 8, 9 |
| PD-30, PD-31 | Visibility and audit scope | Sections 6, 7 |
| PD-34, PD-36 | Availability, recovery, hosting, environments | Sections 2.3, 6.5, 10 |
| PD-37 | Data confidentiality | Sections 9, 13 |
| PD-38 | Usability, accessibility, device support | Section 4 |
| PD-40 | Alerts and support | Sections 8.12, 10 |
| PD-41 | Screens for Innovation Manager and Project Manager | Section 4 |
| PD-42 to PD-48 | Roles, access, conflict of interest, role changes | Section 7 |

---

## Appendix A: Technology Stack Alignment

The original PDF §17 contains recommended technologies. The project uses the user-confirmed stack recorded in `technology_stack.md`; the selected choices below are confirmed, while service providers and background job implementation remain pending.

| Component | Technology in PDF §17 | Position in This Document |
|---|---|---|
| Frontend | React JS | **CONFIRMED** |
| UI Framework | Bootstrap | **CONFIRMED** |
| Backend | ASP.NET Core Web API using C# | **CONFIRMED** |
| Database | Microsoft SQL Server | **CONFIRMED** |
| ORM | Entity Framework Core | **CONFIRMED** |
| Authentication | JWT | **CONFIRMED**; token policy details pending |
| Authorization | Role-Based Access Control | **Stated** requirement (PDF §3.2) |
| Background Processing | .NET-compatible hosted worker / scheduler | **PENDING implementation choice** |
| Message Queue | No product selected | **PENDING; not assumed mandatory** |
| WhatsApp Integration | WhatsApp Business Cloud API | Proposal. Provider not decided (PD-15). |
| Email Integration | SMTP / Email Service | Proposal. Service not decided (PD-15). |
| Voice Integration | Telephony API | Proposal. Provider not decided (PD-15). |
| AI Integration | Claude API / OpenAI API | Proposal. Scope not decided (PD-58). |
| Version Control | Git / GitHub | **Stated** (PDF §21 Rule 7) |
| Deployment | Docker | Proposal. Hosting not decided (PD-36). |

---

## Appendix B: Traceability from Functional Modules to Components

| Functional Module | Components |
|---|---|
| FR-AUTH (authentication and access) | UI-06, APP-01, APP-02, APP-03, APP-04 |
| FR-SUB (innovation submission) | UI-01, APP-05, DAT-02, APP-12 |
| FR-TWR (tower management) | UI-02, UI-03, APP-04, APP-10 |
| FR-APR (approval and rejection) | UI-02, APP-06, APP-12 |
| FR-ASN (innovation assignment) | UI-02, APP-07, APP-13, NE-01 |
| FR-DLN (deadline management) | APP-08, BG-01, NE-03 |
| FR-PRG (progress tracking and completion) | UI-01, UI-02, UI-05, APP-09 |
| FR-NTF (automated notifications) | NE-01 to NE-10, APP-14, BG-01 to BG-03, EXT-01 to EXT-03 |
| FR-ESC (overdue escalation) | NE-09, NE-02, NE-10, APP-08 |
| FR-DSH (management dashboard) | UI-04, APP-10 |
| FR-RPT (reports and notification history) | UI-01, UI-04, APP-10, NE-10 |
| FR-AUD (audit and configuration) | UI-03, APP-11, APP-04 |

---

## Appendix C: Traceability from Non-Functional Requirements to Architecture Mechanisms

| Attribute | Main Architecture Mechanisms | Sections |
|---|---|---|
| Security | Authentication Service, Access Control on every request, validation, encryption, secrets store, verified callbacks, trust zones | 7, 13 |
| Performance | Paging and filtering, indexes, background work separated from user requests, scalable workers | 4.4, 6.4, 10 |
| Scalability | Copyable user-facing tier, more workers, rules as data, new towers without code change, data retention | 2.3, 10.4 |
| Reliability | Persisted schedule, unique keys, reliable events, retry, one transaction per use case, channel isolation | 5.7, 8, 10 |
| Availability | Separate background process, monitoring, backup and recovery, independence from provider failures | 2.3, 6.5, 8.8, 10 |
| Maintainability | Modular design, adapters, configuration outside code, rules module, logging | 2.5, 5.2, 11.2 |
| Auditability | Audit Service, append-only history, event publishing, notification and escalation logs | 3.2, 5.5, 6.4 |
| Data Privacy | Minimum data in messages, masking, consent check point, retention, test data rule, AI data controls | 8.2, 9.2, 13.4 |

---

## Appendix D: Review and Approval

| Role | Name | Decision | Date | Comments |
|---|---|---|---|---|
| Author | | | | |
| Reviewer (Instructor) | | | | |

### Review Checklist

- [ ] The layers and components match PDF §8.2 and the approved requirement documents.
- [ ] Each **Proposed** element (A-65 to A-80) is confirmed, changed, or removed.
- [ ] Each **Pending** decision (PD-57 to PD-64 and the earlier ones in 16.2) has an owner and a plan.
- [ ] The selected technology stack is confirmed in `technology_stack.md`.
- [ ] No AI feature is treated as a requirement without a decision (PD-58).
- [ ] The document contains no application source code.

### Related Documents

| Document | Stage | Status |
|---|---|---|
| `business_requirements.md`, `functional_requirements.md`, `non_functional_requirements.md`, `user_roles_and_permissions.md`, `business_rules.md` | Stage 1 | Drafts (approval pending) |
| `system_architecture.md` (this document) | Stage 2 | Draft v0.1 for review |
| `high_level_design.md` | Stage 2 | Not started |
| `low_level_design.md` | Stage 2 | Not started |
| `technology_stack.md` | Stage 2 | Not started (waits for instructor confirmation of the backend) |

Only one document is prepared at a time. The next document will be prepared only after this document is reviewed and approved.
