# Deployment Guide

## Status
Preparation guide only. No application source code or target environment has been verified in this repository yet. Do not treat this as an executable release procedure until those are available.

## Prerequisites to confirm
- Approved .NET SDK/target framework.
- Supported Node.js version and package manager.
- SQL Server instance and database permissions.
- Approved hosting for frontend, API and worker.
- Meta WhatsApp, email and telephony credentials for test/production.
- Secret storage, DNS, HTTPS certificates and monitoring.

## Configuration
Use environment-specific settings for database connection, JWT signing keys, frontend API URL, provider credentials, scheduler and logging. Commit placeholders only; never commit real secrets.

## Database release
1. Back up an existing target database.
2. Review EF Core migrations and SQL changes.
3. Apply migrations through a controlled release step.
4. Verify schema and seed only approved reference data (six roles and approved towers).
5. Test restore procedure.

## Backend release
1. Restore dependencies and build in CI.
2. Run unit and integration tests.
3. Publish ASP.NET Core API.
4. Configure secrets securely.
5. Apply migrations using the approved process.
6. Start API and verify health and Swagger according to environment policy.

## Frontend release
1. Install dependencies using the committed lockfile.
2. Configure API base URL.
3. Build React application.
4. Publish to approved hosting.
5. Verify authentication, API connectivity and client-side routing.

## Worker and integrations
Deploy the background worker using the selected durable scheduler. Verify WhatsApp templates/consent, email, telephony, callbacks, retries, fallback and escalation using test accounts before enabling production schedules.

## Post-deployment checks
Verify authentication/token refresh, six-role permissions, object/tower scope, submission/review, assignment exclusivity, extension/progress/completion, notifications, reporting formulas, logs, health checks, backups and restore readiness.

## Rollback and incident response
Document release version, migration compatibility, rollback steps, provider outage handling, notification pause/resume and incident ownership. Do not roll back by deleting business or audit history.

## Open items
No production URL, hosting vendor, database server, credentials, CI/CD platform or release process is supplied by the source requirements. Select and secure these before deployment.