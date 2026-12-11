# Apartment Viewings

Apartment Viewings is a system designed to simplify the process of arranging apartment viewings between tenants and landlords. Tenants can browse available apartments and submit viewing requests. Landlords can manage their apartment listings, review requests, and confirm or reject them. The system also integrates with an external Calendar Service to help schedule viewing appointments and avoid scheduling conflicts.

| | |
|---|---|
| **Author** | Бойченко Денис, ІПЗ-31 |
| **Roles** | Tenant, Landlord |
| **Main use case** | Request Apartment Viewing |
| **Entity with a life cycle** | Viewing Request: Requested → Confirmed, Rejected, Cancelled or Completed |
| **External system** | Calendar Service |

## Labs

| Lab | What is in it | Page |
|---|---|---|
| 1 — Requirements | use case diagram; the specification of one use case | [docs/1-requirements](docs/1-requirements/README.md) |
| 2 — Structure and data | class diagram; ERD; how one maps to the other | [docs/2-structure](docs/2-structure/README.md) |
| 3 — Behavior | one sequence diagram; one state machine with its state-event table | [docs/3-behavior](docs/3-behavior/README.md) |
| 4 — Architecture | C4 model: system context and container views; one decision record | [docs/4-architecture](docs/4-architecture/README.md) |
| 5 — Build and check | the code of the main use case, and the code compared with the models | [docs/5-build](docs/5-build/README.md) |

How AI was used: [docs/ai-log.md](docs/ai-log.md).

## Business rules

The rules of your subject area that the system must keep, whoever uses it. Write two in Lab 1; add a row whenever
you find another one (a guard or a time event of your state machine in Lab 3 is a business rule too).

| # | Rule |
|---|---|
| BR-1 | A tenant cannot have more than one active Viewing Request for the same apartment and time slot. An active Viewing Request has the status Requested or Confirmed. |
| BR-2 | A Viewing Request must be confirmed by the Landlord before a viewing appointment can be scheduled. |

<!-- Everything marked TODO is yours to replace. When a lab is finished, no TODO is left on its page. -->
