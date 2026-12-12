# Lab 4 — Architecture

The model is one text file: [workspace.dsl](workspace.dsl) (Structurizr DSL). Both pictures below are **views of that one model**, exported from it.

## System context view

![System context view](context.svg)

## Container view

![Container view](containers.svg)

| Container | Technology | What it is responsible for |
|---|---|---|
| **Web App** | HTML, JavaScript | Provides the user interface for tenants and landlords to search for apartments, submit viewing requests, manage listings, and review requests. |
| **API** | Python | Implements business rules, validates viewing requests, checks apartment availability and duplicate active requests, and manages request statuses. |
| **Database** | SQLite | Stores tenants, landlords, apartments, viewing requests, and viewing appointments. |

## ADR-001 — Keep business rules in a single API

**Status:** accepted

**Context.** The system must enforce business rules when tenants submit viewing requests. For example, BR-1 prevents a tenant from having more than one active request for the same apartment and time slot. UC2 also requires checking apartment availability and handling duplicate requests before creating a new request. These rules must be enforced consistently regardless of how the user interacts with the system.

**Decision.** The API handles all business rules and validation. The Web App is responsible for the user interface, while the Database stores application data.

**Consequences.**
- ✓ Business rules are centralized, making validation consistent and easier to maintain. The Web App does not need to duplicate business logic.
- ✗ The API becomes responsible for more functionality. Changes to business rules require updating and testing the API.

**Alternatives that were rejected.** Implementing business rules in the Web App was rejected because validation could be bypassed by other clients. Splitting the rules across multiple services was rejected because it would add unnecessary communication and deployment complexity for this system.