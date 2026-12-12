# Lab 3 — Behavior

## Sequence diagram: UC2 Request Apartment Viewing

```mermaid
sequenceDiagram
    actor Tenant
    participant Web as Web App
    participant API
    participant DB as Database

    Tenant->>Web: Selects apartment and preferred date/time
    Web->>API: POST /viewing-requests
    API->>DB: Check apartment viewing availability
    DB-->>API: Availability result

    alt Apartment is unavailable
        API-->>Web: 409 Conflict, apartment unavailable
        Web-->>Tenant: Shows unavailability message
    else Apartment is available
        API->>DB: Find request with status Requested or Confirmed for the same tenant, apartment and time slot
        DB-->>API: Matching request or no result

        alt Duplicate active request exists
            API-->>Web: 409 Conflict, duplicate request
            Web-->>Tenant: Shows duplicate request message
        else No duplicate request exists
            API->>DB: Insert ViewingRequest with status Requested
            DB-->>API: Saved ViewingRequest
            API-->>Web: 201 Created, with the new request
            Web-->>Tenant: Shows confirmation
        end
    end
```

How it follows the use case:

| Use case | In the diagram |
|---|---|
| Step 1 — Tenant selects an apartment and preferred date/time | `Tenant->>Web: Selects apartment and preferred date/time` |
| Step 2 — System checks apartment availability | `API->>DB: Check apartment viewing availability` and the database reply |
| Step 3 — System checks for an existing active request | `API->>DB: Find request with status Requested or Confirmed for the same tenant, apartment and time slot` and the database reply |
| Step 4 — System creates a new Viewing Request with Requested status | `API->>DB: Insert ViewingRequest with status Requested` |
| Step 5 — System displays confirmation | `API-->>Web: 201 Created` and `Web-->>Tenant: Shows confirmation` |
| Extension 2a — Apartment is unavailable | First branch of `alt`: returns `409 Conflict` and informs the Tenant |
| Extension 3a — Duplicate active request exists | Nested `alt` branch: returns `409 Conflict` and informs the Tenant |

## State machine: ViewingRequest

```mermaid
stateDiagram-v2
    direction LR

    [*] --> Requested : submitRequest

    Requested --> Confirmed : landlordConfirms [slot available]
    Requested --> Rejected : landlordRejects
    Requested --> Cancelled : tenantCancels

    Confirmed --> Cancelled : tenantCancels / cancelViewingAppointment
    Confirmed --> Completed : landlordMarksViewingCompleted

    Rejected --> [*]
    Cancelled --> [*]
    Completed --> [*]
```

The states are the values of the enumeration in the [class diagram](../2-structure/README.md).

## State-event table

Every state meets every event. A cell says what happens: **→ State** (a transition), **reject** (the user gets an error, nothing changes), **ignore** (nothing changes, no error) or **n/a** (the event cannot occur in this state). No cell stays empty.

| State \ Event | landlordConfirms | landlordRejects | tenantCancels | landlordMarksViewingCompleted |
|---|---|---|---|---|
| **Requested** | → Confirmed, if the viewing slot is available; else reject | → Rejected | → Cancelled | n/a |
| **Confirmed** | ignore (already confirmed) | reject (cannot reject a confirmed request) | → Cancelled, cancel the viewing appointment | → Completed |
| **Rejected** | reject (cannot confirm a rejected request) | ignore (already rejected) | n/a | n/a |
| **Cancelled** | reject (request was already cancelled) | reject (request was already cancelled) | ignore (already cancelled) | reject (request was cancelled; viewing cannot be completed) |
| **Completed** | reject (request is already completed) | reject (request is already completed) | reject (request is already completed) | ignore (already completed) |

## Findings

| # | Cell | What the table showed | Decision |
|---|---|---|---|
| **F1** | Confirmed × tenantCancels | Cancelling a confirmed request must also cancel its scheduled viewing appointment. Changing only the request status would leave an active calendar appointment. | Added the `/ cancelViewingAppointment` effect to the `Confirmed → Cancelled` transition in the state machine. |
| **F2** | Cancelled × landlordMarksViewingCompleted | A Landlord may try to complete a viewing after its request has been cancelled, for example from an outdated page. | Reject the event and check the current request status before changing it. |

## Tests that follow from the model

| Test | Events | Expected | Covers |
|---|---|---|---|
| TC1 | submitRequest, landlordConfirms, landlordMarksViewingCompleted | Requested → Confirmed → Completed | The main lifecycle path |
| TC2 | submitRequest, landlordRejects, landlordConfirms | The request remains Rejected; the late confirmation is rejected | A reject cell: Rejected × landlordConfirms |
| TC3 | submitRequest, landlordConfirms, tenantCancels, landlordMarksViewingCompleted | The request remains Cancelled; the completion event is rejected | A reject cell: Cancelled × landlordMarksViewingCompleted |
