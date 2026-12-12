# Deployment Architecture

## Purpose
The PDF requires a deployment architecture but does not select a cloud vendor, hosting topology or production SLA. This is a logical design only.

## Components
- React JS frontend delivered to browsers over HTTPS.
- ASP.NET Core Web API.
- Background scheduler/worker for notifications and escalation, independent of browser sessions.
- Microsoft SQL Server.
- Meta WhatsApp Business Cloud API, configurable email and telephony providers.
- Central logging, health checks and monitoring.

## Trust boundaries
Browser communicates only with API over HTTPS. API and worker access SQL Server through restricted network paths. Database is not exposed directly to browsers. Provider credentials are stored in secret management/environment configuration. Provider callbacks must be authenticated and validated.

## Environments
Separate development, test/staging and production configuration and credentials. Use synthetic data outside approved production environments. Document database migration and rollback procedures.

## Background processing
Select a durable .NET-compatible scheduler/worker approach. It must persist due work, tolerate restarts, avoid concurrent duplicate sends, apply retry/fallback rules and expose health/processing status. Specific scheduler or message broker is not mandated by the PDF.

## Logical deployment diagram
```mermaid
flowchart TB
 U[User Browser] -->|HTTPS| FE[React Frontend]
 FE -->|HTTPS REST| API[ASP.NET Core Web API]
 API --> DB[(SQL Server)]
 WORKER[Background Worker] --> DB
 WORKER --> WA[Meta WhatsApp Cloud API]
 WORKER --> EMAIL[Configured Email Provider]
 WORKER --> VOICE[Configured Telephony Provider]
 MON[Logging and Monitoring] --- API
 MON --- WORKER
```

## Operations
Define backup frequency, backup retention, restore testing, RPO, RTO, monitoring thresholds, incident ownership, log retention and disaster recovery before production. The PDF provides no numeric values.

## Open decisions
Hosting provider, DNS/domain, TLS termination, frontend/API/worker hosting, SQL Server edition/hosting, CI/CD, container strategy, network segmentation, scaling and disaster recovery remain open.