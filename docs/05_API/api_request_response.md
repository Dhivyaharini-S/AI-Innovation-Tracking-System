# API Request and Response Contracts

**Status:** Illustrative contract examples for design review. They are not implemented OpenAPI definitions. Final DTOs, identifiers, enum values and error schema require approval.

## 1. Common conventions
- JSON request and response bodies.
- HTTPS outside local development.
- Authenticated requests use a bearer access token.
- Actor identity comes from validated token claims.
- Use ISO 8601 timestamps with an explicit offset or UTC.
- Use opaque IDs; do not expose database implementation details.
- Validate all values server-side.

## 2. Submit innovation
**POST** `/api/innovations`

```json
{
  "title": "AI-based test case generation",
  "problemStatement": "Manual test design is time-consuming.",
  "proposedSolution": "Generate candidate test cases for review.",
  "expectedBenefits": "Reduce repetitive test-design effort.",
  "technologyTowerId": "tower-id",
  "innovationCategory": "approved-category-id",
  "businessImpact": "approved-impact-id",
  "estimatedEffort": "approved-effort-id"
}
```

The eight fields correspond to BQ-05. Attachments are optional (BQ-04). The catalogue IDs are placeholders until approved values are defined.

Illustrative success response: `201 Created` with innovation ID, current status and submission timestamp.

## 3. Reject innovation
**POST** `/api/innovations/{id}/reject`

```json
{ "reason": "The proposal does not meet the stated review criteria." }
```

A non-empty reason is mandatory (BQ-08). Authorization is Tower Lead within permitted scope unless an approved override path applies.

## 4. Assignment
**POST** `/api/innovations/{id}/assignments`

Employee assignment:
```json
{ "employeeId": "employee-id", "teamId": null }
```

Team assignment:
```json
{ "employeeId": null, "teamId": "team-id" }
```

Exactly one target must be supplied (BQ-12). Team assignment also requires one designated Team Lead (BQ-13). Initial assignment actor remains unresolved (OQ-03).

## 5. Progress update
**POST** `/api/innovations/{id}/progress-updates`

```json
{
  "progressPercent": 40,
  "updateText": "Prototype completed; validation is in progress."
}
```

Progress is manually entered by the assigned employee or designated Team Lead (BQ-20). A 0–100 range is a proposed validation rule, not yet recorded as a confirmed BQ decision; confirm before enforcing it as a business acceptance rule.

## 6. Extension request and decision
**POST** `/api/innovations/{id}/extension-requests`

```json
{ "requestedTargetDate": "2027-01-15", "reason": "Additional validation is required." }
```

The exact requester eligibility and required request fields need business confirmation. Project Manager alone approves/rejects the request (BQ-15).

## 7. Completion submission
**POST** `/api/innovations/{id}/completion-submissions`

```json
{
  "completionSummary": "Implemented and validated the approved solution.",
  "attachmentIds": []
}
```

Completion summary is mandatory; attachments are optional (BQ-21). Submission does not change status to Completed. Project Manager makes the final decision (BQ-23).

## 8. Standard error shape (proposed)
```json
{
  "type": "validation_error",
  "title": "Request validation failed",
  "status": 400,
  "detail": "One or more fields are invalid.",
  "errors": { "title": ["Title is required."] },
  "traceId": "correlation-id"
}
```

Do not expose stack traces, secrets or internal SQL details. Exact error format and field names remain subject to API contract approval.

## 9. Open items
API versioning, ID format, pagination convention, exact status/category/impact/effort catalogues, attachment upload contract, idempotency strategy, webhook endpoints and final error schema remain open.
